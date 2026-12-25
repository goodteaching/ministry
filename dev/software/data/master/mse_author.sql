-- --------------------------------------------------------
-- Master data: mse_author (15 rows)
--
-- Generated from the production dump goodteaching_org_min.sql of 2026-11-05 23:36 (MySQL 8.0.46).
-- Additions to production: GVW (G. V. Wigram) and JDG (J. D. Gray).
-- Correction: JGB short name 'J. G. Bellatt' -> 'J. G. Bellett'.
-- GRC is deliberately not here; see local/grc.sql.
--
-- Makes `mse_author` exactly match this script. Safe to run against production:
-- the rows are loaded into `mse_author_new` first, and only if every INSERT succeeds
-- are the tables swapped in a single RENAME TABLE, so the live table is never
-- empty or half-loaded. If anything fails, `mse_author` is untouched; drop
-- `mse_author_new` and fix the script.
-- Needs schema/structure.sql to have been run (it copies the live table definition).
-- --------------------------------------------------------

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

DROP TABLE IF EXISTS `mse_author_new`, `mse_author_old`;
CREATE TABLE `mse_author_new` LIKE `mse_author`;

INSERT INTO `mse_author_new` (`author`, `name`, `fullname`, `orgname`) VALUES
('JT', 'J. Taylor, Sr', 'James Taylor (Sr)', 'Taylor Sr, James'),
('JBS', 'J. B. Stoney', 'James Butler Stoney', 'Stoney, James'),
('JND', 'J. N. Darby', 'John Nelson Darby', 'Darby, John'),
('JR', 'J. Renton', 'Jim Renton', 'Renton, Jim'),
('FER', 'F. E. Raven', 'Frederick Edward Raven', 'Raven, Frederick'),
('CAC', 'C. A. Coates', 'Charles Andrew Coates', 'Coates, Charles'),
('VAR', 'Various', 'Various', 'Various'),
('AJG', 'A. J. Gardiner', 'Alfred John Gardiner', 'Gardiner, Alfred John'),
('CHM', 'C. H. Mackintosh', 'Charles Henry Mackintosh', 'Mackintosh, Charles Henry'),
('SMC', 'S. McCallum', 'Stanley McCallum', 'McCallum, Stanley'),
('JGB', 'J. G. Bellett', 'John Gifford Bellett', 'Bellett, John Gifford'),
('WJ', 'W. Johnson', 'William Johnson', 'Johnson, William '),
('WJH', 'W. J. House', 'W. J. House', 'House, W. J.');

-- Not yet in production
INSERT INTO `mse_author_new` (`author`, `name`, `fullname`, `orgname`) VALUES
('GVW', 'G. V. Wigram', 'George Vicesimus Wigram', 'Wigram, George Vicesimus'),
('JDG', 'J. D. Gray', 'James Duncan Gray', 'Gray, James Duncan');

RENAME TABLE `mse_author` TO `mse_author_old`, `mse_author_new` TO `mse_author`;
DROP TABLE `mse_author_old`;

SELECT COUNT(*) AS rows_expected_15 FROM `mse_author`;
