-- ================================================================
-- Spiro App — Full Database Schema
-- Migration: 20260828000001_spiro_schema.sql
-- ================================================================

-- ─────────────────────────────────────────────────────────────
-- PROFILES  (extends Supabase auth.users)
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.profiles (
  id            UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  full_name     TEXT,
  phone         TEXT,
  email         TEXT,
  avatar_url    TEXT,
  address       TEXT,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- CATEGORIES
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.categories (
  id          SERIAL PRIMARY KEY,
  name        TEXT NOT NULL UNIQUE,
  emoji       TEXT,
  slug        TEXT NOT NULL UNIQUE,
  sort_order  INT DEFAULT 0,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- PRODUCTS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.products (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name          TEXT NOT NULL,
  description   TEXT,
  type          TEXT,
  price         NUMERIC(12,2) NOT NULL,
  stock         INT NOT NULL DEFAULT 0,
  rating        NUMERIC(3,1) DEFAULT 0.0,
  rating_count  INT DEFAULT 0,
  image_url     TEXT,
  emoji         TEXT DEFAULT '🏍️',
  category_id   INT REFERENCES public.categories(id) ON DELETE SET NULL,
  is_active     BOOLEAN NOT NULL DEFAULT TRUE,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- ORDERS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.orders (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  order_number    TEXT NOT NULL UNIQUE DEFAULT 'SP' || to_char(NOW(), 'YYMM') || floor(random()*90000+10000)::TEXT,
  user_id         UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  status          TEXT NOT NULL DEFAULT 'pending'
                  CHECK (status IN ('pending','processing','dispatched','delivered','cancelled')),
  subtotal        NUMERIC(12,2) NOT NULL,
  delivery_fee    NUMERIC(12,2) NOT NULL DEFAULT 50000,
  total           NUMERIC(12,2) NOT NULL,
  payment_method  TEXT NOT NULL DEFAULT 'mobile_money'
                  CHECK (payment_method IN ('mobile_money','visa_mastercard','cash_on_delivery')),
  payment_status  TEXT NOT NULL DEFAULT 'pending'
                  CHECK (payment_status IN ('pending','paid','failed','refunded')),
  delivery_address TEXT,
  delivery_phone  TEXT,
  notes           TEXT,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- ORDER ITEMS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.order_items (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  order_id    UUID NOT NULL REFERENCES public.orders(id) ON DELETE CASCADE,
  product_id  UUID NOT NULL REFERENCES public.products(id) ON DELETE RESTRICT,
  quantity    INT NOT NULL CHECK (quantity > 0),
  unit_price  NUMERIC(12,2) NOT NULL,
  subtotal    NUMERIC(12,2) GENERATED ALWAYS AS (quantity * unit_price) STORED,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- CART
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.cart_items (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id     UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  product_id  UUID NOT NULL REFERENCES public.products(id) ON DELETE CASCADE,
  quantity    INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (user_id, product_id)
);

-- ─────────────────────────────────────────────────────────────
-- DIAGNOSIS SESSIONS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.diagnosis_sessions (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id       UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  bike_model    TEXT NOT NULL,
  problem       TEXT NOT NULL,
  status        TEXT NOT NULL DEFAULT 'in_progress'
                CHECK (status IN ('in_progress','completed','escalated')),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- DIAGNOSIS QUESTIONS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.diagnosis_questions (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id    UUID NOT NULL REFERENCES public.diagnosis_sessions(id) ON DELETE CASCADE,
  step          INT NOT NULL,
  question      TEXT NOT NULL,
  answer        TEXT NOT NULL,
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- DIAGNOSIS RESULTS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.diagnosis_results (
  id                  UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id          UUID NOT NULL UNIQUE REFERENCES public.diagnosis_sessions(id) ON DELETE CASCADE,
  possible_cause      TEXT NOT NULL,
  recommended_actions TEXT[] NOT NULL DEFAULT '{}',
  technician_required BOOLEAN NOT NULL DEFAULT FALSE,
  technician_phone    TEXT DEFAULT '0709399174',
  created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- RETURN REQUESTS
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.return_requests (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  request_number  TEXT NOT NULL UNIQUE DEFAULT 'RT' || to_char(NOW(), 'YYYYMM') || floor(random()*90000+10000)::TEXT,
  user_id         UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  order_id        UUID NOT NULL REFERENCES public.orders(id) ON DELETE CASCADE,
  reason          TEXT NOT NULL
                  CHECK (reason IN (
                    'product_defective','wrong_item','damaged_in_transit',
                    'not_as_described','changed_mind'
                  )),
  description     TEXT,
  photo_urls      TEXT[] DEFAULT '{}',
  status          TEXT NOT NULL DEFAULT 'submitted'
                  CHECK (status IN (
                    'submitted','under_review','approved',
                    'payment_integration','replacement_refund','rejected'
                  )),
  resolution      TEXT CHECK (resolution IN ('refund','replacement',NULL)),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- RETURN STATUS HISTORY
-- ─────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS public.return_status_history (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  request_id  UUID NOT NULL REFERENCES public.return_requests(id) ON DELETE CASCADE,
  status      TEXT NOT NULL,
  note        TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- INDEXES
-- ─────────────────────────────────────────────────────────────
CREATE INDEX IF NOT EXISTS idx_products_category    ON public.products(category_id);
CREATE INDEX IF NOT EXISTS idx_products_is_active   ON public.products(is_active);
CREATE INDEX IF NOT EXISTS idx_orders_user          ON public.orders(user_id);
CREATE INDEX IF NOT EXISTS idx_orders_status        ON public.orders(status);
CREATE INDEX IF NOT EXISTS idx_order_items_order    ON public.order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product  ON public.order_items(product_id);
CREATE INDEX IF NOT EXISTS idx_cart_user            ON public.cart_items(user_id);
CREATE INDEX IF NOT EXISTS idx_diag_session_user    ON public.diagnosis_sessions(user_id);
CREATE INDEX IF NOT EXISTS idx_diag_questions_sess  ON public.diagnosis_questions(session_id);
CREATE INDEX IF NOT EXISTS idx_returns_user         ON public.return_requests(user_id);
CREATE INDEX IF NOT EXISTS idx_returns_order        ON public.return_requests(order_id);
CREATE INDEX IF NOT EXISTS idx_returns_status       ON public.return_requests(status);
CREATE INDEX IF NOT EXISTS idx_return_history_req   ON public.return_status_history(request_id);

-- ─────────────────────────────────────────────────────────────
-- FUNCTION: updated_at trigger
-- ─────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_profiles_updated_at
  BEFORE UPDATE ON public.profiles
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE OR REPLACE TRIGGER trg_products_updated_at
  BEFORE UPDATE ON public.products
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE OR REPLACE TRIGGER trg_orders_updated_at
  BEFORE UPDATE ON public.orders
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE OR REPLACE TRIGGER trg_cart_updated_at
  BEFORE UPDATE ON public.cart_items
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE OR REPLACE TRIGGER trg_diagnosis_sessions_updated_at
  BEFORE UPDATE ON public.diagnosis_sessions
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();
CREATE OR REPLACE TRIGGER trg_return_requests_updated_at
  BEFORE UPDATE ON public.return_requests
  FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- ─────────────────────────────────────────────────────────────
-- FUNCTION: auto-create profile on signup
-- ─────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  INSERT INTO public.profiles (id, full_name, email)
  VALUES (NEW.id, NEW.raw_user_meta_data->>'full_name', NEW.email)
  ON CONFLICT (id) DO NOTHING;
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- ─────────────────────────────────────────────────────────────
-- FUNCTION: auto-log return status changes
-- ─────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION public.handle_return_status_change()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
  IF OLD.status IS DISTINCT FROM NEW.status THEN
    INSERT INTO public.return_status_history (request_id, status)
    VALUES (NEW.id, NEW.status);
  END IF;
  RETURN NEW;
END;
$$;

CREATE OR REPLACE TRIGGER trg_return_status_history
  AFTER UPDATE OF status ON public.return_requests
  FOR EACH ROW EXECUTE FUNCTION public.handle_return_status_change();

-- ─────────────────────────────────────────────────────────────
-- ROW LEVEL SECURITY
-- ─────────────────────────────────────────────────────────────
ALTER TABLE public.profiles          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.products          ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.categories        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.orders            ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.order_items       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cart_items        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diagnosis_sessions    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diagnosis_questions   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.diagnosis_results     ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.return_requests       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.return_status_history ENABLE ROW LEVEL SECURITY;

CREATE POLICY "profiles_select_own"   ON public.profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "profiles_update_own"   ON public.profiles FOR UPDATE USING (auth.uid() = id);
CREATE POLICY "products_public_read"  ON public.products FOR SELECT USING (is_active = TRUE);
CREATE POLICY "categories_public_read" ON public.categories FOR SELECT USING (TRUE);
CREATE POLICY "orders_select_own"     ON public.orders FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "orders_insert_own"     ON public.orders FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "orders_update_own"     ON public.orders FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "order_items_select_own" ON public.order_items FOR SELECT USING (
  EXISTS (SELECT 1 FROM public.orders o WHERE o.id = order_id AND o.user_id = auth.uid()));
CREATE POLICY "order_items_insert_own" ON public.order_items FOR INSERT WITH CHECK (
  EXISTS (SELECT 1 FROM public.orders o WHERE o.id = order_id AND o.user_id = auth.uid()));
CREATE POLICY "cart_select_own"       ON public.cart_items FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "cart_insert_own"       ON public.cart_items FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "cart_update_own"       ON public.cart_items FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "cart_delete_own"       ON public.cart_items FOR DELETE USING (auth.uid() = user_id);
CREATE POLICY "diag_session_own"      ON public.diagnosis_sessions FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "diag_questions_own"    ON public.diagnosis_questions FOR ALL USING (
  EXISTS (SELECT 1 FROM public.diagnosis_sessions s WHERE s.id = session_id AND s.user_id = auth.uid()));
CREATE POLICY "diag_results_own"      ON public.diagnosis_results FOR ALL USING (
  EXISTS (SELECT 1 FROM public.diagnosis_sessions s WHERE s.id = session_id AND s.user_id = auth.uid()));
CREATE POLICY "returns_select_own"    ON public.return_requests FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "returns_insert_own"    ON public.return_requests FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "returns_update_own"    ON public.return_requests FOR UPDATE USING (auth.uid() = user_id);
CREATE POLICY "return_history_own"    ON public.return_status_history FOR SELECT USING (
  EXISTS (SELECT 1 FROM public.return_requests r WHERE r.id = request_id AND r.user_id = auth.uid()));

-- ─────────────────────────────────────────────────────────────
-- SEED DATA: categories
-- ─────────────────────────────────────────────────────────────
INSERT INTO public.categories (name, emoji, slug, sort_order) VALUES
  ('Motorcycles', '🏍️', 'motorcycles', 1),
  ('Spare Parts', '🔩', 'spare-parts',  2),
  ('Accessories', '🎁', 'accessories',  3),
  ('Helmets',     '⛑️', 'helmets',      4),
  ('Batteries',   '🔋', 'batteries',    5)
ON CONFLICT (slug) DO NOTHING;

-- ─────────────────────────────────────────────────────────────
-- SEED DATA: products
-- ─────────────────────────────────────────────────────────────
INSERT INTO public.products (name, description, type, price, stock, rating, rating_count, emoji, category_id) VALUES
  ('Spiro Rider',   'High-performance electric motorcycle for urban and rural commutes.', 'Electric Motorcycle', 4500000, 25, 4.6, 128, '🏍️', (SELECT id FROM public.categories WHERE slug='motorcycles')),
  ('Spiro X1',      'Premium electric motorcycle with sport geometry and app connectivity.', 'Electric Motorcycle', 5300000, 18, 4.7, 94, '🏍️',  (SELECT id FROM public.categories WHERE slug='motorcycles')),
  ('Spiro Cargo',   'Heavy-duty electric tricycle for last-mile cargo delivery.', 'Electric Tricycle', 8000000, 10, 4.5, 62, '🛺',  (SELECT id FROM public.categories WHERE slug='motorcycles')),
  ('Battery 72V 20Ah', 'Genuine Spiro lithium-ion replacement battery. 80km range.', 'Lithium Battery', 800000, 50, 4.8, 210, '🔋', (SELECT id FROM public.categories WHERE slug='batteries')),
  ('Spiro Helmet Pro', 'Full-face DOT-certified helmet with anti-fog visor.', 'Safety Helmet', 150000, 80, 4.4, 55, '⛑️', (SELECT id FROM public.categories WHERE slug='helmets')),
  ('Brake Pad Set', 'OEM front and rear brake pads for Spiro Rider and X1.', 'Spare Part', 45000, 120, 4.3, 38, '🔩',  (SELECT id FROM public.categories WHERE slug='spare-parts')),
  ('Spiro Phone Mount', 'Aluminium handlebar phone mount with 360° rotation.', 'Accessory', 25000, 200, 4.6, 77, '🎁',   (SELECT id FROM public.categories WHERE slug='accessories')),
  ('Chain & Sprocket Kit', 'Heavy-duty drive chain and sprocket kit for Spiro Cargo.', 'Spare Part', 120000, 40, 4.2, 29, '🔩', (SELECT id FROM public.categories WHERE slug='spare-parts'))
ON CONFLICT DO NOTHING;
