CREATE DATABASE ev_demand_db;

USE ev_demand_db;
USE ev_demand_db;

CREATE TABLE ev_sales (
    id INT AUTO_INCREMENT PRIMARY KEY,

    date DATE,
    county VARCHAR(100),
    state VARCHAR(10),
    vehicle_primary_use VARCHAR(50),

    battery_electric_vehicles INT,
    plug_in_hybrid_electric_vehicles INT,
    ev_total INT,
    non_electric_vehicle_total INT,
    total_vehicles INT,

    percent_electric_vehicles DECIMAL(6,2)
);
SHOW DATABASES;

USE ev_demand_db;

SHOW TABLES;

DESCRIBE ev_sales;
USE ev_demand_db;

SHOW CREATE TABLE ev_sales;
USE ev_demand_db;

CREATE TABLE ev_sales_raw (
    id INT AUTO_INCREMENT PRIMARY KEY,

    date_text VARCHAR(40),
    county VARCHAR(100),
    state VARCHAR(10),
    vehicle_primary_use VARCHAR(50),

    battery_electric_vehicles INT,
    plug_in_hybrid_electric_vehicles INT,
    ev_total INT,
    non_ev_total INT,
    total_vehicles INT,

    percent_ev DECIMAL(6,2),

    imported_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
SHOW TABLES;

DESCRIBE ev_sales_raw;