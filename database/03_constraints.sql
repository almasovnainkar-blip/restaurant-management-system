
-- TABLES CONSTRAINTS

ALTER TABLE tables
ADD CONSTRAINT chk_tables_seats
CHECK (seats BETWEEN 1 AND 20);


-- RESERVATIONS CONSTRAINTS

ALTER TABLE reservations
ADD CONSTRAINT chk_reservations_guests
CHECK (guests_count > 0);

ALTER TABLE reservations
ADD CONSTRAINT chk_reservations_status
CHECK (status IN ('Booked', 'Seated', 'Completed', 'Cancelled', 'No-Show'));


-- MENU ITEMS CONSTRAINTS

ALTER TABLE menu_items
ADD CONSTRAINT chk_menu_price
CHECK (price > 0);

ALTER TABLE menu_items
ADD CONSTRAINT chk_menu_prep_time
CHECK (prep_time_min > 0);


-- RECIPES CONSTRAINTS

ALTER TABLE recipes
ADD CONSTRAINT chk_recipes_qty
CHECK (quantity_needed > 0);


-- INVENTORY CONSTRAINTS

ALTER TABLE inventory
ADD CONSTRAINT chk_inventory_qty
CHECK (quantity_on_hand >= 0);


-- STOCK MOVEMENTS CONSTRAINTS

ALTER TABLE stock_movements
ADD CONSTRAINT chk_movements_type
CHECK (movement_type IN ('IN', 'OUT', 'WASTE', 'ADJUSTMENT'));

ALTER TABLE stock_movements
ADD CONSTRAINT chk_movements_qty
CHECK (quantity > 0);


-- EMPLOYEES CONSTRAINTS

ALTER TABLE employees
ADD CONSTRAINT chk_employees_role
CHECK (role IN ('Manager', 'Chef', 'Sous Chef', 'Waiter', 'Host', 'Bartender'));

ALTER TABLE employees
ADD CONSTRAINT chk_employees_salary
CHECK (salary > 0);


-- ORDERS CONSTRAINTS

ALTER TABLE orders
ADD CONSTRAINT chk_orders_kitchen_status
CHECK (kitchen_status IN ('Sent to Kitchen', 'Preparing', 'Ready', 'Served'));

ALTER TABLE orders
ADD CONSTRAINT chk_orders_status
CHECK (order_status IN ('Open', 'Closed', 'Cancelled'));

ALTER TABLE orders
ADD CONSTRAINT chk_orders_total
CHECK (total_amount >= 0);


-- ORDER ITEMS CONSTRAINTS

ALTER TABLE order_items
ADD CONSTRAINT chk_order_items_qty
CHECK (quantity > 0);

ALTER TABLE order_items
ADD CONSTRAINT chk_order_items_price
CHECK (unit_price >= 0);


-- PAYMENTS CONSTRAINTS

ALTER TABLE payments
ADD CONSTRAINT chk_payments_method
CHECK (payment_method IN ('Cash', 'Card', 'Apple Pay', 'Google Pay', 'QR'));

ALTER TABLE payments
ADD CONSTRAINT chk_payments_status
CHECK (status IN ('Pending', 'Paid', 'Refunded'));

ALTER TABLE payments
ADD CONSTRAINT chk_payments_amount
CHECK (amount > 0);


-- DELIVERIES CONSTRAINTS

ALTER TABLE deliveries
ADD CONSTRAINT chk_deliveries_qty
CHECK (quantity > 0);

ALTER TABLE deliveries
ADD CONSTRAINT chk_deliveries_cost
CHECK (delivery_cost >= 0);


-- CUSTOMER FEEDBACK CONSTRAINTS

ALTER TABLE customer_feedback
ADD CONSTRAINT chk_feedback_rating
CHECK (rating BETWEEN 1 AND 5);


-- INDEXES

CREATE INDEX idx_orders_branch_ordered_at
ON orders(branch_id, ordered_at);

CREATE INDEX idx_order_items_item_id
ON order_items(item_id);

CREATE INDEX idx_inventory_branch_ingredient
ON inventory(branch_id, ingredient_id);

CREATE INDEX idx_reservations_branch_time
ON reservations(branch_id, reserved_for);
