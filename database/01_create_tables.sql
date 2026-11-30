DROP TABLE IF EXISTS customer_feedback, deliveries, payments, order_items, orders,
    employees, stock_movements, inventory, suppliers, recipes, ingredients,
    menu_items, categories, reservations, tables, customers, branches CASCADE;

CREATE TABLE branches (
    branch_id     SERIAL PRIMARY KEY,
    branch_name   VARCHAR(100) NOT NULL UNIQUE,
    city          VARCHAR(60)  NOT NULL,
    address       VARCHAR(200) NOT NULL,
    phone         VARCHAR(25)  NOT NULL UNIQUE,
    opened_at     DATE         NOT NULL
);

CREATE TABLE customers (
    customer_id   SERIAL PRIMARY KEY,
    full_name     VARCHAR(120) NOT NULL,
    phone         VARCHAR(25)  NOT NULL UNIQUE,
    email         VARCHAR(120) UNIQUE,
    vip_level     VARCHAR(20)  NOT NULL DEFAULT 'Standard',
    registered_at DATE         NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE tables (
    table_id      SERIAL PRIMARY KEY,
    branch_id     INT         NOT NULL REFERENCES branches(branch_id) ON DELETE CASCADE,
    table_number  VARCHAR(20) NOT NULL,
    seats         SMALLINT    NOT NULL,
    zone          VARCHAR(30) NOT NULL DEFAULT 'Main Hall',
    is_active     BOOLEAN     NOT NULL DEFAULT TRUE,
    UNIQUE (branch_id, table_number)
);

CREATE TABLE reservations (
    reservation_id   SERIAL PRIMARY KEY,
    customer_id      INT         NOT NULL REFERENCES customers(customer_id),
    branch_id        INT         NOT NULL REFERENCES branches(branch_id),
    table_id         INT         NOT NULL REFERENCES tables(table_id),
    reserved_for     TIMESTAMP   NOT NULL,
    guests_count     SMALLINT    NOT NULL,
    status           VARCHAR(20) NOT NULL DEFAULT 'Booked',
    created_at       TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id    SERIAL PRIMARY KEY,
    category_name  VARCHAR(80) NOT NULL UNIQUE,
    description    TEXT
);

CREATE TABLE menu_items (
    item_id        SERIAL PRIMARY KEY,
    category_id    INT           NOT NULL REFERENCES categories(category_id),
    item_name      VARCHAR(120)  NOT NULL UNIQUE,
    price          NUMERIC(10,2) NOT NULL,
    prep_time_min  SMALLINT      NOT NULL DEFAULT 15,
    is_available   BOOLEAN       NOT NULL DEFAULT TRUE
);

CREATE TABLE ingredients (
    ingredient_id   SERIAL PRIMARY KEY,
    ingredient_name VARCHAR(100)  NOT NULL UNIQUE,
    unit            VARCHAR(20)   NOT NULL,
    reorder_level   NUMERIC(12,3) NOT NULL DEFAULT 5.000
);

CREATE TABLE recipes (
    recipe_id       SERIAL PRIMARY KEY,
    item_id         INT           NOT NULL REFERENCES menu_items(item_id) ON DELETE CASCADE,
    ingredient_id   INT           NOT NULL REFERENCES ingredients(ingredient_id),
    quantity_needed NUMERIC(12,3) NOT NULL,
    UNIQUE (item_id, ingredient_id)
);

CREATE TABLE suppliers (
    supplier_id    SERIAL PRIMARY KEY,
    supplier_name  VARCHAR(120) NOT NULL UNIQUE,
    contact_phone  VARCHAR(25)  NOT NULL,
    city           VARCHAR(60)  NOT NULL
);

CREATE TABLE inventory (
    inventory_id     SERIAL PRIMARY KEY,
    branch_id        INT           NOT NULL REFERENCES branches(branch_id) ON DELETE CASCADE,
    ingredient_id    INT           NOT NULL REFERENCES ingredients(ingredient_id),
    quantity_on_hand NUMERIC(12,3) NOT NULL DEFAULT 0,
    updated_at       TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (branch_id, ingredient_id)
);

CREATE TABLE stock_movements (
    movement_id    SERIAL PRIMARY KEY,
    branch_id      INT           NOT NULL REFERENCES branches(branch_id),
    ingredient_id  INT           NOT NULL REFERENCES ingredients(ingredient_id),
    movement_type  VARCHAR(20)   NOT NULL,
    quantity       NUMERIC(12,3) NOT NULL,
    moved_at       TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    note           VARCHAR(255)
);

CREATE TABLE employees (
    employee_id    SERIAL PRIMARY KEY,
    branch_id      INT           NOT NULL REFERENCES branches(branch_id),
    full_name      VARCHAR(120)  NOT NULL,
    role           VARCHAR(30)   NOT NULL,
    salary         NUMERIC(12,2) NOT NULL,
    hired_at       DATE          NOT NULL,
    is_active      BOOLEAN       NOT NULL DEFAULT TRUE
);

CREATE TABLE orders (
    order_id       SERIAL PRIMARY KEY,
    branch_id      INT           NOT NULL REFERENCES branches(branch_id),
    table_id       INT           REFERENCES tables(table_id),
    customer_id    INT           REFERENCES customers(customer_id),
    employee_id    INT           REFERENCES employees(employee_id),
    ordered_at     TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    kitchen_status VARCHAR(25)   NOT NULL DEFAULT 'Sent to Kitchen',
    order_status   VARCHAR(20)   NOT NULL DEFAULT 'Open',
    total_amount   NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id  SERIAL PRIMARY KEY,
    order_id       INT           NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id        INT           NOT NULL REFERENCES menu_items(item_id),
    quantity       SMALLINT      NOT NULL,
    unit_price     NUMERIC(10,2) NOT NULL
);

CREATE TABLE payments (
    payment_id     SERIAL PRIMARY KEY,
    order_id       INT           NOT NULL REFERENCES orders(order_id),
    payment_method VARCHAR(25)   NOT NULL,
    amount         NUMERIC(12,2) NOT NULL,
    paid_at        TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status         VARCHAR(20)   NOT NULL DEFAULT 'Paid'
);

CREATE TABLE deliveries (
    delivery_id    SERIAL PRIMARY KEY,
    supplier_id    INT           NOT NULL REFERENCES suppliers(supplier_id),
    branch_id      INT           NOT NULL REFERENCES branches(branch_id),
    ingredient_id  INT           NOT NULL REFERENCES ingredients(ingredient_id),
    quantity       NUMERIC(12,3) NOT NULL,
    delivery_cost  NUMERIC(12,2) NOT NULL,
    delivered_at   TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_feedback (
    feedback_id    SERIAL PRIMARY KEY,
    order_id       INT         NOT NULL UNIQUE REFERENCES orders(order_id),
    customer_id    INT         NOT NULL REFERENCES customers(customer_id),
    rating         SMALLINT    NOT NULL,
    comment        TEXT,
    created_at     TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP
);