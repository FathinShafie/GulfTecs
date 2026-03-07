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
    category VARCHAR(100),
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

-- Pneumatics - Miniature Cylinders
INSERT INTO products (name, description, price, image_url, category) VALUES
('Miniature Cylinder A23 (Magnetic)', 'Double acting miniature cylinder. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Standard strokes up to 500mm, longer strokes on request. Adjustable cushioning at both ends. Wide varieties of standard mountings & accessories.', 189.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Miniature Cylinder A24 (Non-Magnetic)', 'Double acting non-magnetic miniature cylinder. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Adjustable cushioning at both ends.', 179.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Miniature Cylinder A20 (Double Ended)', 'Double ended cylinder. Conforms to VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Standard strokes up to 500mm. Adjustable cushioning at both ends.', 229.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Miniature Cylinder A21 (Double Ended)', 'Double ended cylinder with enhanced features. Conforms to VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm.', 239.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Compact Cylinder A63 (Magnetic)', 'Double acting compact cylinder. Conforms to ISO 21287 standards. Bore sizes: Ø25, 32, 40, 50, 63, 80 & 100mm. Reed switches for magnetic cylinders. Elastomer cushion pad at both ends.', 159.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Compact Cylinder A64 (Non-Magnetic)', 'Double acting non-magnetic compact cylinder. Conforms to ISO 21287 standards. Bore sizes: Ø25, 32, 40, 50, 63, 80 & 100mm.', 149.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Compact Cylinder A60 (Double Ended)', 'Double ended compact cylinder. Conforms to ISO 21287 standards. Bore sizes: Ø25, 32, 40, 50, 63, 80 & 100mm. Wide varieties of standard mountings & accessories.', 199.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Compact Cylinder A61 (Double Ended)', 'Double ended compact cylinder with enhanced features. Conforms to ISO 21287 standards.', 209.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Micro Cylinder A51 (Non-Magnetic)', 'Micro cylinder non-magnetic. Conforms to ISO 6432 and CETOP standards. Bore sizes: Ø12, 16, 20 & 25mm. Elastomer cushion pad at both ends.', 89.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Micro Cylinder A52 (Magnetic)', 'Micro cylinder magnetic with reed switches. Conforms to ISO 6432 and CETOP standards. Bore sizes: Ø12, 16, 20 & 25mm.', 99.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Micro Cylinder A53 (Double Ended)', 'Double ended micro cylinder. Conforms to ISO 6432 and CETOP standards. Bore sizes: Ø12, 16, 20 & 25mm.', 119.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Micro Cylinder A54 (Double Ended)', 'Double ended micro cylinder with accessories. Conforms to ISO 6432 and CETOP standards.', 129.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Standard Cylinder A25 (Magnetic)', 'Standard cylinder magnetic. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Adjustable cushioning at both ends.', 249.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Standard Cylinder A26 (Non-Magnetic)', 'Standard cylinder non-magnetic. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm.', 239.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Standard Cylinder A27 (Magnetic)', 'Standard magnetic cylinder with enhanced features. Conforms to ISO 15552 / VDMA 24562 standards.', 259.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Standard Cylinder A28 (Non-Magnetic)', 'Standard non-magnetic cylinder. Conforms to ISO 15552 / VDMA 24562 standards.', 249.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - Solenoid Valves
INSERT INTO products (name, description, price, image_url, category) VALUES
('Solenoid Valve Series J (2/2 Way)', '2/2 way solenoid valve. Direct and pilot operated valves. G1/4 and G1/2 sizes. Pressure up to 10 bar. AC / DC coils. Wide range of standard coil voltages. Coils suitable for DIN connectors.', 79.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Solenoid Valve Series J (3/2 Way)', '3/2 way solenoid valve. Direct and pilot operated. G1/4 and G1/2 sizes. Pressure up to 10 bar. AC / DC coils.', 89.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Solenoid Valve Series J (5/2 Way)', '5/2 way solenoid valve. Direct and pilot operated valves. G1/4 and G1/2 sizes. Pressure up to 10 bar.', 99.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Solenoid Valve Series KA (3/2 NO)', '3/2 normally open external pilot operated solenoid valve. Single solenoid operated. Suitable for manifold mounting. Wide range of manifolds available.', 109.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Solenoid Valve Series KB (3/2 NC)', '3/2 normally closed external pilot operated solenoid valve. Single solenoid operated. Wide range of coil voltages.', 109.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Solenoid Valve Series KC (5/2 Way)', '5/2 way external pilot operated solenoid valve. Single and double solenoid operated versions. Spring centered versions available.', 129.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Solenoid Valve 5/3 Way (Double Solenoid)', '5/3 external pilot operated double solenoid operated spring centered valve. Conforms to DIN 43650 standards.', 149.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - Compact Valves
INSERT INTO products (name, description, price, image_url, category) VALUES
('Compact Valve DS2 G1/8', 'Compact valve series DS2. Size: G1/8. Air preparation valve. 3/2 and 5/2 hand lever and push pull versions. 5/3 hand lever spring centered versions. Suitable for panel mounting.', 69.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Compact Valve DS2 G1/4', 'Compact valve series DS2. Size: G1/4. Mounting provision for individual unit.', 79.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Compact Valve DS2 G1/2', 'Compact valve series DS2. Size: G1/2. Wide range of configurations available.', 89.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - Air Preparation Units (FRL)
INSERT INTO products (name, description, price, image_url, category) VALUES
('Air Filter FRL G1/4', 'Air Filter. Size: G1/4. Filter-Regulator-Lubricator combination units. FRL modular units for easy maintenance. Automatic drain (internal & external).', 59.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Air Filter FRL G3/8', 'Air Filter. Size: G3/8. Filter-Regulator-Lubricator combination units. FRL modular units for easy maintenance.', 69.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Air Filter FRL G1/2', 'Air Filter. Size: G1/2. Filter-Regulator-Lubricator combination units. Wall and Panel mounting brackets included.', 79.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Air Filter FRL G3/4', 'Air Filter. Size: G3/4. High flow capacity. Automatic drain.', 89.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Air Filter FRL G1', 'Air Filter. Size: G1. Large capacity filter regulator lubricator unit.', 99.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Precision Regulator G1/8', 'Precision Regulator. Size: G1/8. For precise air pressure control.', 49.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Precision Regulator G1/4', 'Precision Regulator. Size: G1/4. High precision pressure regulation.', 54.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Precision Regulator G1/2', 'Precision Regulator. Size: G1/2. For industrial applications.', 64.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('FRL Modular Unit Complete', 'Complete FRL modular unit. Filter-Regulator-Lubricator combination. Connecting nipples and pressure gauges included. Easy maintenance design.', 149.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - Manually Operated Valves
INSERT INTO products (name, description, price, image_url, category) VALUES
('Manual Valve DS2 G1/8 (3/2)', 'Manually operated valve. Size: G1/8. 3/2 NO, NC versions. Poppet seating arrangement. No exhaust overlap.', 45.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Manual Valve DS2 G1/4 (3/2)', 'Manually operated valve. Size: G1/4. Basic, Roller lever, Idle return roller lever versions.', 49.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Manual Valve DS2 G1/2 (3/2)', 'Manually operated valve. Size: G1/2. Foot operated valve with Lock available.', 59.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Manual Valve DS2 G1/8 (5/2)', 'Manually operated valve. Size: G1/8. 5/2 versions. Finger lever and Hand lever versions available.', 55.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Manual Valve DS2 G1/4 (5/2)', 'Manually operated valve. Size: G1/4. 5/2 versions. Wide variety of operators.', 59.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Manual Valve DS2 G1/2 (5/2)', 'Manually operated valve. Size: G1/2. High flow capacity.', 69.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - One Touch Fittings
INSERT INTO products (name, description, price, image_url, category) VALUES
('One Touch Fitting Straight M5', 'One Touch Fitting. Straight type. Size: M5. Suitable for Nylon, PU tubings. Available in sizes 4,6,8,10,12,14,16mm OD. Fast and instant connection. Bubble tight sealing.', 2.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting Straight 1/8', 'One Touch Fitting. Straight type. Size: 1/8. More than 300 models available.', 3.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting Straight 1/4', 'One Touch Fitting. Straight type. Size: 1/4. Instant connection/removal.', 3.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting Straight 3/8', 'One Touch Fitting. Straight type. Size: 3/8.', 4.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting Straight 1/2', 'One Touch Fitting. Straight type. Size: 1/2.', 4.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting L Type M5', 'One Touch Fitting. L type. Size: M5. Bubble tight sealing.', 3.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting L Type 1/4', 'One Touch Fitting. L type. Size: 1/4. L, Y, T and many configurations.', 4.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting L Type 3/8', 'One Touch Fitting. L type. Size: 3/8.', 4.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting Y Type M5', 'One Touch Fitting. Y type. Size: M5. Multiple configurations.', 3.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting Y Type 1/4', 'One Touch Fitting. Y type. Size: 1/4.', 4.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting T Type M5', 'One Touch Fitting. T type. Size: M5.', 3.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('One Touch Fitting T Type 1/4', 'One Touch Fitting. T type. Size: 1/4.', 4.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - Inline Airline Valves
INSERT INTO products (name, description, price, image_url, category) VALUES
('Inline Flow Control Valve GR M5', 'Flow control valve. Series GR. Size: M5. Inline installation. Control air flow in pneumatic circuits.', 12.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Flow Control Valve GR 1/4', 'Flow control valve. Series GR. Size: 1/4. Precision flow regulation.', 14.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Flow Control Valve GR 3/8', 'Flow control valve. Series GR. Size: 3/8.', 16.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Slide Valve GS M5', 'Slide valve. Series GS. Size: M5. Manual control valve.', 15.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Slide Valve GS 1/4', 'Slide valve. Series GS. Size: 1/4. Inline airline valve.', 17.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Non Return Valve GV M5', 'Non return valve. Series GV. Size: M5. Prevents backflow.', 8.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Non Return Valve GV 1/4', 'Non return valve. Series GV. Size: 1/4. One-way air flow.', 10.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Inline Non Return Valve GV 3/8', 'Non return valve. Series GV. Size: 3/8.', 12.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- Pneumatics - Tubing
INSERT INTO products (name, description, price, image_url, category) VALUES
('Polyurethane Coiled Tube 4mm', 'Polyurethane Coiled Tube. Self retracting & space saving. Available in colors: Blue, Silver gray, Red, Black and Yellow. Size: Ø4mm OD.', 8.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Polyurethane Coiled Tube 6mm', 'Polyurethane Coiled Tube. Self retracting. Size: Ø6mm OD. Multiple colors available.', 9.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Polyurethane Coiled Tube 8mm', 'Polyurethane Coiled Tube. Self retracting. Size: Ø8mm OD. Space saving design.', 11.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Polyurethane Coiled Tube 10mm', 'Polyurethane Coiled Tube. Self retracting. Size: Ø10mm OD.', 13.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Polyurethane Coiled Tube 12mm', 'Polyurethane Coiled Tube. Self retracting. Size: Ø12mm OD.', 15.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 4mm (Blue)', 'Colored Polyurethane Tube. Provides differentiation of air line in pneumatic circuits. Size: Ø4mm OD. Color: Blue.', 3.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 6mm (Blue)', 'Colored Polyurethane Tube. Size: Ø6mm OD. Color: Blue. Multiple colors available.', 4.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 8mm (Silver)', 'Colored Polyurethane Tube. Size: Ø8mm OD. Color: Silver.', 4.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 10mm (Transparent)', 'Colored Polyurethane Tube. Size: Ø10mm OD. Color: Transparent.', 5.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 12mm (Red)', 'Colored Polyurethane Tube. Size: Ø12mm OD. Color: Red.', 5.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 14mm (Yellow)', 'Colored Polyurethane Tube. Size: Ø14mm OD. Color: Yellow.', 6.49, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics'),
('Colored Polyurethane Tube 16mm (Black)', 'Colored Polyurethane Tube. Size: Ø16mm OD. Color: Black.', 6.99, 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400', 'Pneumatics');

-- =====================================================
-- STEP 4: Verify data
-- =====================================================

-- Select all products
-- SELECT * FROM products;

-- Count total products
-- SELECT COUNT(*) FROM products;
