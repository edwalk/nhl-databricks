CREATE OR REFRESH STREAMING TABLE nhl_prod.bronze.scores AS
SELECT
  *
FROM STREAM read_files(
  '/Volumes/nhl_prod/landing/raw/',
  format => 'parquet'
);