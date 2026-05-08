CREATE TABLE "Materials" (
  "id" bigserial PRIMARY KEY,
  "name" char NOT NULL,
  "sku" char NOT NULL,
  "unit" char NOT NULL
);

CREATE TABLE "Inventory" (
  "material_id" bigint PRIMARY KEY,
  "current_quantity" float NOT NULL
);

CREATE TABLE "Transactions" (
  "id" bigserial PRIMARY KEY,
  "material_id" bigint NOT NULL,
  "action" char NOT NULL,
  "quantity_changed" float NOT NULL,
  "timestamp" timestamptz NOT NULL DEFAULT 'now()'
);

COMMENT ON COLUMN "Inventory"."current_quantity" IS 'can''t be negative';

COMMENT ON COLUMN "Transactions"."quantity_changed" IS 'can be both negative and positive';

ALTER TABLE "Inventory" ADD FOREIGN KEY ("material_id") REFERENCES "Materials" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "Transactions" ADD FOREIGN KEY ("material_id") REFERENCES "Materials" ("id") DEFERRABLE INITIALLY IMMEDIATE;
