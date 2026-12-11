-- Supabase SQL Editor में यह पूरा SQL चलाएँ.
-- Public visitors can view gallery files. Only signed-in admins can upload/delete.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('gallery', 'gallery', true, 52428800, array['image/jpeg','image/png','image/webp','image/gif','video/mp4','video/webm','video/quicktime'])
on conflict (id) do update set public = true, file_size_limit = 52428800,
allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Public can view gallery files" on storage.objects;
drop policy if exists "Authenticated admin can upload gallery files" on storage.objects;
drop policy if exists "Authenticated admin can delete gallery files" on storage.objects;

create policy "Public can view gallery files"
on storage.objects for select
using (bucket_id = 'gallery');

create policy "Authenticated admin can upload gallery files"
on storage.objects for insert to authenticated
with check (bucket_id = 'gallery');

create policy "Authenticated admin can delete gallery files"
on storage.objects for delete to authenticated
using (bucket_id = 'gallery');
