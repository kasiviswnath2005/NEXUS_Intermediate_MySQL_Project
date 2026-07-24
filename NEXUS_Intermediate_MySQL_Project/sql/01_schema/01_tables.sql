USE nexus_intermediate;

CREATE TABLE customers (
  customer_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL,
  phone VARCHAR(20),
  gender ENUM('Male','Female','Other','Prefer not to say') DEFAULT 'Prefer not to say',
  date_of_birth DATE,
  registration_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  customer_status ENUM('Active','Inactive','Blocked') NOT NULL DEFAULT 'Active',
  loyalty_points INT UNSIGNED NOT NULL DEFAULT 0,
  preferences JSON,
  CONSTRAINT uq_customers_email UNIQUE (email),
  CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0)
) ENGINE=InnoDB;

CREATE TABLE customer_addresses (
  address_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  customer_id BIGINT UNSIGNED NOT NULL,
  address_type ENUM('Home','Work','Other') NOT NULL DEFAULT 'Home',
  address_line1 VARCHAR(160) NOT NULL,
  city VARCHAR(80) NOT NULL,
  state_name VARCHAR(80) NOT NULL,
  postal_code VARCHAR(12) NOT NULL,
  country VARCHAR(60) NOT NULL DEFAULT 'India',
  is_default BOOLEAN NOT NULL DEFAULT FALSE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_address_customer FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT uq_customer_address UNIQUE (customer_id, address_line1, postal_code)
) ENGINE=InnoDB;

CREATE TABLE customer_sessions (
  session_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  customer_id BIGINT UNSIGNED NULL,
  session_start DATETIME NOT NULL,
  session_end DATETIME NULL,
  device_type ENUM('Mobile','Desktop','Tablet') NOT NULL,
  traffic_source ENUM('Direct','Search','Social','Email','Advertisement') NOT NULL,
  pages_viewed SMALLINT UNSIGNED NOT NULL DEFAULT 1,
  converted BOOLEAN NOT NULL DEFAULT FALSE,
  CONSTRAINT fk_session_customer FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id) ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT chk_session_pages CHECK (pages_viewed > 0),
  CONSTRAINT chk_session_time CHECK (session_end IS NULL OR session_end >= session_start)
) ENGINE=InnoDB;

CREATE TABLE categories (
  category_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  parent_category_id INT UNSIGNED NULL,
  category_name VARCHAR(80) NOT NULL,
  description VARCHAR(255),
  CONSTRAINT uq_category_name UNIQUE (category_name),
  CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id)
    REFERENCES categories(category_id) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE suppliers (
  supplier_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  supplier_name VARCHAR(120) NOT NULL,
  contact_email VARCHAR(150) NOT NULL,
  city VARCHAR(80) NOT NULL,
  rating DECIMAL(3,2) NOT NULL DEFAULT 3.00,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT uq_supplier_name UNIQUE (supplier_name),
  CONSTRAINT chk_supplier_rating CHECK (rating BETWEEN 0 AND 5)
) ENGINE=InnoDB;

CREATE TABLE products (
  product_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  sku VARCHAR(30) NOT NULL,
  category_id INT UNSIGNED NOT NULL,
  product_name VARCHAR(150) NOT NULL,
  brand VARCHAR(80) NOT NULL,
  unit_cost DECIMAL(12,2) NOT NULL,
  selling_price DECIMAL(12,2) NOT NULL,
  reorder_level INT UNSIGNED NOT NULL DEFAULT 20,
  product_status ENUM('Active','Inactive','Discontinued') NOT NULL DEFAULT 'Active',
  attributes JSON,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_products_sku UNIQUE (sku),
  CONSTRAINT fk_product_category FOREIGN KEY (category_id)
    REFERENCES categories(category_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_product_cost CHECK (unit_cost >= 0),
  CONSTRAINT chk_product_price CHECK (selling_price > 0),
  CONSTRAINT chk_product_margin CHECK (selling_price >= unit_cost)
) ENGINE=InnoDB;

CREATE TABLE supplier_products (
  supplier_id INT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  supplier_price DECIMAL(12,2) NOT NULL,
  lead_time_days SMALLINT UNSIGNED NOT NULL DEFAULT 7,
  minimum_order_quantity INT UNSIGNED NOT NULL DEFAULT 10,
  preferred_supplier BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (supplier_id, product_id),
  CONSTRAINT fk_sp_supplier FOREIGN KEY (supplier_id)
    REFERENCES suppliers(supplier_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_sp_product FOREIGN KEY (product_id)
    REFERENCES products(product_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_supplier_price CHECK (supplier_price > 0),
  CONSTRAINT chk_lead_time CHECK (lead_time_days BETWEEN 1 AND 90)
) ENGINE=InnoDB;

CREATE TABLE warehouses (
  warehouse_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  warehouse_name VARCHAR(100) NOT NULL,
  city VARCHAR(80) NOT NULL,
  state_name VARCHAR(80) NOT NULL,
  capacity_units INT UNSIGNED NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT uq_warehouse_name UNIQUE (warehouse_name),
  CONSTRAINT chk_warehouse_capacity CHECK (capacity_units > 0)
) ENGINE=InnoDB;

CREATE TABLE warehouse_inventory (
  warehouse_id INT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  quantity_available INT NOT NULL DEFAULT 0,
  quantity_reserved INT NOT NULL DEFAULT 0,
  last_restocked_at DATETIME NULL,
  PRIMARY KEY (warehouse_id, product_id),
  CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id)
    REFERENCES warehouses(warehouse_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_inventory_product FOREIGN KEY (product_id)
    REFERENCES products(product_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_inventory_available CHECK (quantity_available >= 0),
  CONSTRAINT chk_inventory_reserved CHECK (quantity_reserved >= 0),
  CONSTRAINT chk_inventory_reservation CHECK (quantity_reserved <= quantity_available)
) ENGINE=InnoDB;

CREATE TABLE inventory_movements (
  movement_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  warehouse_id INT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  movement_type ENUM('PURCHASE','SALE','RETURN','TRANSFER_IN','TRANSFER_OUT','ADJUSTMENT') NOT NULL,
  quantity_change INT NOT NULL,
  reference_type VARCHAR(30),
  reference_id BIGINT UNSIGNED,
  movement_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  notes VARCHAR(255),
  CONSTRAINT fk_movement_inventory FOREIGN KEY (warehouse_id, product_id)
    REFERENCES warehouse_inventory(warehouse_id, product_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_movement_quantity CHECK (quantity_change <> 0)
) ENGINE=InnoDB;

CREATE TABLE promotions (
  promotion_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  promo_code VARCHAR(30) NOT NULL,
  promotion_name VARCHAR(100) NOT NULL,
  discount_type ENUM('PERCENT','FIXED') NOT NULL,
  discount_value DECIMAL(10,2) NOT NULL,
  minimum_order_value DECIMAL(12,2) NOT NULL DEFAULT 0,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  usage_limit INT UNSIGNED,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT uq_promo_code UNIQUE (promo_code),
  CONSTRAINT chk_discount_value CHECK (discount_value > 0),
  CONSTRAINT chk_promo_dates CHECK (end_date >= start_date)
) ENGINE=InnoDB;

CREATE TABLE orders (
  order_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  customer_id BIGINT UNSIGNED NOT NULL,
  shipping_address_id BIGINT UNSIGNED NOT NULL,
  promotion_id INT UNSIGNED NULL,
  order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  order_status ENUM('Placed','Confirmed','Packed','Shipped','Delivered','Cancelled','Returned') NOT NULL DEFAULT 'Placed',
  subtotal DECIMAL(14,2) NOT NULL DEFAULT 0,
  discount_amount DECIMAL(14,2) NOT NULL DEFAULT 0,
  shipping_fee DECIMAL(10,2) NOT NULL DEFAULT 0,
  tax_amount DECIMAL(14,2) NOT NULL DEFAULT 0,
  total_amount DECIMAL(14,2) NOT NULL DEFAULT 0,
  channel ENUM('Website','Mobile App') NOT NULL DEFAULT 'Website',
  CONSTRAINT fk_order_customer FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_order_address FOREIGN KEY (shipping_address_id)
    REFERENCES customer_addresses(address_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_order_promotion FOREIGN KEY (promotion_id)
    REFERENCES promotions(promotion_id) ON UPDATE CASCADE ON DELETE SET NULL,
  CONSTRAINT chk_order_amounts CHECK (
    subtotal >= 0 AND discount_amount >= 0 AND shipping_fee >= 0 AND
    tax_amount >= 0 AND total_amount >= 0
  )
) ENGINE=InnoDB;

CREATE TABLE order_items (
  order_id BIGINT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  warehouse_id INT UNSIGNED NOT NULL,
  quantity SMALLINT UNSIGNED NOT NULL,
  unit_price DECIMAL(12,2) NOT NULL,
  unit_cost DECIMAL(12,2) NOT NULL,
  discount_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
  line_total DECIMAL(14,2) NOT NULL,
  PRIMARY KEY (order_id, product_id),
  CONSTRAINT fk_item_order FOREIGN KEY (order_id)
    REFERENCES orders(order_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_item_product FOREIGN KEY (product_id)
    REFERENCES products(product_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_item_inventory FOREIGN KEY (warehouse_id, product_id)
    REFERENCES warehouse_inventory(warehouse_id, product_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_item_quantity CHECK (quantity > 0),
  CONSTRAINT chk_item_price CHECK (unit_price > 0 AND unit_cost >= 0),
  CONSTRAINT chk_line_total CHECK (line_total >= 0)
) ENGINE=InnoDB;

CREATE TABLE payments (
  payment_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT UNSIGNED NOT NULL,
  payment_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  payment_method ENUM('UPI','Credit Card','Debit Card','Net Banking','COD','Wallet') NOT NULL,
  payment_status ENUM('Pending','Successful','Failed','Refunded') NOT NULL DEFAULT 'Pending',
  amount DECIMAL(14,2) NOT NULL,
  transaction_reference VARCHAR(60) NOT NULL,
  failure_reason VARCHAR(150),
  risk_details JSON,
  CONSTRAINT uq_transaction_reference UNIQUE (transaction_reference),
  CONSTRAINT fk_payment_order FOREIGN KEY (order_id)
    REFERENCES orders(order_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_payment_amount CHECK (amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE shipments (
  shipment_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT UNSIGNED NOT NULL,
  warehouse_id INT UNSIGNED NOT NULL,
  courier_name VARCHAR(80) NOT NULL,
  tracking_number VARCHAR(60) NOT NULL,
  shipped_at DATETIME NULL,
  expected_delivery_date DATE NULL,
  delivered_at DATETIME NULL,
  current_status ENUM('Created','Picked Up','In Transit','Out for Delivery','Delivered','Failed','Returned') NOT NULL DEFAULT 'Created',
  shipping_cost DECIMAL(10,2) NOT NULL DEFAULT 0,
  CONSTRAINT uq_shipment_order UNIQUE (order_id),
  CONSTRAINT uq_tracking_number UNIQUE (tracking_number),
  CONSTRAINT fk_shipment_order FOREIGN KEY (order_id)
    REFERENCES orders(order_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_shipment_warehouse FOREIGN KEY (warehouse_id)
    REFERENCES warehouses(warehouse_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_shipping_cost CHECK (shipping_cost >= 0),
  CONSTRAINT chk_delivery_time CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
) ENGINE=InnoDB;

CREATE TABLE shipment_tracking (
  tracking_event_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  shipment_id BIGINT UNSIGNED NOT NULL,
  status ENUM('Created','Picked Up','In Transit','Out for Delivery','Delivered','Failed','Returned') NOT NULL,
  event_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  location VARCHAR(100),
  remarks VARCHAR(255),
  CONSTRAINT fk_tracking_shipment FOREIGN KEY (shipment_id)
    REFERENCES shipments(shipment_id) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE returns (
  return_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  order_id BIGINT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  quantity SMALLINT UNSIGNED NOT NULL,
  return_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  reason ENUM('Damaged','Wrong Item','Size Issue','Quality Issue','Changed Mind','Other') NOT NULL,
  return_status ENUM('Requested','Approved','Rejected','Received','Refunded') NOT NULL DEFAULT 'Requested',
  refund_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
  CONSTRAINT uq_return_item UNIQUE (order_id, product_id),
  CONSTRAINT fk_return_order_item FOREIGN KEY (order_id, product_id)
    REFERENCES order_items(order_id, product_id) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_return_quantity CHECK (quantity > 0),
  CONSTRAINT chk_refund_amount CHECK (refund_amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE product_reviews (
  review_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  customer_id BIGINT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  order_id BIGINT UNSIGNED NOT NULL,
  rating TINYINT UNSIGNED NOT NULL,
  review_title VARCHAR(120),
  review_text VARCHAR(500),
  review_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  verified_purchase BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT uq_customer_product_order_review UNIQUE (customer_id, product_id, order_id),
  CONSTRAINT fk_review_customer FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_review_order_item FOREIGN KEY (order_id, product_id)
    REFERENCES order_items(order_id, product_id) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5)
) ENGINE=InnoDB;
