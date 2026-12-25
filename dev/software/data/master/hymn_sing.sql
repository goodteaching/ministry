-- --------------------------------------------------------
-- Master data: hymn_sing (30 rows)
--
-- Generated from the production dump goodteaching_org_min.sql of 2026-11-05 23:36 (MySQL 8.0.46).
--
-- Makes `hymn_sing` exactly match this script. Safe to run against production:
-- the rows are loaded into `hymn_sing_new` first, and only if every INSERT succeeds
-- are the tables swapped in a single RENAME TABLE, so the live table is never
-- empty or half-loaded. If anything fails, `hymn_sing` is untouched; drop
-- `hymn_sing_new` and fix the script.
-- Needs schema/structure.sql to have been run (it copies the live table definition).
-- --------------------------------------------------------

SET NAMES utf8mb4;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

DROP TABLE IF EXISTS `hymn_sing_new`, `hymn_sing_old`;
CREATE TABLE `hymn_sing_new` LIKE `hymn_sing`;

INSERT INTO `hymn_sing_new` (`hymn_no`, `tune_id`, `title`, `recorded_by`, `sing_url`) VALUES
(1, 767, 'Of all the Gifts Thy love bestows', 'Colin Brien', 'https://www.dropbox.com/s/jacpwfbtt1y9txx/001_0767.mp3?raw=1'),
(2, 663, 'Father, \'twas Thy love that knew us', 'Colin Brien', 'https://www.dropbox.com/s/bptxdoegladas80/002_0663.mp3?raw=1'),
(3, 603, 'As Head, O God, exalted Thou', 'Colin Brien', 'https://www.dropbox.com/s/71hhkjan1i6q7lc/003_0603.mp3?raw=1'),
(4, 746, 'Thine is the love, Lord, that draws us together', 'Colin Brien', 'https://www.dropbox.com/s/whltwbj209tt4we/004_0746.mp3?raw=1'),
(5, 316, 'Father of glory, Thine is now the praise', 'Colin Brien', 'https://www.dropbox.com/s/i2w754k8eoderoy/005_0316.mp3?raw=1'),
(6, 534, 'Jesus! How much Thy Name unfolds', 'Colin Brien', 'https://www.dropbox.com/s/exgp8lhsfgqr3t9/006_0534.mp3?raw=1'),
(7, 244, 'Hark! happy saints! loud lift your voice', 'Colin Brien', 'https://www.dropbox.com/s/x0ykf3jguvk3kqd/007_0244.mp3?raw=1'),
(8, 452, 'O God, we acknowledge', 'Colin Brien', 'https://www.dropbox.com/s/zu4xilzd46gdzkr/008_0452.mp3?raw=1'),
(10, 401, 'Our God and Father, may our souls repose', 'Colin Brien', 'https://www.dropbox.com/s/hhfm4qqidfespzb/010_0401.mp3?raw=1'),
(11, 492, 'Thou art the blest incarnate Word', 'Colin Brien', 'https://www.dropbox.com/s/hun9y0daqookwgj/011_0492.mp3?raw=1'),
(12, 438, 'Sing without ceasing, sing', 'Colin Brien', 'https://www.dropbox.com/s/p5fegxdqpwhii0i/012_0438.mp3?raw=1'),
(13, 30, 'The Father sent the Son', 'Colin Brien', 'https://www.dropbox.com/s/6vr6920mqaqoyqt/013_0030.mp3?raw=1'),
(82, 367, 'O Jesus Lord, we love Thee', 'Drew Laurie', 'https://www.dropbox.com/s/q8dcji8fdxkjsiy/082_0367.mp3?raw=1'),
(445, 311, 'Jesus, the Lord, is ris\'n', 'Drew Laurie', 'https://www.dropbox.com/s/anyhq7vsgtbr2fh/445_0311.mp3?raw=1'),
(455, 337, 'There is a Name we love to hear', 'Drew Laurie', 'https://www.dropbox.com/s/oyi4guwt55mpq23/455_0337.mp3?raw=1'),
(101, 783, 'Submitting to Thy will', 'Drew Laurie', 'https://www.dropbox.com/s/99j9j1goa1wtyoh/101_0783.mp3?raw=1'),
(14, 658, 'Hark! ten thousand voices crying', 'Colin Brien', 'https://www.dropbox.com/s/8k7wx7gkd2cyseb/014_0658.mp3?raw=1'),
(15, 354, 'Lord, on the throne Thy love\'s the same', 'Colin Brien', 'https://www.dropbox.com/s/co6491ykz71m4tb/015_0354.mp3?raw=1'),
(16, 722, 'Blest Victor, Thou, o\'er every power malign', 'Colin Brien', 'https://www.dropbox.com/s/p910m7mizlannhf/016_0722.mp3?raw=1'),
(17, 668, 'May the grace of Christ our Saviour', 'Colin Brien', 'https://www.dropbox.com/s/lqlco7w6qfiaa5q/017_0668.mp3?raw=1'),
(18, 696, 'Blest Holy Spirit, Thou, divine', 'Colin Brien', 'https://www.dropbox.com/s/p6wixl9k3e7a9nd/018_0696.mp3?raw=1'),
(19, 4, 'For ever with Thee, Lord', 'Colin Brien', 'https://www.dropbox.com/s/m3s36o9xygzkgz1/019_0004.mp3?raw=1'),
(21, 478, 'Holy Comforter divine', 'Colin Brien', 'https://www.dropbox.com/s/jmylmu2i6y0kvgg/021_0478.mp3?raw=1'),
(22, 744, 'How bright, there above, is the mercy of God!', 'Colin Brien', 'https://www.dropbox.com/s/uln2etksq24qp5v/022_0744.mp3?raw=1'),
(23, 8, 'How good is the God we adore', 'Colin Brien', 'https://www.dropbox.com/s/ii1w0nxb53cc62n/023_0008.mp3?raw=1'),
(24, 614, 'His be the Victor\'s name', 'Colin Brien', 'https://www.dropbox.com/s/frembtnbzh9oagq/024_0614.mp3?raw=1'),
(25, 571, 'Father, Thy name our souls would bless', 'Colin Brien', 'https://www.dropbox.com/s/b940z3aeqtcvhwr/025_0571.mp3?raw=1'),
(26, 523, 'Father, thy love our portion is', 'Colin Brien', 'https://www.dropbox.com/s/3ob3qtdyspqligp/026_0523.mp3?raw=1'),
(27, 410, 'O God, we rejoice in Thy greatness and might', 'Colin Brien', 'https://www.dropbox.com/s/s2jfjprz7fv53x8/027_0410.mp3?raw=1'),
(28, 393, 'Hail! Thou once despised Jesus', 'Colin Brien', 'https://www.dropbox.com/s/1uyx8b03cbygumh/028_0393.mp3?raw=1');

RENAME TABLE `hymn_sing` TO `hymn_sing_old`, `hymn_sing_new` TO `hymn_sing`;
DROP TABLE `hymn_sing_old`;

SELECT COUNT(*) AS rows_expected_30 FROM `hymn_sing`;
