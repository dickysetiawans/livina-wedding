-- Active limits for Supabase Free: 50 MiB, 300 seconds.
BEGIN;
DO $$ DECLARE c record; BEGIN
 FOR c IN SELECT conname FROM pg_constraint WHERE conrelid='organizer.media_files'::regclass AND contype='c'
 AND (pg_get_constraintdef(oid) LIKE '%source_size_bytes%5242880%' OR pg_get_constraintdef(oid) LIKE '%status%ready%') LOOP
 EXECUTE format('ALTER TABLE organizer.media_files DROP CONSTRAINT %I',c.conname);
 END LOOP;
END $$;
ALTER TABLE organizer.media_files ADD CONSTRAINT media_source_limits CHECK ((kind='image' AND source_size_bytes<=5242880 AND duration_seconds IS NULL)
     OR (kind='video' AND source_size_bytes<=52428800));
ALTER TABLE organizer.media_files ADD CONSTRAINT media_ready_limits CHECK (status <> 'ready' OR (
   storage_bucket IS NOT NULL AND storage_bucket='organizer-media' AND storage_path IS NOT NULL
   AND storage_path !~ '(^/|\.\.)' AND size_bytes IS NOT NULL AND width IS NOT NULL AND height IS NOT NULL
   AND ((kind='image' AND mime_type IS NOT NULL AND mime_type='image/webp' AND storage_path ~ '\.webp$'
         AND greatest(width,height)<=1920 AND size_bytes<=5242880)
     OR (kind='video' AND mime_type IS NOT NULL AND mime_type='video/mp4' AND storage_path ~ '\.mp4$'
         AND greatest(width,height)<=1920 AND least(width,height)<=1080 AND size_bytes<=52428800
         AND duration_seconds IS NOT NULL AND duration_seconds<=300 AND poster_media_id IS NOT NULL))));
UPDATE storage.buckets SET file_size_limit=52428800 WHERE id IN ('organizer-staging','organizer-media');
NOTIFY pgrst,'reload schema';
COMMIT;
