# Tawjihi AI — Full-stack starter

This project includes student registration/login, Supabase-backed student profiles and quiz results, a progress dashboard, and a server-side AI tutor endpoint.

## What you need
- A Supabase project (Auth + Postgres)
- An OpenAI API key with API billing enabled
- A Vercel account for hosting
- A domain name, if you want a custom domain

## Run locally
1. Install Node.js 20 or later.
2. Copy `.env.example` to `.env.local` and fill in the Supabase URL, Supabase anon key, and OpenAI API key.
3. In Supabase SQL Editor, run `supabase/schema.sql`.
4. In Supabase Authentication settings, configure the Site URL and redirect URLs for localhost and your production domain.
5. Run `npm install`, then `npm run dev`.

## Deploy
1. Push this folder to a private GitHub repository.
2. Import the repository in Vercel.
3. Add the three environment variables from `.env.example` in Vercel Project Settings.
4. Deploy. Vercel will provide a temporary `*.vercel.app` URL.
5. To use your own domain, add it under Vercel Project Settings → Domains, then follow the DNS records shown there at your domain registrar.
6. Add the production URL to Supabase Auth → URL Configuration.

## Important
- Never put `OPENAI_API_KEY` in a `NEXT_PUBLIC_` variable or browser code.
- Configure Supabase email confirmation and password reset templates before opening registration to the public.
- This starter's AI tutor answers typed questions. Uploading/reading PDF textbooks (OCR, file storage, retrieval/embeddings) is a separate next phase and is not included yet.
- Add rate limits, abuse protection, usage budgets, privacy policy, and terms before public launch.
- Review all RLS policies and test with separate student accounts before real student data is used.
