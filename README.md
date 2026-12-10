# Sandra Mya Gonzales — Academic Portfolio

The portfolio is a static website. Its coursework directory supports local-only storage by default and private, cross-device storage when connected to Supabase.

## Set up cross-device file sync

1. Create a Supabase project.
2. In the Supabase SQL Editor, run all of `supabase-setup.sql`.
3. In the project settings, enable email/password sign-in. Set the site's URL and allowed redirect URL to the address where you will host this portfolio.
4. Open `supabase-config.js` and fill in the project's **Project URL** and **anon/public key**:

   ```js
   window.portfolioSupabase = {
     url: "https://YOUR-PROJECT.supabase.co",
     anonKey: "YOUR-ANON-PUBLIC-KEY"
   };
   ```

   The anon/public key is intended for browser use. **Never put a Supabase service-role key in this file.** The SQL policies restrict each signed-in student to their own file records and private objects.

5. Host this folder on an HTTPS static host. Include `index.html`, `supabase-config.js`, and the course files in the same deployed folder. Do not open `index.html` directly as a `file://` URL.
6. Open the hosted address and create an account. Sign in with that same account on each device to see the uploaded files everywhere.

Until Supabase is configured, newly added files are stored in that browser on that device only. Existing course files included with the portfolio remain available as static files.

## Directory behavior

- Add, search, preview, and delete files in Activities, Quizzes, Project, Exam Paper, and Certificates.
- Certificates accept PDF, JPG, and PNG files and can be downloaded from their preview.
- Images and PDFs can be previewed; other file types can be downloaded.
- With Supabase enabled, uploaded documents are stored in a private bucket and require the owner's sign-in to view.
- Without Supabase configuration, uploads use browser IndexedDB and do not sync to another device.
