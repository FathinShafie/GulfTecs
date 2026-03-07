/**
 * Seed Script - Populates database with Pneumatics products from PDF
 * Run with: node seed.js
 */

const pool = require('./src/config/database');

const products = [
  // ============ Miniature Cylinders ============
  {
    name: 'Miniature Cylinder A23 (Magnetic)',
    description: 'Double acting miniature cylinder. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Standard strokes up to 500mm, longer strokes on request. Adjustable cushioning at both ends. Wide varieties of standard mountings & accessories.',
    price: 189.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Miniature Cylinder A24 (Non-Magnetic)',
    description: 'Double acting non-magnetic miniature cylinder. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Adjustable cushioning at both ends.',
    price: 179.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Miniature Cylinder A20 (Double Ended)',
    description: 'Double ended cylinder. Conforms to VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Standard strokes up to 500mm. Adjustable cushioning at both ends.',
    price: 229.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Miniature Cylinder A21 (Double Ended)',
    description: 'Double ended cylinder with enhanced features. Conforms to VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm.',
    price: 239.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Compact Cylinder A63 (Magnetic)',
    description: 'Double acting compact cylinder. Conforms to ISO 21287 standards. Bore sizes: Ø25, 32, 40, 50, 63, 80 & 100mm. Reed switches for magnetic cylinders. Elastomer cushion pad at both ends.',
    price: 159.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Compact Cylinder A64 (Non-Magnetic)',
    description: 'Double acting non-magnetic compact cylinder. Conforms to ISO 21287 standards. Bore sizes: Ø25, 32, 40, 50, 63, 80 & 100mm.',
    price: 149.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Compact Cylinder A60 (Double Ended)',
    description: 'Double ended compact cylinder. Conforms to ISO 21287 standards. Bore sizes: Ø25, 32, 40, 50, 63, 80 & 100mm. Wide varieties of standard mountings & accessories.',
    price: 199.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Compact Cylinder A61 (Double Ended)',
    description: 'Double ended compact cylinder with enhanced features. Conforms to ISO 21287 standards.',
    price: 209.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Micro Cylinder A51 (Non-Magnetic)',
    description: 'Micro cylinder non-magnetic. Conforms to ISO 6432 and CETOP standards. Bore sizes: Ø12, 16, 20 & 25mm. Elastomer cushion pad at both ends.',
    price: 89.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Micro Cylinder A52 (Magnetic)',
    description: 'Micro cylinder magnetic with reed switches. Conforms to ISO 6432 and CETOP standards. Bore sizes: Ø12, 16, 20 & 25mm.',
    price: 99.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Micro Cylinder A53 (Double Ended)',
    description: 'Double ended micro cylinder. Conforms to ISO 6432 and CETOP standards. Bore sizes: Ø12, 16, 20 & 25mm.',
    price: 119.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Micro Cylinder A54 (Double Ended)',
    description: 'Double ended micro cylinder with accessories. Conforms to ISO 6432 and CETOP standards.',
    price: 129.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Standard Cylinder A25 (Magnetic)',
    description: 'Standard cylinder magnetic. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm. Adjustable cushioning at both ends.',
    price: 249.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Standard Cylinder A26 (Non-Magnetic)',
    description: 'Standard cylinder non-magnetic. Conforms to ISO 15552 / VDMA 24562 standards. Bore sizes: Ø32, 40, 50, 63, 80, 100 & 125mm.',
    price: 239.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Standard Cylinder A27 (Magnetic)',
    description: 'Standard magnetic cylinder with enhanced features. Conforms to ISO 15552 / VDMA 24562 standards.',
    price: 259.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Standard Cylinder A28 (Non-Magnetic)',
    description: 'Standard non-magnetic cylinder. Conforms to ISO 15552 / VDMA 24562 standards.',
    price: 249.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ Solenoid Valves - Series J ============
  {
    name: 'Solenoid Valve Series J (2/2 Way)',
    description: '2/2 way solenoid valve. Direct and pilot operated valves. G1/4 and G1/2 sizes. Pressure up to 10 bar. AC / DC coils. Wide range of standard coil voltages. Coils suitable for DIN connectors.',
    price: 79.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Solenoid Valve Series J (3/2 Way)',
    description: '3/2 way solenoid valve. Direct and pilot operated. G1/4 and G1/2 sizes. Pressure up to 10 bar. AC / DC coils.',
    price: 89.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Solenoid Valve Series J (5/2 Way)',
    description: '5/2 way solenoid valve. Direct and pilot operated valves. G1/4 and G1/2 sizes. Pressure up to 10 bar.',
    price: 99.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Solenoid Valve Series KA (3/2 NO)',
    description: '3/2 normally open external pilot operated solenoid valve. Single solenoid operated. Suitable for manifold mounting. Wide range of manifolds available.',
    price: 109.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Solenoid Valve Series KB (3/2 NC)',
    description: '3/2 normally closed external pilot operated solenoid valve. Single solenoid operated. Wide range of coil voltages.',
    price: 109.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Solenoid Valve Series KC (5/2 Way)',
    description: '5/2 way external pilot operated solenoid valve. Single and double solenoid operated versions. Spring centered versions available.',
    price: 129.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Solenoid Valve 5/3 Way (Double Solenoid)',
    description: '5/3 external pilot operated double solenoid operated spring centered valve. Conforms to DIN 43650 standards.',
    price: 149.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ Compact Valves - DS2 ============
  {
    name: 'Compact Valve DS2 G1/8',
    description: 'Compact valve series DS2. Size: G1/8. Air preparation valve. 3/2 and 5/2 hand lever and push pull versions. 5/3 hand lever spring centered versions. Suitable for panel mounting.',
    price: 69.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Compact Valve DS2 G1/4',
    description: 'Compact valve series DS2. Size: G1/4. Mounting provision for individual unit.',
    price: 79.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Compact Valve DS2 G1/2',
    description: 'Compact valve series DS2. Size: G1/2. Wide range of configurations available.',
    price: 89.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ Air Preparation Units (FRL) ============
  {
    name: 'Air Filter FRL G1/4',
    description: 'Air Filter. Size: G1/4. Filter-Regulator-Lubricator combination units. FRL modular units for easy maintenance. Automatic drain (internal & external).',
    price: 59.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Air Filter FRL G3/8',
    description: 'Air Filter. Size: G3/8. Filter-Regulator-Lubricator combination units. FRL modular units for easy maintenance.',
    price: 69.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Air Filter FRL G1/2',
    description: 'Air Filter. Size: G1/2. Filter-Regulator-Lubricator combination units. Wall and Panel mounting brackets included.',
    price: 79.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Air Filter FRL G3/4',
    description: 'Air Filter. Size: G3/4. High flow capacity. Automatic drain.',
    price: 89.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Air Filter FRL G1',
    description: 'Air Filter. Size: G1. Large capacity filter regulator lubricator unit.',
    price: 99.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Precision Regulator G1/8',
    description: 'Precision Regulator. Size: G1/8. For precise air pressure control.',
    price: 49.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Precision Regulator G1/4',
    description: 'Precision Regulator. Size: G1/4. High precision pressure regulation.',
    price: 54.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Precision Regulator G1/2',
    description: 'Precision Regulator. Size: G1/2. For industrial applications.',
    price: 64.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'FRL Modular Unit Complete',
    description: 'Complete FRL modular unit. Filter-Regulator-Lubricator combination. Connecting nipples and pressure gauges included. Easy maintenance design.',
    price: 149.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ Manually Operated Valves ============
  {
    name: 'Manual Valve DS2 G1/8 (3/2)',
    description: 'Manually operated valve. Size: G1/8. 3/2 NO, NC versions. Poppet seating arrangement. No exhaust overlap.',
    price: 45.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual Valve DS2 G1/4 (3/2)',
    description: 'Manually operated valve. Size: G1/4. Basic, Roller lever, Idle return roller lever versions.',
    price: 49.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual Valve DS2 G1/2 (3/2)',
    description: 'Manually operated valve. Size: G1/2. Foot operated valve with Lock available.',
    price: 59.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual Valve DS2 G1/8 (5/2)',
    description: 'Manually operated valve. Size: G1/8. 5/2 versions. Finger lever and Hand lever versions available.',
    price: 55.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual Valve DS2 G1/4 (5/2)',
    description: 'Manually operated valve. Size: G1/4. 5/2 versions. Wide variety of operators.',
    price: 59.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual Valve DS2 G1/2 (5/2)',
    description: 'Manually operated valve. Size: G1/2. High flow capacity.',
    price: 69.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual & Mechanical Valve DP M5',
    description: 'Manual & Mechanical Valve. Series DP. Size: M5. 3/2 NO, NC & 5/2 versions. Poppet seating arrangement. No exhaust overlap.',
    price: 39.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Manual & Mechanical Valve DP G1/4',
    description: 'Manual & Mechanical Valve. Series DP. Size: G1/4. Basic, Roller lever, Idle return roller lever, Foot operated valve with Lock, Finger lever and Hand lever versions available.',
    price: 54.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ One Touch Fittings ============
  {
    name: 'One Touch Fitting Straight M5',
    description: 'One Touch Fitting. Straight type. Size: M5. Suitable for Nylon, PU tubings. Available in sizes 4,6,8,10,12,14,16mm OD. Fast and instant connection. Bubble tight sealing.',
    price: 2.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting Straight 1/8',
    description: 'One Touch Fitting. Straight type. Size: 1/8. More than 300 models available.',
    price: 3.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting Straight 1/4',
    description: 'One Touch Fitting. Straight type. Size: 1/4. Instant connection/removal.',
    price: 3.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting Straight 3/8',
    description: 'One Touch Fitting. Straight type. Size: 3/8.',
    price: 4.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting Straight 1/2',
    description: 'One Touch Fitting. Straight type. Size: 1/2.',
    price: 4.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting L Type M5',
    description: 'One Touch Fitting. L type. Size: M5. Bubble tight sealing.',
    price: 3.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting L Type 1/4',
    description: 'One Touch Fitting. L type. Size: 1/4. L, Y, T and many configurations.',
    price: 4.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting L Type 3/8',
    description: 'One Touch Fitting. L type. Size: 3/8.',
    price: 4.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting Y Type M5',
    description: 'One Touch Fitting. Y type. Size: M5. Multiple configurations.',
    price: 3.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting Y Type 1/4',
    description: 'One Touch Fitting. Y type. Size: 1/4.',
    price: 4.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting T Type M5',
    description: 'One Touch Fitting. T type. Size: M5.',
    price: 3.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'One Touch Fitting T Type 1/4',
    description: 'One Touch Fitting. T type. Size: 1/4.',
    price: 4.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ Inline Airline Valves ============
  {
    name: 'Inline Flow Control Valve GR M5',
    description: 'Flow control valve. Series GR. Size: M5. Inline installation. Control air flow in pneumatic circuits.',
    price: 12.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Flow Control Valve GR 1/4',
    description: 'Flow control valve. Series GR. Size: 1/4. Precision flow regulation.',
    price: 14.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Flow Control Valve GR 3/8',
    description: 'Flow control valve. Series GR. Size: 3/8.',
    price: 16.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Slide Valve GS M5',
    description: 'Slide valve. Series GS. Size: M5. Manual control valve.',
    price: 15.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Slide Valve GS 1/4',
    description: 'Slide valve. Series GS. Size: 1/4. Inline airline valve.',
    price: 17.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Non Return Valve GV M5',
    description: 'Non return valve. Series GV. Size: M5. Prevents backflow.',
    price: 8.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Non Return Valve GV 1/4',
    description: 'Non return valve. Series GV. Size: 1/4. One-way air flow.',
    price: 10.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Inline Non Return Valve GV 3/8',
    description: 'Non return valve. Series GV. Size: 3/8.',
    price: 12.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },

  // ============ Polyurethane Tubing ============
  {
    name: 'Polyurethane Coiled Tube 4mm',
    description: 'Polyurethane Coiled Tube. Self retracting & space saving. Available in colors: Blue, Silver gray, Red, Black and Yellow. Size: Ø4mm OD.',
    price: 8.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Polyurethane Coiled Tube 6mm',
    description: 'Polyurethane Coiled Tube. Self retracting. Size: Ø6mm OD. Multiple colors available.',
    price: 9.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Polyurethane Coiled Tube 8mm',
    description: 'Polyurethane Coiled Tube. Self retracting. Size: Ø8mm OD. Space saving design.',
    price: 11.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Polyurethane Coiled Tube 10mm',
    description: 'Polyurethane Coiled Tube. Self retracting. Size: Ø10mm OD.',
    price: 13.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Polyurethane Coiled Tube 12mm',
    description: 'Polyurethane Coiled Tube. Self retracting. Size: Ø12mm OD.',
    price: 15.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 4mm (Blue)',
    description: 'Colored Polyurethane Tube. Provides differentiation of air line in pneumatic circuits. Size: Ø4mm OD. Color: Blue.',
    price: 3.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 6mm (Blue)',
    description: 'Colored Polyurethane Tube. Size: Ø6mm OD. Color: Blue. Multiple colors available.',
    price: 4.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 8mm (Silver)',
    description: 'Colored Polyurethane Tube. Size: Ø8mm OD. Color: Silver.',
    price: 4.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 10mm (Transparent)',
    description: 'Colored Polyurethane Tube. Size: Ø10mm OD. Color: Transparent.',
    price: 5.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 12mm (Red)',
    description: 'Colored Polyurethane Tube. Size: Ø12mm OD. Color: Red.',
    price: 5.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 14mm (Yellow)',
    description: 'Colored Polyurethane Tube. Size: Ø14mm OD. Color: Yellow.',
    price: 6.49,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  },
  {
    name: 'Colored Polyurethane Tube 16mm (Black)',
    description: 'Colored Polyurethane Tube. Size: Ø16mm OD. Color: Black.',
    price: 6.99,
    image_url: 'https://images.unsplash.com/photo-1581092162384-8987c1d64718?w=400',
    category: 'Pneumatics'
  }
];

async function seedProducts() {
  console.log('Starting database seeding...');
  
  try {
    // Test database connection
    const client = await pool.connect();
    console.log('✓ Connected to database');

    // Check if products table exists, create if not
    await client.query(`
      CREATE TABLE IF NOT EXISTS products (
        id SERIAL PRIMARY KEY,
        name VARCHAR(255) NOT NULL,
        description TEXT,
        price NUMERIC(10, 2) NOT NULL,
        image_url VARCHAR(500),
        category VARCHAR(100),
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      )
    `);
    console.log('✓ Products table ready');

    // Clear existing pneumatic products
    await client.query("DELETE FROM products WHERE category = 'Pneumatics'");
    console.log('✓ Cleared existing Pneumatics products');

    // Insert new products
    let insertedCount = 0;
    for (const product of products) {
      await client.query(
        `INSERT INTO products (name, description, price, image_url, category) 
         VALUES ($1, $2, $3, $4, $5)`,
        [product.name, product.description, product.price, product.image_url, product.category]
      );
      insertedCount++;
    }
    
    console.log(`✓ Successfully inserted ${insertedCount} Pneumatics products`);

    // Verify count
    const result = await client.query("SELECT COUNT(*) FROM products WHERE category = 'Pneumatics'");
    console.log(`✓ Total Pneumatics products in database: ${result.rows[0].count}`);

    client.release();
    console.log('\n✅ Database seeding completed successfully!');
    
  } catch (error) {
    console.error('❌ Error seeding database:', error.message);
    process.exit(1);
  } finally {
    await pool.end();
  }
}

// Run the seed function
seedProducts();

