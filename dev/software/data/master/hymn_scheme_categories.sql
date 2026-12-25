-- --------------------------------------------------------
-- Master data: hymn_scheme_categories (14 rows)
--
-- Generated from the production dump goodteaching_org_min.sql of 2026-11-05 23:36 (MySQL 8.0.46).
--
-- Makes `hymn_scheme_categories` exactly match this script. Safe to run against production:
-- the rows are loaded into `hymn_scheme_categories_new` first, and only if every INSERT succeeds
-- are the tables swapped in a single RENAME TABLE, so the live table is never
-- empty or half-loaded. If anything fails, `hymn_scheme_categories` is untouched; drop
-- `hymn_scheme_categories_new` and fix the script.
-- Needs schema/structure.sql to have been run (it copies the live table definition).
-- --------------------------------------------------------

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

DROP TABLE IF EXISTS `hymn_scheme_categories_new`, `hymn_scheme_categories_old`;
CREATE TABLE `hymn_scheme_categories_new` LIKE `hymn_scheme_categories`;

INSERT INTO `hymn_scheme_categories_new` (`id`, `code`, `name`, `scheme_id`, `disp_order`) VALUES
(1, 'SL1', 'Service of God - Lord Jesus - 1st Hymn', 1, 1),
(2, 'SLW', 'Service of God - Lord Jesus - Worship', 1, 2),
(3, 'SLB', 'Service of God - Lord Jesus - Brethren', 1, 3),
(4, 'SLM', 'Service of God - Lord Jesus - Marital', 1, 4),
(5, 'SS', 'Service of God - Holy Spirit', 1, 5),
(6, 'SF', 'Service of God - Father', 1, 6),
(7, 'ST', 'Service of God - Trinity', 1, 7),
(8, 'SG', 'Service of God - God', 1, 8),
(9, 'M', 'Ministry Meeting', 1, 9),
(10, 'R', 'Reading', 1, 9),
(11, 'C', 'Care Meeting', 1, 9),
(12, 'B', 'Burial', 1, 9),
(13, 'P', 'Prayer Meeting', 1, 9),
(14, 'G', 'Gospel', 1, 9);

RENAME TABLE `hymn_scheme_categories` TO `hymn_scheme_categories_old`, `hymn_scheme_categories_new` TO `hymn_scheme_categories`;
DROP TABLE `hymn_scheme_categories_old`;

SELECT COUNT(*) AS rows_expected_14 FROM `hymn_scheme_categories`;
