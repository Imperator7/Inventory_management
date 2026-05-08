CREATE TABLE "materials" (
  "id" bigserial PRIMARY KEY,
  "name" char NOT NULL,
  "sku" char NOT NULL,
  "unit" char NOT NULL
);

CREATE TABLE "inventory" (
  "material_id" bigint PRIMARY KEY,
  "current_quantity" float NOT NULL
);

CREATE TABLE "transactions" (
  "id" bigserial PRIMARY KEY,
  "material_id" bigint NOT NULL,
  "action" char NOT NULL,
  "quantity_changed" float NOT NULL,
  "timestamp" timestamptz NOT NULL DEFAULT 'now()'
);

COMMENT ON COLUMN "inventory"."current_quantity" IS 'can''t be negative';

COMMENT ON COLUMN "transactions"."quantity_changed" IS 'can be both negative and positive';

ALTER TABLE "inventory" ADD FOREIGN KEY ("material_id") REFERENCES "materials" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "transactions" ADD FOREIGN KEY ("material_id") REFERENCES "materials" ("id") DEFERRABLE INITIALLY IMMEDIATE;
