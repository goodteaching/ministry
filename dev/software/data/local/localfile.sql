-- --------------------------------------------------------
-- LOCAL BUILD ONLY -- never run in production.
--
-- Sets mse_volume.localfile, which MseBuilder reads to find each volume's text file:
--   C:\Dev\ministry\dev\text\ministry\<folder>\<folder><vol>.txt
-- The website never reads localfile; production keeps it blank.
-- Run after master/mse_volume.sql (and local/grc.sql if used) every time they are reloaded.
--
-- Backslashes: MseBuilder (Volume.LocalFile) expects doubled backslashes in the stored
-- value and turns each \\ back into \. In a MySQL string literal '\\' stores one
-- backslash, so '\\\\' below stores two. (Assumes sql_mode has no NO_BACKSLASH_ESCAPES.)
-- localfile = '1' is a special value in MseBuilder, so such rows are left alone.
-- --------------------------------------------------------

UPDATE mse_volume
SET localfile = CONCAT('C:\\\\Dev\\\\ministry\\\\dev\\\\text\\\\ministry\\\\',
                       LOWER(author), '\\\\', LOWER(author), vol, '.txt')
WHERE localfile <> '1';

SELECT author, vol, localfile FROM mse_volume ORDER BY author, vol LIMIT 5;
