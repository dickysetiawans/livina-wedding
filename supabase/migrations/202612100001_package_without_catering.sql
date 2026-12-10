-- Apply after 202612070001_package_catering_source.sql.
BEGIN;
ALTER TABLE organizer.packages DROP CONSTRAINT packages_catering_source_check;
ALTER TABLE organizer.packages ADD CONSTRAINT packages_catering_source_check
 CHECK (catering_source IN ('unspecified','venue','package','none'));
NOTIFY pgrst, 'reload schema';
COMMIT;
