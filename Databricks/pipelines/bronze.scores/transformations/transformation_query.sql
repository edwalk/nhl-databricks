CREATE OR REFRESH STREAMING TABLE IDENTIFIER(:target_table) AS
SELECT *
FROM STREAM read_files(
  :source_volume,
  format => 'parquet',
  schemaEvolutionMode => 'addNewColumns'
)
WHERE games IS NOT NULL;
