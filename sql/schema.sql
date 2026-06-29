-- Create Database
CREATE DATABASE road_accident_db;

-- Use Database
USE road_accident_db;


-- Create Table accidents_raw
CREATE TABLE accidents_raw (
    accident_id VARCHAR(20),
    date VARCHAR(20),
    time VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(50),
    weather VARCHAR(50),
    road_type VARCHAR(50),
    vehicle_type VARCHAR(50),
    cause VARCHAR(100),
    severity VARCHAR(20),
    casualties VARCHAR(10)
);
