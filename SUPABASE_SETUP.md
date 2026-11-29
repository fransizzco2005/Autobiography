# Shared autobiography editing

The live GitHub Pages site reads shared content from Supabase. Visitors can read the published content and files; only the invited editor account can publish changes or upload files.

## Finish editor access

The database table, row-level security policies, upload bucket, site URL, and redirect URL are configured. Public sign-ups are disabled. An invitation was sent to the Supabase account email.

1. Open the live site in the same browser where you made any earlier local edits: https://fransizzco2005.github.io/Autobiography/
2. Accept the Supabase invitation from your email. It should redirect to the live site, where you can set your editor password. If you already accepted it, press **Ctrl+Shift+E** (or **F5**) and sign in.
3. In **Achievements & Projects**, choose **Academic**, **Extracurricular**, or **Projects** from the single tab row. Add project links and upload research or website files, then select **Publish changes**. The first publish copies any browser-only data-URL uploads into shared storage. After that, visitors see the shared version when they open or refresh the site.

Project links and common file types (including images, PDFs, Office documents, and audio/video) show previews when supported. Some websites prevent embedded previews; the **Open website** link remains available. Uploaded files are public because they appear on the public autobiography page. The bucket limits files to 20 MiB each.

## Recreating the backend

For a new Supabase project, run `supabase/setup.sql` after replacing `REPLACE_WITH_YOUR_ADMIN_EMAIL` with the invited editor's email. Configure that project’s Site URL and allowed redirect URL to the live site, then create and invite the editor account. Do not put a Supabase `service_role` or secret key in the page; the page uses only its publishable key and relies on the SQL policies to restrict writes.
