-- 84Bethak: structured contacts and bilingual visitor guidance
-- Safe to run after the existing public.bethak_details table has been created.

CREATE TABLE IF NOT EXISTS public.bethak_contacts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  bethak_no INTEGER NOT NULL CHECK (bethak_no BETWEEN 1 AND 84),
  name TEXT NOT NULL CHECK (length(trim(name)) > 0),
  phone TEXT NOT NULL CHECK (length(trim(phone)) > 0),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT bethak_contacts_unique_entry UNIQUE (bethak_no, name, phone)
);

CREATE INDEX IF NOT EXISTS idx_bethak_contacts_bethak_no
  ON public.bethak_contacts (bethak_no);

ALTER TABLE public.bethak_contacts ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can view Baithak contacts" ON public.bethak_contacts;
CREATE POLICY "Public can view Baithak contacts"
  ON public.bethak_contacts FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Authenticated users can manage Baithak contacts" ON public.bethak_contacts;
DROP POLICY IF EXISTS "Only Bhupesh can manage Baithak contacts" ON public.bethak_contacts;
CREATE POLICY "Only Bhupesh can manage Baithak contacts"
  ON public.bethak_contacts FOR ALL TO authenticated
  USING ((auth.jwt() ->> 'email') = 'bhupeshm@gmail.com')
  WITH CHECK ((auth.jwt() ->> 'email') = 'bhupeshm@gmail.com');

GRANT SELECT ON public.bethak_contacts TO anon, authenticated;
GRANT INSERT, UPDATE, DELETE ON public.bethak_contacts TO authenticated;

ALTER TABLE public.bethak_details
  ADD COLUMN IF NOT EXISTS additional_info_en TEXT,
  ADD COLUMN IF NOT EXISTS additional_info_gu TEXT;

-- Seed the verified contacts already present in the bundled Baithak content.
INSERT INTO public.bethak_contacts (bethak_no, name, phone) VALUES
  (1, 'Sureshbhai Mukhiyaji', '+91 93587 06176'),
  (1, 'Amitbhai', '+91 96756 13532'),
  (28, 'Varanasi Hanuman Ghat Baithakji Office', '+91 542 2275184'),
  (32, 'Champaranya Baithakji Trust', '+91 771 2972384'),
  (32, 'Champaranya Baithakji Trust', '+91 94252 08484'),
  (33, 'Champaranya Prakatya Dham Trust', '+91 771 2972384'),
  (69, 'Naroda Baithakji Trust Office', '+91 79 2281 1549')
ON CONFLICT (bethak_no, name, phone) DO NOTHING;
