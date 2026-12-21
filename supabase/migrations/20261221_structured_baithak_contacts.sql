-- 84Bethak structured contacts and visitor information
ALTER TABLE public.bethak_details
  ADD COLUMN IF NOT EXISTS additional_info_en TEXT,
  ADD COLUMN IF NOT EXISTS additional_info_gu TEXT;

-- Restrict structured contact management to the named administrator.
DROP POLICY IF EXISTS "Authenticated users can manage Baithak contacts" ON public.bethak_contacts;
DROP POLICY IF EXISTS "Only Bhupesh can manage Baithak contacts" ON public.bethak_contacts;
CREATE POLICY "Only Bhupesh can manage Baithak contacts"
  ON public.bethak_contacts FOR ALL TO authenticated
  USING ((auth.jwt() ->> 'email') = 'bhupeshm@gmail.com')
  WITH CHECK ((auth.jwt() ->> 'email') = 'bhupeshm@gmail.com');
