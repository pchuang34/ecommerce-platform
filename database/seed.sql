INSERT INTO products (sku, name, description, price, stock_quantity)
VALUES
    ('TSHIRT-BASIC-BLK', 'Basic Black T-Shirt', 'Soft cotton t-shirt in black.', 19.99, 100),
    ('MUG-CERAMIC-WHT', 'White Ceramic Mug', 'Simple 12 oz ceramic mug.', 9.99, 60),
    ('BACKPACK-CANVAS-GRN', 'Green Canvas Backpack', 'Durable everyday backpack.', 49.99, 25)
ON CONFLICT (sku) DO NOTHING;
