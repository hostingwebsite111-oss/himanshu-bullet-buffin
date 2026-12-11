HIMANSHU BULLET BUFFING — ONLINE GALLERY SETUP

Website URL currently used:
https://hostingwebsite111-oss.github.io/himanshu-bullet-buffin/

FILES
- index.html: website with Supabase login, shared photo/video gallery, upload
- supabase-setup.sql: bucket and access policies

IMPORTANT SECURITY
- Never put the Supabase service_role/secret key in index.html. Only use the anon/public key.
- Disable public sign-ups in Supabase Authentication settings. Create only your admin user manually in Supabase Dashboard > Authentication > Users > Add user.
- The SQL policies permit uploads/deletes only for signed-in users. With public sign-ups disabled and only your own admin user created, this is your admin-only panel.
- Do not share your admin password.

SETUP STEPS (Android phone)
1. Open https://supabase.com/ and create a project. Save the database password privately.
2. In Supabase Dashboard, open SQL Editor > New query. Open this package's supabase-setup.sql, copy all text, paste into SQL Editor and Run.
3. Open Project Settings > API. Copy Project URL and anon/public key (NOT service_role key).
4. In index.html, find SUPABASE_URL and SUPABASE_ANON_KEY near the bottom. Replace the two placeholder strings with your Project URL and anon/public key. Keep the quote marks.
5. In Supabase Authentication settings, turn OFF/disable new user signups. Then Authentication > Users > Add user: create your admin email and password. Confirm the user if prompted.
6. Upload the updated index.html to the existing GitHub repository, replacing the old index.html, then Commit changes. GitHub Pages will redeploy.
7. Open your live website > Admin Login. Sign in with the admin email/password. Upload images/videos. They will appear in the public gallery for everyone.

LIMITS / NOTES
- This setup allows image and video files up to 50 MB each in the website form; your Supabase plan/bucket limits may be lower. Keep videos compressed.
- The gallery is public by design so website visitors can view uploaded work. Admin upload/delete requires sign-in.
- If Supabase asks for card/billing or its free quota is exceeded, do not enter payment details without checking the plan.
- The anon/public key is designed for browser use when Row Level Security and Storage policies are configured. NEVER expose service_role/secret keys.
