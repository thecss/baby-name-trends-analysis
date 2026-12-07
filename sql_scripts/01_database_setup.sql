/* ============================================================
   FILE NAME: 01_database_setup.sql

  OBJECTIVE:
	1. Create the Baby Names database.
	2. Create the required tables.
	3. Import the baby names dataset.
	4. Insert data into regions table.
   ============================================================ */

-- Remove the existing database if it already exists
DROP SCHEMA IF EXISTS baby_names_db;

-- Create the project database
CREATE SCHEMA baby_names_db;
USE baby_names_db;


-- Create the names table to store baby name records
CREATE TABLE names (
  State CHAR(2),
  Gender CHAR(1),
  Year INT,
  Name VARCHAR(45),
  Births INT);

-- Create the regions table to map each state to its region
CREATE TABLE regions (
  State CHAR(2),
  Region VARCHAR(45));

-- Enable local data file loading
SET GLOBAL local_infile=true;

-- Import baby names records from the CSV file
LOAD DATA LOCAL INFILE "C:/Users/workt/OneDrive/Documents/datasets/baby-name/names_data.csv"
INTO TABLE names
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n';

-- Insert data into table regions
INSERT INTO regions VALUES ('AL', 'South'),
('AK', 'Pacific'),
('AZ', 'Mountain'),
('AR', 'South'),
('CA', 'Pacific'),
('CO', 'Mountain'),
('CT', 'New_England'),
('DC', 'Mid_Atlantic'),
('DE', 'South'),
('FL', 'South'),
('GA', 'South'),
('HI', 'Pacific'),
('ID', 'Mountain'),
('IL', 'Midwest'),
('IN', 'Midwest'),
('IA', 'Midwest'),
('KS', 'Midwest'),
('KY', 'South'),
('LA', 'South'),
('ME', 'New_England'),
('MD', 'South'),
('MA', 'New_England'),
('MN', 'Midwest'),
('MS', 'South'),
('MO', 'Midwest'),
('MT', 'Mountain'),
('NE', 'Midwest'),
('NV', 'Mountain'),
('NH', 'New England'),
('NJ', 'Mid_Atlantic'),
('NM', 'Mountain'),
('NY', 'Mid_Atlantic'),
('NC', 'South'),
('ND', 'Midwest'),
('OH', 'Midwest'),
('OK', 'South'),
('OR', 'Pacific'),
('PA', 'Mid_Atlantic'),
('RI', 'New_England'),
('SC', 'South'),
('SD', 'Midwest'),
('TN', 'South'),
('TX', 'South'),
('UT', 'Mountain'),
('VT', 'New_England'),
('VA', 'South'),
('WA', 'Pacific'),
('WV', 'South'),
('WI', 'Midwest'),
('WY', 'Mountain');
