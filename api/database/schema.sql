CREATE TYPE transport_type_enum AS ENUM ('AIR', 'SEA');
CREATE TYPE shipment_status_enum AS ENUM ('CREATED', 'IN_TRANSIT', 'ARRIVED', 'DELIVERED', 'CANCELLED');
CREATE TYPE user_role_enum AS ENUM ('ADMIN', 'STAFF');

CREATE TABLE tenants (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  slug VARCHAR(100) NOT NULL UNIQUE,
  brand_color VARCHAR(7),
  logo_url VARCHAR(2048),
  cover_image_url VARCHAR(2048),
  description TEXT,
  whatsapp_number VARCHAR(32),
  address_china TEXT,
  address_local TEXT,
  phone_china VARCHAR(32),
  phone_local VARCHAR(32),
  working_hours VARCHAR(255),
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  tenant_id INTEGER REFERENCES tenants(id) ON DELETE CASCADE,
  full_name VARCHAR(255),
  email VARCHAR(254) NOT NULL,
  password VARCHAR(255) NOT NULL,
  role user_role_enum NOT NULL DEFAULT 'STAFF',
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP,
  UNIQUE (tenant_id, email)
);

CREATE TABLE shipping_rates (
  id SERIAL PRIMARY KEY,
  tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  country_destination VARCHAR(120) NOT NULL,
  transport_type transport_type_enum NOT NULL,
  price_per_kg NUMERIC(12, 2) NOT NULL,
  minimum_charge NUMERIC(12, 2) NOT NULL,
  estimated_days INTEGER NOT NULL,
  active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP
);

CREATE TABLE shipments (
  id SERIAL PRIMARY KEY,
  tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  reference VARCHAR(80),
  status shipment_status_enum NOT NULL DEFAULT 'CREATED',
  notes TEXT,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP,
  UNIQUE (tenant_id, reference)
);

CREATE TABLE packages (
  id SERIAL PRIMARY KEY,
  tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  shipment_id INTEGER REFERENCES shipments(id) ON DELETE SET NULL,
  tracking_number VARCHAR(80) NOT NULL,
  status shipment_status_enum NOT NULL DEFAULT 'CREATED',
  weight_kg NUMERIC(12, 3),
  description TEXT,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP,
  UNIQUE (tenant_id, tracking_number)
);

CREATE TABLE tracking_events (
  id SERIAL PRIMARY KEY,
  tenant_id INTEGER NOT NULL REFERENCES tenants(id) ON DELETE CASCADE,
  package_id INTEGER NOT NULL REFERENCES packages(id) ON DELETE CASCADE,
  status shipment_status_enum NOT NULL,
  title VARCHAR(160),
  description TEXT,
  location VARCHAR(160),
  occurred_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP NOT NULL,
  updated_at TIMESTAMP
);

CREATE INDEX tenants_slug_idx ON tenants (slug);
CREATE INDEX users_tenant_id_idx ON users (tenant_id);

CREATE INDEX shipping_rates_tenant_id_idx ON shipping_rates (tenant_id);
CREATE INDEX shipping_rates_search_idx ON shipping_rates (tenant_id, country_destination, transport_type);

CREATE INDEX shipments_tenant_id_idx ON shipments (tenant_id);

CREATE INDEX packages_tenant_id_idx ON packages (tenant_id);
CREATE INDEX packages_shipment_id_idx ON packages (shipment_id);
CREATE INDEX packages_tracking_number_idx ON packages (tracking_number);

CREATE INDEX tracking_events_tenant_id_idx ON tracking_events (tenant_id);
CREATE INDEX tracking_events_package_id_idx ON tracking_events (package_id);
CREATE INDEX tracking_events_package_timeline_idx ON tracking_events (package_id, occurred_at);
