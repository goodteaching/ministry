-- Runs every master data script (mysql client: SOURCE needs to be run from dev/software/data).
-- In phpMyAdmin, import the files one by one instead.

SOURCE master/mse_author.sql;
SOURCE master/mse_volume.sql;
SOURCE master/mse_bible_book.sql;
SOURCE master/mse_bible_version.sql;
SOURCE master/mse_release_history.sql;
SOURCE master/member_type.sql;
SOURCE master/authors.sql;
SOURCE master/hymn.sql;
SOURCE master/hymn_de.sql;
SOURCE master/hymn_it.sql;
SOURCE master/hymn_nl.sql;
SOURCE master/hymn_line.sql;
SOURCE master/hymn_line_de.sql;
SOURCE master/hymn_line_it.sql;
SOURCE master/hymn_line_nl.sql;
SOURCE master/hymn_meter.sql;
SOURCE master/hymn_categories.sql;
SOURCE master/hymn_schemes.sql;
SOURCE master/hymn_scheme_categories.sql;
SOURCE master/hymn_tune.sql;
SOURCE master/hymn_sing.sql;
