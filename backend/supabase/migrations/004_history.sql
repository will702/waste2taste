CREATE TABLE IF NOT EXISTS cooked_meals (
  id         UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id    UUID NOT NULL, -- Removed FK to auth.users
  recipe_id  TEXT REFERENCES recipes(id),
  cooked_at  TIMESTAMPTZ DEFAULT now() NOT NULL,
  saved      BOOLEAN DEFAULT false,
  notes      TEXT
);

-- RLS Disabled for local/dev bypass
-- ALTER TABLE cooked_meals ENABLE ROW LEVEL SECURITY;

