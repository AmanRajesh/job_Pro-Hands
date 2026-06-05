-- V4__add_skill_specializations_and_seed_data.sql

-- 1. Create skill_specializations table
CREATE TABLE skill_specializations (
                                       specialization_id BIGSERIAL PRIMARY KEY,
                                       skill_id BIGINT NOT NULL REFERENCES skills(skill_id) ON DELETE CASCADE,
                                       specialization_name VARCHAR(100) NOT NULL,
                                       created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Unique index to prevent duplicate specializations for the same skill (case-insensitive)
CREATE UNIQUE INDEX uq_skill_specialization_name_lower
    ON skill_specializations (skill_id, LOWER(specialization_name));

-- General index for faster lookups by skill_id
CREATE INDEX idx_skill_specializations_skill_id ON skill_specializations(skill_id);

-- 2. Create worker_skill_specializations mapping table
CREATE TABLE worker_skill_specializations (
                                              client_id UUID NOT NULL,
                                              specialization_id BIGINT NOT NULL REFERENCES skill_specializations(specialization_id) ON DELETE CASCADE,
                                              created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
                                              PRIMARY KEY (client_id, specialization_id)
);

-- 3. Fix: Tell the database to automatically generate the timestamp for new skills
ALTER TABLE skills ALTER COLUMN created_at SET DEFAULT NOW();


-- ==========================================
-- SEED DATA: LANGUAGES
-- ==========================================
INSERT INTO languages (language_name) VALUES
                                          ('Hindi'), ('English'), ('Kannada'), ('Tamil'), ('Telugu'),
                                          ('Malayalam'), ('Marathi'), ('Gujarati'), ('Bengali'), ('Punjabi'),
                                          ('Odia'), ('Assamese'), ('Urdu'), ('Sanskrit'), ('Konkani'),
                                          ('Manipuri'), ('Bodo'), ('Dogri'), ('Kashmiri'), ('Maithili'),
                                          ('Nepali'), ('Santali'), ('Sindhi')
    ON CONFLICT DO NOTHING;

-- ==========================================
-- SEED DATA: SKILLS & SPECIALIZATIONS
-- ==========================================

-- A temporary helper function to insert a skill and its specializations
DO $$
DECLARE
curr_skill_id BIGINT;
BEGIN
    -- 1. Electrician
INSERT INTO skills (skill_name) VALUES ('Electrician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'House Wiring'),
                                                                      (curr_skill_id, 'Industrial Wiring'),
                                                                      (curr_skill_id, 'Solar Installation'),
                                                                      (curr_skill_id, 'Panel Installation'),
                                                                      (curr_skill_id, 'Motor Repair'),
                                                                      (curr_skill_id, 'Generator Maintenance'),
                                                                      (curr_skill_id, 'Appliance Repair'),
                                                                      (curr_skill_id, 'Inverter Installation')
    ON CONFLICT DO NOTHING;

-- 2. Plumber
INSERT INTO skills (skill_name) VALUES ('Plumber')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Pipe Fitting'),
                                                                      (curr_skill_id, 'Drainage Repair'),
                                                                      (curr_skill_id, 'Bathroom Fitting'),
                                                                      (curr_skill_id, 'Water Tank Installation'),
                                                                      (curr_skill_id, 'Pump Installation'),
                                                                      (curr_skill_id, 'Geyser/Heater Installation'),
                                                                      (curr_skill_id, 'Sewage Cleaning')
    ON CONFLICT DO NOTHING;

-- 3. Carpenter
INSERT INTO skills (skill_name) VALUES ('Carpenter')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Furniture Making'),
                                                                      (curr_skill_id, 'Wood Framing'),
                                                                      (curr_skill_id, 'Cabinet Making'),
                                                                      (curr_skill_id, 'Door & Window Fitting'),
                                                                      (curr_skill_id, 'Roofing'),
                                                                      (curr_skill_id, 'Modular Kitchen Setup'),
                                                                      (curr_skill_id, 'Sofa Repair')
    ON CONFLICT DO NOTHING;

-- 4. Painter
INSERT INTO skills (skill_name) VALUES ('Painter')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Interior Painting'),
                                                                      (curr_skill_id, 'Exterior Painting'),
                                                                      (curr_skill_id, 'Industrial Painting'),
                                                                      (curr_skill_id, 'Wood Polishing'),
                                                                      (curr_skill_id, 'Texture Painting'),
                                                                      (curr_skill_id, 'Waterproofing'),
                                                                      (curr_skill_id, 'Sign Board Painting')
    ON CONFLICT DO NOTHING;

-- 5. Welder
INSERT INTO skills (skill_name) VALUES ('Welder')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Arc Welding'),
                                                                      (curr_skill_id, 'MIG Welding'),
                                                                      (curr_skill_id, 'TIG Welding'),
                                                                      (curr_skill_id, 'Gas Welding'),
                                                                      (curr_skill_id, 'Steel Fabrication'),
                                                                      (curr_skill_id, 'Grill & Gate Making'),
                                                                      (curr_skill_id, 'Aluminium Welding')
    ON CONFLICT DO NOTHING;

-- 6. Mason
INSERT INTO skills (skill_name) VALUES ('Mason')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Brick Laying'),
                                                                      (curr_skill_id, 'Tile Fitting'),
                                                                      (curr_skill_id, 'Plastering'),
                                                                      (curr_skill_id, 'Marble Fitting'),
                                                                      (curr_skill_id, 'Stone Masonry'),
                                                                      (curr_skill_id, 'Granite Polishing'),
                                                                      (curr_skill_id, 'Block Masonry')
    ON CONFLICT DO NOTHING;

-- 7. Driver
INSERT INTO skills (skill_name) VALUES ('Driver')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'LMV Driver'),
                                                                      (curr_skill_id, 'HMV Driver'),
                                                                      (curr_skill_id, 'Taxi Driver'),
                                                                      (curr_skill_id, 'Delivery Driver'),
                                                                      (curr_skill_id, 'School Bus Driver'),
                                                                      (curr_skill_id, 'Truck Driver'),
                                                                      (curr_skill_id, 'Personal Chauffeur'),
                                                                      (curr_skill_id, 'Ambulance Driver'),
                                                                      (curr_skill_id, 'Auto Rickshaw Driver')
    ON CONFLICT DO NOTHING;

-- 8. Delivery Executive
INSERT INTO skills (skill_name) VALUES ('Delivery Executive')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Food Delivery'),
                                                                      (curr_skill_id, 'Grocery Delivery'),
                                                                      (curr_skill_id, 'Courier Service'),
                                                                      (curr_skill_id, 'Heavy Goods Delivery'),
                                                                      (curr_skill_id, 'Medicine Delivery'),
                                                                      (curr_skill_id, 'E-Commerce Delivery')
    ON CONFLICT DO NOTHING;

-- 9. Security Guard
INSERT INTO skills (skill_name) VALUES ('Security Guard')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Residential Security'),
                                                                      (curr_skill_id, 'Corporate Security'),
                                                                      (curr_skill_id, 'Armed Guard'),
                                                                      (curr_skill_id, 'Event Security'),
                                                                      (curr_skill_id, 'Bouncer'),
                                                                      (curr_skill_id, 'ATM Security Guard'),
                                                                      (curr_skill_id, 'Bodyguard')
    ON CONFLICT DO NOTHING;

-- 10. Housekeeping Staff
INSERT INTO skills (skill_name) VALUES ('Housekeeping Staff')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Deep Cleaning'),
                                                                      (curr_skill_id, 'Office Cleaning'),
                                                                      (curr_skill_id, 'Hospital Housekeeping'),
                                                                      (curr_skill_id, 'Hotel Housekeeping'),
                                                                      (curr_skill_id, 'Pest Control'),
                                                                      (curr_skill_id, 'Carpet Shampooing'),
                                                                      (curr_skill_id, 'Sofa Cleaning')
    ON CONFLICT DO NOTHING;

-- 11. Cook
INSERT INTO skills (skill_name) VALUES ('Cook')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Home Cook'),
                                                                      (curr_skill_id, 'Canteen Cook'),
                                                                      (curr_skill_id, 'PG/Hostel Cook'),
                                                                      (curr_skill_id, 'North Indian Cuisine'),
                                                                      (curr_skill_id, 'South Indian Cuisine'),
                                                                      (curr_skill_id, 'Fast Food Cook'),
                                                                      (curr_skill_id, 'Dietary/Healthy Cook')
    ON CONFLICT DO NOTHING;

-- 12. Chef
INSERT INTO skills (skill_name) VALUES ('Chef')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Head Chef'),
                                                                      (curr_skill_id, 'Sous Chef'),
                                                                      (curr_skill_id, 'Pastry Chef'),
                                                                      (curr_skill_id, 'Continental Cuisine'),
                                                                      (curr_skill_id, 'Chinese Cuisine'),
                                                                      (curr_skill_id, 'Tandoor Chef'),
                                                                      (curr_skill_id, 'Biryani Maker')
    ON CONFLICT DO NOTHING;

-- 13. Mechanic
INSERT INTO skills (skill_name) VALUES ('Mechanic')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Two Wheeler Mechanic'),
                                                                      (curr_skill_id, 'Four Wheeler Mechanic'),
                                                                      (curr_skill_id, 'Diesel Mechanic'),
                                                                      (curr_skill_id, 'Heavy Machinery Mechanic'),
                                                                      (curr_skill_id, 'Auto Electricals'),
                                                                      (curr_skill_id, 'Tire/Puncture Repair'),
                                                                      (curr_skill_id, 'Bicycle Mechanic')
    ON CONFLICT DO NOTHING;

-- 14. AC Technician
INSERT INTO skills (skill_name) VALUES ('AC Technician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Split AC Installation & Repair'),
                                                                      (curr_skill_id, 'Window AC Repair'),
                                                                      (curr_skill_id, 'Central AC Maintenance'),
                                                                      (curr_skill_id, 'HVAC Systems'),
                                                                      (curr_skill_id, 'Car AC Mechanic')
    ON CONFLICT DO NOTHING;

-- 15. Refrigerator Technician
INSERT INTO skills (skill_name) VALUES ('Refrigerator Technician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Domestic Fridge Repair'),
                                                                      (curr_skill_id, 'Commercial Deep Freezer'),
                                                                      (curr_skill_id, 'Cold Storage Maintenance'),
                                                                      (curr_skill_id, 'Gas Filling'),
                                                                      (curr_skill_id, 'Water Cooler Repair')
    ON CONFLICT DO NOTHING;

-- 16. Mobile Repair Technician
INSERT INTO skills (skill_name) VALUES ('Mobile Repair Technician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Hardware Repair'),
                                                                      (curr_skill_id, 'Software Flashing'),
                                                                      (curr_skill_id, 'Screen Replacement'),
                                                                      (curr_skill_id, 'Motherboard Level Repair'),
                                                                      (curr_skill_id, 'Tablet Repair')
    ON CONFLICT DO NOTHING;

-- 17. Computer Technician
INSERT INTO skills (skill_name) VALUES ('Computer Technician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Desktop Repair'),
                                                                      (curr_skill_id, 'Laptop Repair'),
                                                                      (curr_skill_id, 'Networking Setup'),
                                                                      (curr_skill_id, 'OS Installation'),
                                                                      (curr_skill_id, 'Printer Repair'),
                                                                      (curr_skill_id, 'Data Recovery')
    ON CONFLICT DO NOTHING;

-- 18. CCTV Technician
INSERT INTO skills (skill_name) VALUES ('CCTV Technician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Analog Camera Setup'),
                                                                      (curr_skill_id, 'IP Camera Installation'),
                                                                      (curr_skill_id, 'DVR/NVR Configuration'),
                                                                      (curr_skill_id, 'Access Control Systems'),
                                                                      (curr_skill_id, 'Biometric Device Setup')
    ON CONFLICT DO NOTHING;

-- 19. Machine Operator
INSERT INTO skills (skill_name) VALUES ('Machine Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Lathe Machine Operator'),
                                                                      (curr_skill_id, 'Milling Machine Operator'),
                                                                      (curr_skill_id, 'Press Machine Operator'),
                                                                      (curr_skill_id, 'Packaging Machine Operator'),
                                                                      (curr_skill_id, 'Molding Machine Operator'),
                                                                      (curr_skill_id, 'Boiler Operator')
    ON CONFLICT DO NOTHING;

-- 20. CNC Operator
INSERT INTO skills (skill_name) VALUES ('CNC Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'CNC Turning'),
                                                                      (curr_skill_id, 'CNC Milling'),
                                                                      (curr_skill_id, 'VMC Operator'),
                                                                      (curr_skill_id, 'CNC Programming'),
                                                                      (curr_skill_id, 'Laser Cutting Operator')
    ON CONFLICT DO NOTHING;

-- 21. Factory Worker
INSERT INTO skills (skill_name) VALUES ('Factory Worker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Assembly Line Worker'),
                                                                      (curr_skill_id, 'Quality Checking'),
                                                                      (curr_skill_id, 'Material Handling'),
                                                                      (curr_skill_id, 'Packaging'),
                                                                      (curr_skill_id, 'Sorting Worker')
    ON CONFLICT DO NOTHING;

-- 22. Warehouse Worker
INSERT INTO skills (skill_name) VALUES ('Warehouse Worker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Order Picking'),
                                                                      (curr_skill_id, 'Sorting'),
                                                                      (curr_skill_id, 'Inventory Counting'),
                                                                      (curr_skill_id, 'Dispatching'),
                                                                      (curr_skill_id, 'Binning Worker')
    ON CONFLICT DO NOTHING;

-- 23. Inventory Assistant
INSERT INTO skills (skill_name) VALUES ('Inventory Assistant')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Stock Auditing'),
                                                                      (curr_skill_id, 'Data Entry (Inventory)'),
                                                                      (curr_skill_id, 'Barcode Scanning'),
                                                                      (curr_skill_id, 'Stock Keeping')
    ON CONFLICT DO NOTHING;

-- 24. Forklift Operator
INSERT INTO skills (skill_name) VALUES ('Forklift Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Electric Forklift'),
                                                                      (curr_skill_id, 'Diesel Forklift'),
                                                                      (curr_skill_id, 'Reach Truck Operator'),
                                                                      (curr_skill_id, 'Crane Operator')
    ON CONFLICT DO NOTHING;

-- 25. Construction Labour
INSERT INTO skills (skill_name) VALUES ('Construction Labour')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Concrete Mixing'),
                                                                      (curr_skill_id, 'Scaffolding Helper'),
                                                                      (curr_skill_id, 'Bar Bending Helper'),
                                                                      (curr_skill_id, 'Excavation Work'),
                                                                      (curr_skill_id, 'Demolition Labour')
    ON CONFLICT DO NOTHING;

-- 26. General Labour
INSERT INTO skills (skill_name) VALUES ('General Labour')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Loading/Unloading'),
                                                                      (curr_skill_id, 'Site Cleaning'),
                                                                      (curr_skill_id, 'Shifting & Moving'),
                                                                      (curr_skill_id, 'Event Setup'),
                                                                      (curr_skill_id, 'Digging Helper')
    ON CONFLICT DO NOTHING;

-- 27. Helper
INSERT INTO skills (skill_name) VALUES ('Helper')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Electrician Helper'),
                                                                      (curr_skill_id, 'Plumber Helper'),
                                                                      (curr_skill_id, 'Carpenter Helper'),
                                                                      (curr_skill_id, 'Mason Helper'),
                                                                      (curr_skill_id, 'Mechanic Helper'),
                                                                      (curr_skill_id, 'Welder Helper')
    ON CONFLICT DO NOTHING;

-- 28. Gardener
INSERT INTO skills (skill_name) VALUES ('Gardener')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Lawn Maintenance'),
                                                                      (curr_skill_id, 'Plant Pruning'),
                                                                      (curr_skill_id, 'Landscaping'),
                                                                      (curr_skill_id, 'Nursery Worker'),
                                                                      (curr_skill_id, 'Pesticide Sprayer')
    ON CONFLICT DO NOTHING;

-- 29. Agricultural Worker
INSERT INTO skills (skill_name) VALUES ('Agricultural Worker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Sowing & Planting'),
                                                                      (curr_skill_id, 'Harvesting'),
                                                                      (curr_skill_id, 'Pesticide Spraying'),
                                                                      (curr_skill_id, 'Irrigation Helper'),
                                                                      (curr_skill_id, 'Weeding Worker')
    ON CONFLICT DO NOTHING;

-- 30. Tractor Operator
INSERT INTO skills (skill_name) VALUES ('Tractor Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Ploughing'),
                                                                      (curr_skill_id, 'Trolley Driving'),
                                                                      (curr_skill_id, 'Harvester Operation'),
                                                                      (curr_skill_id, 'JCB Operator')
    ON CONFLICT DO NOTHING;

-- 31. Dairy Farm Worker
INSERT INTO skills (skill_name) VALUES ('Dairy Farm Worker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Milking'),
                                                                      (curr_skill_id, 'Cattle Feeding'),
                                                                      (curr_skill_id, 'Farm Cleaning'),
                                                                      (curr_skill_id, 'Milk Delivery')
    ON CONFLICT DO NOTHING;

-- 32. Poultry Farm Worker
INSERT INTO skills (skill_name) VALUES ('Poultry Farm Worker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Feeding & Watering'),
                                                                      (curr_skill_id, 'Egg Collection'),
                                                                      (curr_skill_id, 'Shed Cleaning'),
                                                                      (curr_skill_id, 'Bird Vaccination')
    ON CONFLICT DO NOTHING;

-- 33. Packer
INSERT INTO skills (skill_name) VALUES ('Packer')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Carton Packing'),
                                                                      (curr_skill_id, 'Shrink Wrapping'),
                                                                      (curr_skill_id, 'E-commerce Packing'),
                                                                      (curr_skill_id, 'Garment Packing')
    ON CONFLICT DO NOTHING;

-- 34. Loader
INSERT INTO skills (skill_name) VALUES ('Loader')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Truck Loading'),
                                                                      (curr_skill_id, 'Container Loading'),
                                                                      (curr_skill_id, 'Train Wagon Loading')
    ON CONFLICT DO NOTHING;

-- 35. Unloader
INSERT INTO skills (skill_name) VALUES ('Unloader')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Truck Unloading'),
                                                                      (curr_skill_id, 'Container Unloading'),
                                                                      (curr_skill_id, 'Train Wagon Unloading')
    ON CONFLICT DO NOTHING;

-- 36. Cleaner
INSERT INTO skills (skill_name) VALUES ('Cleaner')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Vehicle Cleaning'),
                                                                      (curr_skill_id, 'Glass Cleaning'),
                                                                      (curr_skill_id, 'Restroom Cleaning'),
                                                                      (curr_skill_id, 'Street Sweeping'),
                                                                      (curr_skill_id, 'Drain Cleaning')
    ON CONFLICT DO NOTHING;

-- 37. Office Boy
INSERT INTO skills (skill_name) VALUES ('Office Boy')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Pantry Work'),
                                                                      (curr_skill_id, 'File Handling'),
                                                                      (curr_skill_id, 'Bank Work'),
                                                                      (curr_skill_id, 'Courier Handling'),
                                                                      (curr_skill_id, 'Meeting Room Setup')
    ON CONFLICT DO NOTHING;

-- 38. Store Keeper
INSERT INTO skills (skill_name) VALUES ('Store Keeper')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Material Issue/Receipt'),
                                                                      (curr_skill_id, 'Stock Maintenance'),
                                                                      (curr_skill_id, 'Tools Room Management'),
                                                                      (curr_skill_id, 'Scrap Yard Management')
    ON CONFLICT DO NOTHING;

-- 39. Lift Operator
INSERT INTO skills (skill_name) VALUES ('Lift Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Passenger Lift Operation'),
                                                                      (curr_skill_id, 'Goods/Service Lift Operation'),
                                                                      (curr_skill_id, 'Manual Lift Operation')
    ON CONFLICT DO NOTHING;

-- 40. Generator Operator
INSERT INTO skills (skill_name) VALUES ('Generator Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'DG Set Operation'),
                                                                      (curr_skill_id, 'Basic Generator Maintenance'),
                                                                      (curr_skill_id, 'Panel Board Operation')
    ON CONFLICT DO NOTHING;

-- 41. Pump Operator
INSERT INTO skills (skill_name) VALUES ('Pump Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Water Pump Operation'),
                                                                      (curr_skill_id, 'Fire Pump Operation'),
                                                                      (curr_skill_id, 'STP/WTP Plant Operator')
    ON CONFLICT DO NOTHING;

-- 42. Tailor
INSERT INTO skills (skill_name) VALUES ('Tailor')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Men Clothing'),
                                                                      (curr_skill_id, 'Women Clothing'),
                                                                      (curr_skill_id, 'Alteration Work'),
                                                                      (curr_skill_id, 'Industrial Stitching'),
                                                                      (curr_skill_id, 'Boutique Tailor'),
                                                                      (curr_skill_id, 'Embroidery Work')
    ON CONFLICT DO NOTHING;

-- 43. Beautician
INSERT INTO skills (skill_name) VALUES ('Beautician')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Hair Styling'),
                                                                      (curr_skill_id, 'Makeup'),
                                                                      (curr_skill_id, 'Skin Care'),
                                                                      (curr_skill_id, 'Bridal Makeup'),
                                                                      (curr_skill_id, 'Mehendi Artist'),
                                                                      (curr_skill_id, 'Nail Art')
    ON CONFLICT DO NOTHING;

-- 44. Barber
INSERT INTO skills (skill_name) VALUES ('Barber')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Men Hair Cutting'),
                                                                      (curr_skill_id, 'Beard Styling'),
                                                                      (curr_skill_id, 'Head Massage'),
                                                                      (curr_skill_id, 'Hair Coloring')
    ON CONFLICT DO NOTHING;

-- 45. Laundry Worker
INSERT INTO skills (skill_name) VALUES ('Laundry Worker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Washing'),
                                                                      (curr_skill_id, 'Ironing / Pressing'),
                                                                      (curr_skill_id, 'Dry Cleaning'),
                                                                      (curr_skill_id, 'Stain Removal')
    ON CONFLICT DO NOTHING;

-- 46. Hotel Staff
INSERT INTO skills (skill_name) VALUES ('Hotel Staff')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Bellboy'),
                                                                      (curr_skill_id, 'Room Service'),
                                                                      (curr_skill_id, 'Front Desk Assistant'),
                                                                      (curr_skill_id, 'Valet Parking')
    ON CONFLICT DO NOTHING;

-- 47. Restaurant Staff
INSERT INTO skills (skill_name) VALUES ('Restaurant Staff')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Captain'),
                                                                      (curr_skill_id, 'Host/Hostess'),
                                                                      (curr_skill_id, 'Busboy'),
                                                                      (curr_skill_id, 'Bartender/Barista')
    ON CONFLICT DO NOTHING;

-- 48. Waiter
INSERT INTO skills (skill_name) VALUES ('Waiter')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Fine Dining Waiter'),
                                                                      (curr_skill_id, 'Banquet Waiter'),
                                                                      (curr_skill_id, 'Cafe Waiter'),
                                                                      (curr_skill_id, 'Catering Waiter')
    ON CONFLICT DO NOTHING;

-- 49. Kitchen Helper
INSERT INTO skills (skill_name) VALUES ('Kitchen Helper')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Vegetable Chopping'),
                                                                      (curr_skill_id, 'Dishwashing'),
                                                                      (curr_skill_id, 'Kitchen Cleaning'),
                                                                      (curr_skill_id, 'Dough Making')
    ON CONFLICT DO NOTHING;

-- 50. Cashier
INSERT INTO skills (skill_name) VALUES ('Cashier')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Retail Cashier'),
                                                                      (curr_skill_id, 'Restaurant Cashier'),
                                                                      (curr_skill_id, 'Supermarket Cashier'),
                                                                      (curr_skill_id, 'Toll Plaza Cashier')
    ON CONFLICT DO NOTHING;

-- 51. Field Executive
INSERT INTO skills (skill_name) VALUES ('Field Executive')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Sales Executive'),
                                                                      (curr_skill_id, 'Collection Agent'),
                                                                      (curr_skill_id, 'Verification Executive'),
                                                                      (curr_skill_id, 'Surveyor')
    ON CONFLICT DO NOTHING;

-- 52. Site Supervisor
INSERT INTO skills (skill_name) VALUES ('Site Supervisor')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Construction Supervisor'),
                                                                      (curr_skill_id, 'Housekeeping Supervisor'),
                                                                      (curr_skill_id, 'Security Supervisor'),
                                                                      (curr_skill_id, 'Warehouse Supervisor'),
                                                                      (curr_skill_id, 'Facility Supervisor')
    ON CONFLICT DO NOTHING;

-- 53. Rigger
INSERT INTO skills (skill_name) VALUES ('Rigger')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Construction Rigger'),
                                                                      (curr_skill_id, 'Tower Rigger'),
                                                                      (curr_skill_id, 'Heavy Lifting Rigger')
    ON CONFLICT DO NOTHING;

-- 54. Fitter
INSERT INTO skills (skill_name) VALUES ('Fitter')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Pipe Fitter'),
                                                                      (curr_skill_id, 'Mechanical Fitter'),
                                                                      (curr_skill_id, 'Structural Fitter')
    ON CONFLICT DO NOTHING;

-- 55. Scaffolder
INSERT INTO skills (skill_name) VALUES ('Scaffolder')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Tube and Fitting Scaffold'),
                                                                      (curr_skill_id, 'System Scaffold'),
                                                                      (curr_skill_id, 'Suspended Scaffolding')
    ON CONFLICT DO NOTHING;

-- 56. Moulder
INSERT INTO skills (skill_name) VALUES ('Moulder')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Plastic Injection Moulder'),
                                                                      (curr_skill_id, 'Metal Casting Moulder'),
                                                                      (curr_skill_id, 'Rubber Moulder')
    ON CONFLICT DO NOTHING;

-- 57. Polisher
INSERT INTO skills (skill_name) VALUES ('Polisher')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Metal Polisher'),
                                                                      (curr_skill_id, 'Jewelry Polisher'),
                                                                      (curr_skill_id, 'Floor Polisher')
    ON CONFLICT DO NOTHING;

-- 58. Turner
INSERT INTO skills (skill_name) VALUES ('Turner')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Lathe Turner'),
                                                                      (curr_skill_id, 'Wood Turner'),
                                                                      (curr_skill_id, 'CNC Turner')
    ON CONFLICT DO NOTHING;

-- 59. Data Entry Operator
INSERT INTO skills (skill_name) VALUES ('Data Entry Operator')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Numeric Data Entry'),
                                                                      (curr_skill_id, 'Typist'),
                                                                      (curr_skill_id, 'Form Filling')
    ON CONFLICT DO NOTHING;

-- 60. Caretaker/Nanny
INSERT INTO skills (skill_name) VALUES ('Caretaker')
    ON CONFLICT (LOWER(skill_name)) DO UPDATE SET skill_name = EXCLUDED.skill_name RETURNING skill_id INTO curr_skill_id;

INSERT INTO skill_specializations (skill_id, specialization_name) VALUES
                                                                      (curr_skill_id, 'Babysitter / Nanny'),
                                                                      (curr_skill_id, 'Elderly Care'),
                                                                      (curr_skill_id, 'Patient Attendant')
    ON CONFLICT DO NOTHING;

END $$;