-- Run in the Smriti Supabase project's SQL Editor.
-- First create/invite bhupeshm@gmail.com in Authentication > Users.
-- These policies grant this account read/update access only; public read access
-- (if already configured) is not changed.

create policy "84bethak admin can read details"
on public.bethak_details
for select
to authenticated
using (lower(coalesce(auth.jwt() ->> 'email', '')) = 'bhupeshm@gmail.com');

create policy "84bethak admin can update details"
on public.bethak_details
for update
to authenticated
using (lower(coalesce(auth.jwt() ->> 'email', '')) = 'bhupeshm@gmail.com')
with check (lower(coalesce(auth.jwt() ->> 'email', '')) = 'bhupeshm@gmail.com');
