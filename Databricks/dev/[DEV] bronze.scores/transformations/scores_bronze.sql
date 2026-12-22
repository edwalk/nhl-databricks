CREATE OR REFRESH STREAMING TABLE nhl_dev.bronze.scores AS
SELECT
    *
FROM STREAM read_files('/Volumes/nhl_dev/landing/raw', format => 'parquet');