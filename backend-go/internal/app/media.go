package app

import (
	"bytes"
	"context"
	"encoding/binary"
	"encoding/json"
	"fmt"
	"io"
	"math"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"strconv"
	"strings"
	"time"
)

const videoLimit int64 = 52428800

func (s *Server) mediaPath(path string) (string, error) {
	root, e := filepath.Abs(s.Media)
	if e != nil {
		return "", e
	}
	full, e := filepath.Abs(filepath.Join(root, filepath.FromSlash(path)))
	if e != nil || !strings.HasPrefix(full, root+string(os.PathSeparator)) {
		return "", fail(422, "VALIDATION")
	}
	return full, nil
}
func (s *Server) ticket(ctx context.Context, id, operation string) (string, error) {
	value := token()
	_, e := s.DB.Exec(ctx, "INSERT INTO go_backend.tickets(token_hash,media_id,operation,expires_at) VALUES($1,$2,$3,now()+$4::interval)", digest(value), id, operation, map[string]string{"upload": "15 minutes", "read": "60 seconds"}[operation])
	return value, e
}
func (s *Server) readURL(ctx context.Context, id string) (string, error) {
	v, e := s.ticket(ctx, id, "read")
	return s.Origin + "/storage/v1/object/go-read/" + v, e
}
func (s *Server) mediaRecord(ctx context.Context, uid, id string) (map[string]any, error) {
	b, e := s.query(ctx, uid, "service_role", "SELECT to_jsonb(m) FROM organizer.media_files m WHERE id=$1", id)
	if e != nil {
		return nil, fail(404, "NOT_FOUND")
	}
	var m map[string]any
	e = json.Unmarshal(b, &m)
	return m, e
}
func (s *Server) mediaAction(w http.ResponseWriter, r *http.Request, uid string, input map[string]any) error {
	action := str(input, "action")
	code := "media.create"
	if action == "media-url" {
		code = "media.read"
	}
	if action == "delete-media" {
		code = "media.delete"
	}
	if !s.permission(r.Context(), uid, code) {
		return fail(403, "FORBIDDEN")
	}
	if action == "upload" || action == "upload-photo" || action == "upload-video" {
		kind, mime, name, alt := str(input, "kind"), str(input, "mime"), strings.TrimSpace(str(input, "name")), strings.TrimSpace(str(input, "alt_text"))
		size, ok := input["size"].(float64)
		limit := int64(5242880)
		if kind == "video" {
			limit = videoLimit
		}
		if !ok || size < 1 || size > float64(limit) || size != float64(int64(size)) || name == "" || len(name) > 255 || len(alt) > 300 {
			return fail(422, "VALIDATION")
		}
		if (kind == "video" && mime != "video/mp4") || (kind == "image" && mime != "image/webp") || (kind != "video" && kind != "image") {
			return fail(422, "VIDEO_FORMAT")
		}
		decorative, _ := input["is_decorative"].(bool)
		if kind == "image" && !decorative && alt == "" {
			return fail(422, "VALIDATION")
		}
		id := newID()
		_, e := s.query(r.Context(), uid, "service_role", `INSERT INTO organizer.media_files(id,kind,status,processing_mode,original_name,source_path,source_size_bytes,uploaded_by,alt_text,is_decorative) VALUES($1,$2,'processing','direct',$3,$4,$5,$6,$7,$8) RETURNING to_jsonb(media_files)`, id, kind, name, uid+"/"+id+"/source", int64(size), uid, alt, decorative)
		if e != nil {
			return e
		}
		v, e := s.ticket(r.Context(), id, "upload")
		if e != nil {
			return e
		}
		write(w, 200, map[string]string{"id": id, "url": "/object/upload/sign/" + id + "?token=" + v})
		return nil
	}
	id := str(input, "id")
	if !uuid.MatchString(id) {
		return fail(422, "VALIDATION")
	}
	m, e := s.mediaRecord(r.Context(), uid, id)
	if e != nil {
		return e
	}
	switch action {
	case "media-url":
		if str(m, "status") != "ready" {
			return fail(409, "MEDIA_NOT_READY")
		}
		u, e := s.readURL(r.Context(), id)
		if e != nil {
			return e
		}
		out := map[string]any{"id": id, "url": u, "status": "ready", "mime_type": m["mime_type"], "size_bytes": m["size_bytes"], "width": m["width"], "height": m["height"], "duration_seconds": m["duration_seconds"], "poster_url": nil}
		if poster := str(m, "poster_media_id"); poster != "" {
			p, e := s.readURL(r.Context(), poster)
			if e != nil {
				return e
			}
			out["poster_url"] = p
		}
		write(w, 200, out)
		return nil
	case "delete-media":
		_, e = s.query(r.Context(), uid, "service_role", "DELETE FROM organizer.media_files WHERE id=$1 RETURNING to_jsonb(media_files)", id)
		if e != nil {
			return e
		}
		owner := str(m, "uploaded_by")
		if uuid.MatchString(owner) {
			path, e := s.mediaPath(owner + "/" + id)
			if e == nil {
				_ = os.RemoveAll(path)
			}
		}
		write(w, 200, map[string]bool{"ok": true})
		return nil
	case "finish-photo", "finish-video":
		if (action == "finish-video") != (str(m, "kind") == "video") {
			return fail(422, "VALIDATION")
		}
		if str(m, "uploaded_by") != uid {
			return fail(404, "NOT_FOUND")
		}
		if str(m, "status") == "ready" {
			write(w, 200, map[string]string{"id": id})
			return nil
		}
		return s.finishMedia(w, r, uid, id, m, str(input, "poster_id"), action == "finish-video")
	}
	return fail(422, "VALIDATION")
}
func (s *Server) storage(w http.ResponseWriter, r *http.Request) error {
	if strings.HasPrefix(r.URL.Path, "/storage/v1/object/sign/organizer-media/") && r.Method == "POST" {
		path := strings.TrimPrefix(r.URL.Path, "/storage/v1/object/sign/organizer-media/")
		var id string
		b, e := s.query(r.Context(), "", "service_role", `SELECT to_jsonb(m.id::text) FROM organizer.media_files m WHERE storage_path=$1 AND status='ready' AND organizer_private.media_published(m.id)`, path)
		if e == nil {
			e = json.Unmarshal(b, &id)
		}
		if e != nil {
			return fail(404, "NOT_FOUND")
		}
		v, e := s.ticket(r.Context(), id, "read")
		if e != nil {
			return e
		}
		write(w, 200, map[string]string{"signedURL": "/object/go-read/" + v})
		return nil
	}
	if strings.HasPrefix(r.URL.Path, "/storage/v1/object/go-read/") && (r.Method == "GET" || r.Method == "HEAD") {
		v := strings.TrimPrefix(r.URL.Path, "/storage/v1/object/go-read/")
		if len(v) > 100 {
			return fail(404, "NOT_FOUND")
		}
		var record struct {
			Path string `json:"path"`
			Mime string `json:"mime"`
		}
		b, e := s.query(r.Context(), "", "service_role", `SELECT jsonb_build_object('path',m.storage_path,'mime',m.mime_type) FROM go_backend.tickets t JOIN organizer.media_files m ON m.id=t.media_id WHERE token_hash=$1 AND operation='read' AND expires_at>now() AND m.status='ready'`, digest(v))
		if e != nil || json.Unmarshal(b, &record) != nil {
			return fail(404, "NOT_FOUND")
		}
		path, mime := record.Path, record.Mime

		full, e := s.mediaPath(path)
		if e != nil {
			return e
		}
		f, e := os.Open(full)
		if e != nil {
			return fail(404, "NOT_FOUND")
		}
		defer f.Close()
		stat, e := f.Stat()
		if e != nil {
			return e
		}
		w.Header().Set("Content-Type", mime)
		w.Header().Set("Referrer-Policy", "no-referrer")
		http.ServeContent(w, r, "media", stat.ModTime(), f)
		return nil
	}
	if strings.HasPrefix(r.URL.Path, "/storage/v1/object/upload/sign/") && r.Method == "PUT" {
		id := strings.TrimPrefix(r.URL.Path, "/storage/v1/object/upload/sign/")
		if !uuid.MatchString(id) {
			return fail(404, "NOT_FOUND")
		}
		v := r.URL.Query().Get("token")
		if len(v) > 100 {
			return fail(401, "AUTH_REJECTED")
		}
		t, e := s.tx(r.Context(), "", "service_role")
		if e != nil {
			return e
		}
		defer t.Rollback(r.Context())
		var path, kind string
		var size int64
		e = t.QueryRow(r.Context(), `UPDATE go_backend.tickets t SET used=true FROM organizer.media_files m WHERE t.token_hash=$1 AND t.media_id=$2 AND t.operation='upload' AND t.expires_at>now() AND NOT t.used AND m.id=t.media_id AND m.status='processing' RETURNING m.source_path,m.kind,m.source_size_bytes`, digest(v), id).Scan(&path, &kind, &size)
		if e != nil {
			return fail(401, "AUTH_REJECTED")
		}
		limit := int64(5242880)
		if kind == "video" {
			limit = videoLimit
		}
		if size > limit {
			return fail(413, "VIDEO_LIMIT")
		}
		full, e := s.mediaPath(path)
		if e != nil {
			return e
		}
		if e = os.MkdirAll(filepath.Dir(full), 0700); e != nil {
			return e
		}
		temp, e := os.CreateTemp(filepath.Dir(full), "upload-")
		if e != nil {
			return e
		}
		defer os.Remove(temp.Name())
		n, e := io.Copy(temp, http.MaxBytesReader(w, r.Body, limit))
		closeErr := temp.Close()
		if e != nil || closeErr != nil || n != size {
			return fail(422, "MEDIA_SIZE_MISMATCH")
		}
		if e = os.Rename(temp.Name(), full); e != nil {
			return e
		}
		if e = t.Commit(r.Context()); e != nil {
			_ = os.Remove(full)
			return e
		}
		write(w, 200, map[string]bool{"ok": true})
		return nil
	}
	return fail(404, "NOT_FOUND")
}

type probeResult struct {
	Streams []struct {
		CodecType string `json:"codec_type"`
		CodecName string `json:"codec_name"`
		Width     int    `json:"width"`
		Height    int    `json:"height"`
		Frames    string `json:"nb_read_frames"`
	} `json:"streams"`
	Format struct {
		Duration string `json:"duration"`
	} `json:"format"`
}

func probe(ctx context.Context, path string, image bool) (probeResult, error) {
	args := []string{"-v", "error", "-protocol_whitelist", "file,pipe", "-show_streams", "-show_format", "-of", "json"}
	if image {
		args = append(args, "-count_frames")
	}
	args = append(args, path)
	cmd := exec.CommandContext(ctx, "ffprobe", args...)
	var output bytes.Buffer
	cmd.Stdout = &output
	cmd.Stderr = io.Discard
	e := cmd.Run()
	var result probeResult
	if e == nil {
		e = json.Unmarshal(output.Bytes(), &result)
	}
	return result, e
}
func (s *Server) finishMedia(w http.ResponseWriter, r *http.Request, uid, id string, m map[string]any, poster string, video bool) error {
	if s.MediaSlots != nil {
		select {
		case s.MediaSlots <- struct{}{}:
			defer func() { <-s.MediaSlots }()
		default:
			return fail(429, "MEDIA_BUSY")
		}
	}

	if video != (str(m, "kind") == "video") {
		return fail(422, "VALIDATION")
	}
	if video {
		if !uuid.MatchString(poster) {
			return fail(422, "VIDEO_POSTER")
		}
		p, e := s.mediaRecord(r.Context(), uid, poster)
		if e != nil || str(p, "kind") != "image" || str(p, "status") != "ready" || str(p, "uploaded_by") != uid {
			return fail(422, "VIDEO_POSTER")
		}
	}
	source, e := s.mediaPath(str(m, "source_path"))
	if e != nil {
		return e
	}
	info, e := os.Stat(source)
	if e != nil {
		return fail(409, "MEDIA_NOT_UPLOADED")
	}
	size, _ := m["source_size_bytes"].(float64)
	if info.Size() != int64(size) {
		return fail(422, "MEDIA_SIZE_MISMATCH")
	}
	if video {
		f, e := os.Open(source)
		if e != nil {
			return e
		}
		e = localMP4(f, info.Size())
		f.Close()
		if e != nil {
			return fail(422, "VIDEO_FORMAT")
		}
	}
	ctx, cancel := context.WithTimeout(r.Context(), 120*time.Second)
	defer cancel()
	metadata, e := probe(ctx, source, !video)
	if e != nil {
		return fail(422, "MEDIA_FORMAT")
	}
	videos, audios, width, height := 0, 0, 0, 0
	for _, st := range metadata.Streams {
		switch st.CodecType {
		case "video":
			videos++
			width, height = st.Width, st.Height
			if video && st.CodecName != "h264" {
				return fail(422, "VIDEO_FORMAT")
			}
			if !video && (st.CodecName != "webp" || st.Frames != "1") {
				return fail(422, "PHOTO_INVALID")
			}
		case "audio":
			audios++
			if !video || st.CodecName != "aac" {
				return fail(422, "VIDEO_FORMAT")
			}
		default:
			return fail(422, "VIDEO_FORMAT")
		}
	}
	duration, _ := strconv.ParseFloat(metadata.Format.Duration, 64)
	if videos != 1 || audios > 1 || width < 1 || height < 1 || max(width, height) > 1920 || (video && (min(width, height) > 1080 || math.IsNaN(duration) || math.IsInf(duration, 0) || duration <= 0 || duration > 300)) {
		return fail(422, "VIDEO_LIMIT")
	}
	directory := uid + "/" + id + "/" + newID()
	path := directory + "/photo.webp"
	mime := "image/webp"
	if video {
		path = directory + "/video.mp4"
		mime = "video/mp4"
	}
	full, e := s.mediaPath(path)
	if e != nil {
		return e
	}
	if e = os.MkdirAll(filepath.Dir(full), 0700); e != nil {
		return e
	}
	committed := false
	defer func() {
		if !committed {
			_ = os.RemoveAll(filepath.Dir(full))
		}
	}()
	args := []string{"-v", "error", "-nostdin", "-y", "-protocol_whitelist", "file,pipe", "-i", source, "-map_metadata", "-1", "-threads", "1"}
	if video {
		args = append(args, "-map", "0:v:0", "-map", "0:a:0?", "-c", "copy", "-movflags", "+faststart")
	} else {
		args = append(args, "-frames:v", "1", "-c:v", "libwebp", "-quality", "92")
	}
	args = append(args, full)
	cmd := exec.CommandContext(ctx, "ffmpeg", args...)
	cmd.Stdout, cmd.Stderr = io.Discard, io.Discard
	if e = cmd.Run(); e != nil {
		return fail(422, "MEDIA_FORMAT")
	}
	out, e := os.Stat(full)
	if e != nil {
		return e
	}
	limit := int64(5242880)
	if video {
		limit = videoLimit
	}
	if out.Size() > limit {
		return fail(422, "VIDEO_LIMIT")
	}
	var p any
	var d any
	if video {
		p = poster
		d = duration
	}
	_, e = s.query(r.Context(), uid, "service_role", `UPDATE organizer.media_files SET status='ready',storage_bucket='organizer-media',storage_path=$1,mime_type=$2,size_bytes=$3,width=$4,height=$5,duration_seconds=$6,poster_media_id=$7,error_code=NULL WHERE id=$8 AND uploaded_by=$9 RETURNING to_jsonb(media_files)`, path, mime, out.Size(), width, height, d, p, id, uid)
	if e != nil {
		return e
	}
	committed = true
	write(w, 200, map[string]string{"id": id})
	return nil
}

// Reject fragmented files and external data references before invoking media tools.
func localMP4(r io.ReaderAt, total int64) error {
	type box struct {
		kind      string
		body, end int64
	}
	var scan func(int64, int64, int) ([]box, error)
	scan = func(start, end int64, depth int) ([]box, error) {
		if depth > 12 {
			return nil, fmt.Errorf("depth")
		}
		out := []box{}
		for at := start; at < end; {
			var h [16]byte
			if end-at < 8 {
				return nil, fmt.Errorf("box")
			}
			if _, e := r.ReadAt(h[:8], at); e != nil {
				return nil, e
			}
			size, header := int64(binary.BigEndian.Uint32(h[:4])), int64(8)
			if size == 1 {
				if end-at < 16 {
					return nil, fmt.Errorf("box")
				}
				if _, e := r.ReadAt(h[8:], at+8); e != nil {
					return nil, e
				}
				n := binary.BigEndian.Uint64(h[8:])
				if n > uint64(end-at) {
					return nil, fmt.Errorf("size")
				}
				size = int64(n)
				header = 16
			} else if size == 0 {
				size = end - at
			}
			if size < header || size > end-at || len(out) > 4096 {
				return nil, fmt.Errorf("size")
			}
			out = append(out, box{string(h[4:8]), at + header, at + size})
			at += size
		}
		return out, nil
	}
	top, e := scan(0, total, 0)
	if e != nil {
		return e
	}
	ftyp, moov, mdat := 0, 0, 0
	var walk func([]box, int) error
	walk = func(list []box, depth int) error {
		for _, b := range list {
			switch b.kind {
			case "moof":
				return fmt.Errorf("fragmented")
			case "moov", "trak", "mdia", "minf", "dinf":
				children, e := scan(b.body, b.end, depth+1)
				if e != nil {
					return e
				}
				if e = walk(children, depth+1); e != nil {
					return e
				}
			case "dref":
				if b.end-b.body < 8 {
					return fmt.Errorf("dref")
				}
				refs, e := scan(b.body+8, b.end, depth+1)
				if e != nil || len(refs) != 1 {
					return fmt.Errorf("dref")
				}
				ref := refs[0]
				var flags [4]byte
				if ref.kind != "url " || ref.end-ref.body != 4 {
					return fmt.Errorf("external")
				}
				if _, e = r.ReadAt(flags[:], ref.body); e != nil || binary.BigEndian.Uint32(flags[:]) != 1 {
					return fmt.Errorf("external")
				}
			}
		}
		return nil
	}
	for _, b := range top {
		switch b.kind {
		case "ftyp":
			ftyp++
		case "moov":
			moov++
		case "mdat":
			if b.end > b.body {
				mdat++
			}
		}
	}
	if ftyp != 1 || moov != 1 || mdat < 1 || mdat > 16 {
		return fmt.Errorf("container")
	}
	return walk(top, 0)
}
