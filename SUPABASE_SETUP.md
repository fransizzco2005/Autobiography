# Shared autobiography editing

The GitHub Pages site reads shared content from Supabase. Only the authorized Supabase account can publish changes or upload files; visitors can read the published content and images.

## One-time setup

1. In the Supabase dashboard for this project, open **SQL Editor**.
2. Open `supabase/setup.sql`, replace `REPLACE_WITH_YOUR_ADMIN_EMAIL` with the email address you will use to sign in, then run the SQL.
3. In **Authentication → Users**, create that user and confirm its email. Disable public sign-ups so nobody else can create an account.
4. In **Authentication → URL Configuration**, add `https://fransizzco2005.github.io/Autobiography/` to the allowed redirect URLs.
5. Open the live site and press **Ctrl+Shift+E** (or **F5**) to edit. Sign in with the authorized email and password. Use **Publish changes** after editing; uploaded files are stored in the `site-uploads` bucket and shared with site visitors.

The page contains the Supabase publishable key, which is intended for browser use. The SQL policies are essential: they allow public reads but limit writes to the admin email. Never put a Supabase `service_role` or secret key in the page.

The SQL limits uploads to 20 MiB per file. Existing uploads saved only in this browser are copied to Supabase Storage the next time you publish.
