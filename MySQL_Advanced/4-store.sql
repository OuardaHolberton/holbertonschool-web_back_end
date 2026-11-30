-- Creates a trigger that decreases stock after a new order

-- Subtract the ordered number from the item's quantity
CREATE TRIGGER decrease_quantity
AFTER INSERT ON orders
FOR EACH ROW
UPDATE items
SET quantity = quantity - NEW.number
WHERE name = NEW.item_name;
