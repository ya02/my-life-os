# My Life OS – Cloud Setup (Supabase)

This folder contains the next-stage app scaffold. It is not yet a hosted website.
Once configured and hosted on HTTPS, it supports Supabase email/password authentication,
per-user database rows, and realtime refresh across signed-in devices.

## 1. Create your private Supabase project
1. Open https://supabase.com/ and create an account / sign in.
2. Create a new project named `my-life-os`.
3. Choose a strong database password and keep it somewhere safe.
4. Choose a region in the EU (for example Frankfurt, if offered).
5. Wait until the project is ready.

## 2. Create the database table
1. In the Supabase project, open **SQL Editor**.
2. Create a new query.
3. Paste the complete contents of `schema.sql`.
4. Run it. The table has Row Level Security policies so signed-in users can access only their own rows.

## 3. Add the public client credentials
1. In Supabase open **Project Settings → API** (or API Keys).
2. Copy the Project URL.
3. Copy the publishable key (or legacy anon/public key).
4. Open `config.js` and replace the two placeholder strings.
   - The browser app must use only the publishable/anon key.
   - NEVER use the `service_role` or secret key in this file or in a browser.

## 4. Run and host the app
This is a static web app using JavaScript modules. It must be served from a local web server or HTTPS host;
opening `index.html` directly as a file may block module loading.
For local preview, use a simple static server (for example `python -m http.server 8000`) in this folder,
then open http://localhost:8000.
For use on iPhone/iPad from anywhere, deploy the folder to a static HTTPS host such as Netlify or Vercel.
Use the same deployed URL on both devices, sign in with the same account, and add it to the Home Screen.

## 5. Account settings
In Supabase Authentication settings, configure the site URL and allowed redirect URLs to match the deployed HTTPS address.
For a personal app, consider disabling public sign-ups after creating your own account, if you do not need additional users.
Enable email confirmation if you want verified email sign-in.

## Current limitations
- The scaffold includes authentication, private cloud storage, and realtime data refresh.
- Calendar integration, push notifications, project-task relationships, due dates, backups, and export are not implemented yet.
- Do not store highly sensitive medical, financial, or identity documents in this app. Those areas were intentionally kept separate.
- Before using real personal data, review the Supabase project security settings and test with non-sensitive sample data.
