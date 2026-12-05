-- --------------------------------------------------------
-- Master data: mse_bible_version (2 rows)
--
-- Generated from the production dump goodteaching_org_min.sql of 2026-11-05 23:36 (MySQL 8.0.46).
--
-- Makes `mse_bible_version` exactly match this script. Safe to run against production:
-- the rows are loaded into `mse_bible_version_new` first, and only if every INSERT succeeds
-- are the tables swapped in a single RENAME TABLE, so the live table is never
-- empty or half-loaded. If anything fails, `mse_bible_version` is untouched; drop
-- `mse_bible_version_new` and fix the script.
-- Needs schema/structure.sql to have been run (it copies the live table definition).
-- --------------------------------------------------------

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

DROP TABLE IF EXISTS `mse_bible_version_new`, `mse_bible_version_old`;
CREATE TABLE `mse_bible_version_new` LIKE `mse_bible_version`;

INSERT INTO `mse_bible_version_new` (`verid`, `vercode`, `versionname`) VALUES
(1, 'JND', 'Darby Translation'),
(2, 'KJV', 'King James Version');

RENAME TABLE `mse_bible_version` TO `mse_bible_version_old`, `mse_bible_version_new` TO `mse_bible_version`;
DROP TABLE `mse_bible_version_old`;

SELECT COUNT(*) AS rows_expected_2 FROM `mse_bible_version`;
