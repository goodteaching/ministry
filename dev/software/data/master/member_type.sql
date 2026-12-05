-- --------------------------------------------------------
-- Master data: member_type (3 rows)
--
-- Generated from the production dump goodteaching_org_min.sql of 2026-11-05 23:36 (MySQL 8.0.46).
--
-- Makes `member_type` exactly match this script. Safe to run against production:
-- the rows are loaded into `member_type_new` first, and only if every INSERT succeeds
-- are the tables swapped in a single RENAME TABLE, so the live table is never
-- empty or half-loaded. If anything fails, `member_type` is untouched; drop
-- `member_type_new` and fix the script.
-- Needs schema/structure.sql to have been run (it copies the live table definition).
-- --------------------------------------------------------

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

DROP TABLE IF EXISTS `member_type_new`, `member_type_old`;
CREATE TABLE `member_type_new` LIKE `member_type`;

INSERT INTO `member_type_new` (`member_type`, `type_name`, `comments`, `disp_order`) VALUES
('U', 'User', 'Ability to View all details on the site', 1),
('N', 'New User', 'No permissions yet - waiting verification', 3),
('A', 'Administrator', 'Full Administrative capabilities', 2);

RENAME TABLE `member_type` TO `member_type_old`, `member_type_new` TO `member_type`;
DROP TABLE `member_type_old`;

SELECT COUNT(*) AS rows_expected_3 FROM `member_type`;
