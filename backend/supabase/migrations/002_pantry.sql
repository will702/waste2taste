CREATE TABLE IF NOT EXISTS pantry_items (
  id             UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id        UUID NOT NULL, -- Removed FK to auth.users
  ingredient_id  TEXT REFERENCES ingredients(id) NOT NULL,
  quantity       INTEGER NOT NULL DEFAULT 1 CHECK (quantity >= 0),
  updated_at     TIMESTAMPTZ DEFAULT now() NOT NULL,
  UNIQUE(user_id, ingredient_id)
);

-- RLS Disabled for local/dev bypass
-- ALTER TABLE pantry_items ENABLE ROW LEVEL SECURITY;

