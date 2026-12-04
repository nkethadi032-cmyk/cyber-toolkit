# Cyber Toolkit — KETHADI NIHAL REDDY

A responsive, installable PWA starter for gamified cybersecurity learning.

## Included
- `index.html`: visual game dashboard, mission catalogue, XP, levels, badges, tool academy and AI mentor UI.
- `api/chat.js`: Vercel serverless AI endpoint. The API key stays server-side.
- `manifest.webmanifest` + `sw.js`: PWA metadata and basic offline caching.
- `supabase-schema.sql`: database schema for cloud progress.
- `config.js`: public Supabase URL and anon-key placeholders.
- `vercel.json`: Vercel routing configuration.

## Honest build status
This is a functional frontend MVP and starter backend, not a full Kali Linux runtime. The app does not execute Kali tools, scan networks or exploit hosts. Secure email sign-up/login and basic progress sync are available after configuring Supabase; without that setup, use guest mode with localStorage progress and JSON export. The mission catalogue contains 20 curated starter missions plus 1,080 generated practice variations (1,100 total); generated variations are learning prompts, not individually verified lab machines.

## Free deployment (Vercel)
1. Create a free GitHub account and a new repository named `cyber-toolkit`.
2. Upload the contents of this folder to the repository root.
3. Sign in to Vercel with GitHub, choose **Add New → Project**, import `cyber-toolkit`.
4. Framework preset: **Other**. Build command: leave blank. Output directory: `.`.
5. Deploy. Vercel will host the static app and `/api/chat` serverless function.
6. For AI: in Vercel → Project → Settings → Environment Variables, add `OPENAI_API_KEY` and optionally `OPENAI_MODEL`. Redeploy. An API key may incur provider charges; a free Vercel plan does not make model API usage free.
7. Open the deployment URL in Chrome on Android → browser menu → **Install app** / **Add to Home screen**.

## Optional Supabase cloud storage/auth
1. Create a free Supabase project.
2. Run `supabase-schema.sql` in the SQL Editor.
3. Enable Email auth in Supabase Authentication settings.
4. Copy your Project URL and anon/public key into `config.js`. Never put the service-role key in frontend code.
5. The login/sign-up form uses Supabase Auth and the app syncs XP/completed lab IDs. Test email confirmation and RLS policies in your own project before relying on it.

## Local preview
Open `index.html` in a browser. For service worker/PWA behavior and the `/api/chat` endpoint, use a local web server or deploy to Vercel.

## Safety
Use only systems you own or have explicit written permission to test. This app teaches tool concepts and safe simulations; it is not a Kali Linux environment. Never place API keys or passwords in source code or commit history.
