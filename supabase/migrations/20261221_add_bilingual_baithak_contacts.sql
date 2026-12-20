-- 84Bethak: add independently editable bilingual public contact details.
-- Safe to run more than once. Existing contact_person / phone values are preserved.
alter table public.bethak_details
  add column if not exists contact_gu text,
  add column if not exists contact_en text;

comment on column public.bethak_details.contact_gu is
  'Gujarati contact text displayed on the public Baithak card.';
comment on column public.bethak_details.contact_en is
  'English contact text displayed on the public Baithak card.';
