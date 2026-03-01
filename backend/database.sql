-- =====================================================
-- Gulftecs Database Setup
-- PostgreSQL Database
-- =====================================================

-- =====================================================
-- STEP 1: Create the database (Run in psql or pgAdmin)
-- =====================================================
-- CREATE DATABASE gulftecs;

-- =====================================================
-- STEP 2: Create products table
-- =====================================================

CREATE TABLE IF NOT EXISTS products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- STEP 3: Sample Insert Queries
-- =====================================================

-- Industrial Control Systems
INSERT INTO products (name, description, price, image_url) VALUES
('PLC Controller Pro X500', 'Advanced programmable logic controller with AI integration for industrial automation. Features high-speed processing, multiple I/O ports, and seamless connectivity.', 2499.99, 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400'),
('Industrial Robot Arm AR-200', '6-axis robotic arm for assembly and manufacturing. High precision, payload capacity 50kg, with advanced motion control.', 15999.99, 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=400'),
('Smart Sensor Array Kit', 'Complete suite of industrial sensors including temperature, pressure, humidity, and vibration sensors with wireless connectivity.', 899.99, 'https://images.unsplash.com/photo-1563770095-39d468f95742?w=400'),
('Human-Machine Interface Panel', '15-inch touchscreen HMI with rugged design for industrial environments. Supports multiple protocols.', 1899.99, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400'),
('Variable Frequency Drive VFD-3000', 'Energy-efficient motor controller with advanced vector control. For 3-phase induction motors up to 30HP.', 1299.99, 'https://images.unsplash.com/photo-1581092160562-40aa08e78837?w=400');

-- Industrial Equipment
INSERT INTO products (name, description, price, image_url) VALUES
('Hydraulic Power Unit HPU-500', 'High-performance hydraulic power system for heavy machinery. 5000 PSI max pressure, 50 GPM flow rate.', 8499.99, 'https://images.unsplash.com/photo-1504917595217-d4dc5ebe6122?w=400'),
('Pneumatic Control Station', 'Complete pneumatic automation system with compressor, valves, and air preparation units.', 3499.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400'),
('Conveyor Belt System 10M', 'Modular conveyor belt system, 10 meters length, adjustable speed, with safety features.', 5999.99, 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=400'),
('Industrial CNC Mill CNC-500', '5-axis CNC milling machine for precision manufacturing. Spindle speed up to 24000 RPM.', 45999.99, 'https://images.unsplash.com/photo-1565043589221-1a6fd9ae45c7?w=400'),
('Welding Robot System WRS-150', 'Automated MIG/ TIG welding system with positioner and welding torch. For medium to heavy fabrication.', 22999.99, 'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=400');

-- Electrical & Power
INSERT INTO products (name, description, price, image_url) VALUES
('Industrial UPS System 10KVA', 'Uninterruptible power supply for critical equipment. Online double-conversion, 10 minute backup at full load.', 6999.99, 'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?w=400'),
('Power Distribution Panel PDP-400', 'Main distribution panel with circuit breakers, surge protection, and monitoring system.', 4599.99, 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400'),
('Solar Inverter Array 50KW', 'Commercial solar power inverter system for industrial installations. 98.5% efficiency rating.', 12499.99, 'https://images.unsplash.com/photo-1509391366360-2e959784a276?w=400'),
('Electric Motor 50HP', 'Premium efficiency IE4 induction motor. 3-phase, 50HP, 1800 RPM, TEFC enclosure.', 2899.99, 'https://images.unsplash.com/photo-1558346490-a72e53ae2d4f?w=400'),
('Generator Set 100KW', 'Diesel generator for backup power. Sound-attenuated enclosure, automatic transfer switch included.', 18999.99, 'https://images.unsplash.com/photo-1565043589221-1a6fd9ae45c7?w=400');

-- Safety & Protection
INSERT INTO products (name, description, price, image_url) VALUES
('Safety Light Curtain SLC-400', 'Type 4 safety light curtain for machine guarding. 400mm protected height, IP65 rated.', 1299.99, 'https://images.unsplash.com/photo-1563770095-39d468f95742?w=400'),
('Emergency Stop System ESS-PRO', 'Comprehensive emergency stop system with mushroom buttons, safety relays, and indicators.', 599.99, 'https://images.unsplash.com/photo-1581092160562-40aa08e78837?w=400'),
('Industrial Safety Goggles Pro', 'ANSI Z87.1 certified safety eyewear with anti-fog coating. Pack of 12 units.', 149.99, 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400'),
('Fire Suppression System FSS-100', 'Automated fire suppression system for industrial facilities. FM-200 agent, detection and control panel included.', 15999.99, 'https://images.unsplash.com/photo-1518770660439-4636190af475?w=400'),
('Ear Protection Set EPS-50', 'Industrial ear protection kit including earmuffs and disposable earplugs. NRR 33dB. Pack of 50 sets.', 299.99, 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400');

-- Tools & Instruments
INSERT INTO products (name, description, price, image_url) VALUES
('Digital Multimeter DMM-800', 'Industrial-grade digital multimeter with True RMS, CAT IV 1000V rating, and data logging.', 449.99, 'https://images.unsplash.com/photo-1563770095-39d468f95742?w=400'),
('Thermal Imaging Camera TIC-500', 'Handheld thermal camera for predictive maintenance. -20°C to 500°C range, 320x240 resolution.', 3999.99, 'https://images.unsplash.com/photo-1581092160562-40aa08e78837?w=400'),
('Oscilloscope Osc-200', 'Digital storage oscilloscope, 200MHz bandwidth, 2GSa/s sample rate, 4 channels.', 2199.99, 'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=400'),
('Laser Distance Meter LDM-100', 'Professional laser measuring tool with Bluetooth connectivity. Range up to 100 meters.', 349.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400'),
('Torque Wrench Set TWS-10', 'Digital torque wrench set, 10-1000 Nm range. Includes case and calibration certificate.', 799.99, 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400');

-- =====================================================
-- STEP 4: Verify data
-- =====================================================

-- Select all products
-- SELECT * FROM products;

-- Count total products
-- SELECT COUNT(*) FROM products;
