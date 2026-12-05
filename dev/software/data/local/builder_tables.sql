-- --------------------------------------------------------
-- LOCAL BUILD ONLY -- never run in production.
--
-- What a MseBuilder database needs on top of schema/structure.sql:
--   * five tables the builder uses that production does not have
--     (definitions from MseBuilder/Data/create_tables.sql, the local database)
--   * mse_text.localrow, which MseBuilder writes for every paragraph
--     (DatabaseLayer InsertText) but production does not have.
-- Safe to re-run: CREATE TABLE IF NOT EXISTS, and the column is only added if missing.
-- --------------------------------------------------------

SET NAMES utf8mb4;

-- Article groups ($ lines). Written by CreateArticleGroup, cleared per volume.
CREATE TABLE IF NOT EXISTS `mse_articlegroup` (
  `author` varchar(10) NOT NULL DEFAULT '',
  `vol` int NOT NULL DEFAULT '0',
  `articlegroup` varchar(500) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `groupdate` varchar(255) DEFAULT NULL,
  `summary` varchar(1000) DEFAULT NULL,
  `localrow` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`author`,`vol`,`localrow`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- Bible references MseBuilder could not parse (the builder error grid).
CREATE TABLE IF NOT EXISTS `mse_bible_ref_error` (
  `author` varchar(10) NOT NULL DEFAULT '',
  `vol` int NOT NULL DEFAULT '0',
  `page` int NOT NULL DEFAULT '0',
  `para` int NOT NULL DEFAULT '0',
  `ref` int NOT NULL DEFAULT '0',
  `error_code` char(1) NOT NULL DEFAULT '',
  `text` varchar(1000) DEFAULT NULL,
  KEY `author_vol` (`author`,`vol`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- Bible verse text, used when the builder loads a Bible version.
CREATE TABLE IF NOT EXISTS `mse_bible_text` (
  `verid` int UNSIGNED NOT NULL,
  `bookid` int UNSIGNED NOT NULL,
  `chapter` int UNSIGNED NOT NULL,
  `verse` int UNSIGNED NOT NULL,
  `text` text NOT NULL,
  PRIMARY KEY (`verid`,`bookid`,`chapter`,`verse`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- Article collections for the ebook build.
CREATE TABLE IF NOT EXISTS `mse_collection` (
  `collectionid` int NOT NULL,
  `collectionname` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`collectionid`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- Articles in each collection.
CREATE TABLE IF NOT EXISTS `mse_collection_article` (
  `collectionid` int NOT NULL,
  `articleno` int NOT NULL,
  `author` varchar(10) NOT NULL DEFAULT '',
  `vol` int NOT NULL DEFAULT '0',
  `page` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`collectionid`,`articleno`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- mse_text.localrow (MySQL has no ADD COLUMN IF NOT EXISTS, hence the check)
SET @add_localrow = (SELECT IF(COUNT(*) = 0,
  'ALTER TABLE `mse_text` ADD COLUMN `localrow` int DEFAULT 0 AFTER `article_localrow`',
  'SELECT ''mse_text.localrow already exists'' AS note')
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'mse_text' AND COLUMN_NAME = 'localrow');
PREPARE s FROM @add_localrow;
EXECUTE s;
DEALLOCATE PREPARE s;
