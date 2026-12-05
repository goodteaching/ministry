-- --------------------------------------------------------
-- Master data: hymn_schemes (2 rows)
--
-- Generated from the production dump goodteaching_org_min.sql of 2026-11-05 23:36 (MySQL 8.0.46).
--
-- Makes `hymn_schemes` exactly match this script. Safe to run against production:
-- the rows are loaded into `hymn_schemes_new` first, and only if every INSERT succeeds
-- are the tables swapped in a single RENAME TABLE, so the live table is never
-- empty or half-loaded. If anything fails, `hymn_schemes` is untouched; drop
-- `hymn_schemes_new` and fix the script.
-- Needs schema/structure.sql to have been run (it copies the live table definition).
-- --------------------------------------------------------

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

DROP TABLE IF EXISTS `hymn_schemes_new`, `hymn_schemes_old`;
CREATE TABLE `hymn_schemes_new` LIKE `hymn_schemes`;

INSERT INTO `hymn_schemes_new` (`id`, `code`, `name`) VALUES
(1, 'GM', 'George Murray'),
(2, 'AD', 'Alan Davies');

RENAME TABLE `hymn_schemes` TO `hymn_schemes_old`, `hymn_schemes_new` TO `hymn_schemes`;
DROP TABLE `hymn_schemes_old`;

SELECT COUNT(*) AS rows_expected_2 FROM `hymn_schemes`;
