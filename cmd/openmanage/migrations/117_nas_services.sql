CREATE TABLE IF NOT EXISTS nas_settings (
  id SMALLINT PRIMARY KEY DEFAULT 1,
  name TEXT NOT NULL DEFAULT 'NAS',
  address TEXT NOT NULL DEFAULT '192.168.1.3',
  mac_address TEXT,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT nas_settings_one_row CHECK (id = 1)
);

INSERT INTO nas_settings(id, name, address)
VALUES (1, 'NAS', '192.168.1.3')
ON CONFLICT (id) DO NOTHING;

CREATE TABLE IF NOT EXISTS nas_services (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  address TEXT NOT NULL,
  port INTEGER NOT NULL,
  protocol TEXT NOT NULL DEFAULT 'http',
  path TEXT NOT NOT NULL DEFAULT '/',
  enabled BOOLEAN NOT NULL DEFAULT TRUE,
  sort_order INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT nas_service_name_not_empty CHECK (btrim(name) <> ''),
  CONSTRAINT nas_service_address_not_empty CHECK (btrim(address) <> ''),
  CONSTRAINT nas_service_port_range CHECK (port BETWEEN 1 AND 65535),
  CONSTRAINT nas_service_protocol CHECK (protocol IN ('http', 'https'))
);

CREATE INDEX IF NOT EXISTS nas_services_enabled_order_idx
  ON nas_services(enabled, sort_order, name);
