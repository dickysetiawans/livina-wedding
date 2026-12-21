package app

import (
	"encoding/json"
	"fmt"
	"net/http"
	"strconv"
	"strings"
)

func (s *Server) rpc(w http.ResponseWriter, r *http.Request) error {
	if r.Method != "POST" {
		return fail(405, "METHOD_NOT_ALLOWED")
	}
	name := strings.TrimPrefix(r.URL.Path, "/rest/v1/rpc/")
	public := map[string][]string{"public_crew": {}, "public_crew_photo": {"p_id"}, "public_content": {}, "public_template": {}, "public_packages": {}, "public_vendors": {}, "public_films": {}, "public_gallery": {}}
	private := map[string][]string{"session_context": {}, "list_data": {"p_module", "p_page", "p_per_page", "p_search", "p_sort_by", "p_sort_order", "p_filters"}, "set_template": {"p_code"}, "set_role_permissions": {"p_role_id", "p_permission_ids"}, "publish_package_catalog": {"p_package_id", "p_status"}}
	fields, open := public[name]
	uid, role := "", "anon"
	var e error
	if !open {
		var ok bool
		fields, ok = private[name]
		if !ok {
			return fail(404, "NOT_FOUND")
		}
		uid, e = s.identity(r)
		if e != nil {
			return e
		}
		role = "authenticated"
	}
	var input map[string]any
	if e = decode(r, &input); e != nil {
		return e
	}
	if input == nil {
		return fail(422, "VALIDATION")
	}
	for k := range input {
		found := false
		for _, f := range fields {
			if k == f {
				found = true
			}
		}
		if !found {
			return fail(422, "VALIDATION")
		}
	}
	args := []any{}
	parts := []string{}
	for _, k := range fields {
		v, exists := input[k]
		if !exists {
			continue
		}
		args = append(args, v)
		n := len(args)
		placeholder := fmt.Sprintf("$%d", n)
		if k == "p_filters" {
			b, _ := json.Marshal(v)
			args[n-1] = string(b)
			placeholder += "::jsonb"
		}
		parts = append(parts, quoted(k)+" => "+placeholder)
	}
	data, e := s.query(r.Context(), uid, role, "SELECT to_jsonb(organizer."+quoted(name)+"("+strings.Join(parts, ",")+"))", args...)
	if e != nil {
		return e
	}
	write(w, 200, data)
	return nil
}
func (s *Server) rest(w http.ResponseWriter, r *http.Request) error {
	table := strings.TrimPrefix(r.URL.Path, "/rest/v1/")
	m, ok := s.Modules[table]
	if !ok && table != "media_files" && table != "templates" {
		return fail(404, "NOT_FOUND")
	}
	uid, e := s.identity(r)
	if e != nil {
		return e
	}
	if m.AdminOnly && r.Method != "GET" && !s.admin(r.Context(), uid) {
		return fail(403, "FORBIDDEN")
	}
	// Column metadata is trusted database state; names still require identifier validation.
	rows, e := s.DB.Query(r.Context(), `SELECT a.attname FROM pg_attribute a JOIN pg_class c ON c.oid=a.attrelid JOIN pg_namespace n ON n.oid=c.relnamespace WHERE n.nspname='organizer' AND c.relname=$1 AND a.attnum>0 AND NOT a.attisdropped`, table)
	if e != nil {
		return e
	}
	columns := map[string]bool{}
	for rows.Next() {
		var c string
		if e = rows.Scan(&c); e != nil {
			rows.Close()
			return e
		}
		columns[c] = true
	}
	e = rows.Err()
	rows.Close()
	if e != nil {
		return e
	}
	full := "organizer." + quoted(table)
	q := r.URL.Query()
	args := []any{}
	where := []string{"true"}
	for k, values := range q {
		if len(values) != 1 {
			return fail(422, "VALIDATION")
		}
		if k == "select" || k == "order" || k == "limit" || k == "offset" {
			continue
		}
		v := values[0]
		if !columns[k] || !strings.HasPrefix(v, "eq.") {
			return fail(422, "VALIDATION")
		}
		args = append(args, strings.TrimPrefix(v, "eq."))
		where = append(where, fmt.Sprintf("t.%s::text=$%d", quoted(k), len(args)))
	}
	var sql string
	if r.Method == "GET" {
		selectCols := "t.*"
		if selected := q.Get("select"); selected != "" && selected != "*" {
			parts := []string{}
			for _, c := range strings.Split(selected, ",") {
				pair := strings.Split(c, ":")
				if len(pair) > 2 {
					return fail(422, "VALIDATION")
				}
				column, alias := pair[0], pair[0]
				if len(pair) == 2 {
					column = pair[1]
				}
				if !columns[column] || !identifier.MatchString(alias) {
					return fail(422, "VALIDATION")
				}
				parts = append(parts, "t."+quoted(column)+" AS "+quoted(alias))
			}
			selectCols = strings.Join(parts, ",")
		}
		order := []string{}
		for _, o := range strings.Split(q.Get("order"), ",") {
			if o == "" {
				continue
			}
			p := strings.Split(o, ".")
			if len(p) > 2 || !columns[p[0]] {
				return fail(422, "VALIDATION")
			}
			direction := "ASC"
			if len(p) == 2 {
				if p[1] == "desc" {
					direction = "DESC"
				} else if p[1] != "asc" {
					return fail(422, "VALIDATION")
				}
			}
			order = append(order, "t."+quoted(p[0])+" "+direction)
		}
		if len(order) == 0 {
			if columns["id"] {
				order = []string{"t.id"}
			} else {
				order = []string{"t.code"}
			}
		}
		limit, offset := 1000, 0
		for key, dst := range map[string]*int{"limit": &limit, "offset": &offset} {
			if q.Has(key) {
				n, err := strconv.Atoi(q.Get(key))
				if err != nil || n < 0 || (key == "limit" && n > 1000) || n > 1000000 {
					return fail(422, "VALIDATION")
				}
				*dst = n
			}
		}
		sql = fmt.Sprintf("SELECT coalesce(jsonb_agg(x),'[]'::jsonb) FROM (SELECT %s FROM %s t WHERE %s ORDER BY %s LIMIT %d OFFSET %d) x", selectCols, full, strings.Join(where, " AND "), strings.Join(order, ","), limit, offset)
	} else {
		if table == "media_files" || table == "templates" || (table == "users" && r.Method == "POST") {
			return fail(403, "FORBIDDEN")
		}
		if r.Method != "POST" && r.Method != "PATCH" && r.Method != "DELETE" {
			return fail(405, "METHOD_NOT_ALLOWED")
		}
		if r.Method != "POST" {
			if len(q) != 1 || !uuid.MatchString(strings.TrimPrefix(q.Get("id"), "eq.")) {
				return fail(422, "VALIDATION")
			}
		}
		if r.Method == "DELETE" {
			sql = "WITH changed AS (DELETE FROM " + full + " t WHERE " + strings.Join(where, " AND ") + " RETURNING t.*) SELECT coalesce(jsonb_agg(changed),'[]'::jsonb) FROM changed"
		} else {
			var input map[string]any
			if e = decode(r, &input); e != nil {
				return e
			}
			if len(input) == 0 {
				return fail(422, "VALIDATION")
			}
			allowed := map[string]bool{}
			for _, k := range m.Fields {
				allowed[k] = true
			}
			for k := range input {
				if !allowed[k] || !columns[k] {
					return fail(422, "VALIDATION")
				}
			}
			b, _ := json.Marshal(input)
			args = append(args, string(b))
			placeholder := fmt.Sprintf("$%d", len(args))
			keys := sortedKeys(input)
			names, values, updates := []string{}, []string{}, []string{}
			for _, k := range keys {
				names = append(names, quoted(k))
				values = append(values, "v."+quoted(k))
				updates = append(updates, quoted(k)+"=v."+quoted(k))
			}
			source := "jsonb_populate_record(NULL::" + full + "," + placeholder + "::jsonb) v"
			if r.Method == "POST" {
				if len(q) > 0 {
					return fail(422, "VALIDATION")
				}
				sql = "WITH changed AS (INSERT INTO " + full + " (" + strings.Join(names, ",") + ") SELECT " + strings.Join(values, ",") + " FROM " + source + " RETURNING *) SELECT coalesce(jsonb_agg(changed),'[]'::jsonb) FROM changed"
			} else {
				sql = "WITH changed AS (UPDATE " + full + " t SET " + strings.Join(updates, ",") + " FROM " + source + " WHERE " + strings.Join(where, " AND ") + " RETURNING t.*) SELECT coalesce(jsonb_agg(changed),'[]'::jsonb) FROM changed"
			}
		}
	}
	data, e := s.query(r.Context(), uid, "authenticated", sql, args...)
	if e != nil {
		return e
	}
	status := 200
	if r.Method == "POST" {
		status = 201
	}
	write(w, status, data)
	return nil
}
