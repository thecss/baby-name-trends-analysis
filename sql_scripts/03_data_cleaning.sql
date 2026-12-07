/* ============================================================
   FILE NAME: 03_data_cleaning.sql

   OBJECTIVE:
   1. Standardize inconsistent region names.
   2. Ensure consistent region naming across the dataset.
   ============================================================ */

-- Replace 'New England' with 'New_England' for consistency
UPDATE regions
SET Region = 'New_England'
WHERE Region = 'New England';

-- Verify the standardized region names
SELECT DISTINCT Region
FROM regions;