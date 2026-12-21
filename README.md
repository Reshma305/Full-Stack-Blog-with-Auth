# Full-Stack Blog with Auth
Intern id : CIS873
A modern full-stack blogging application built with Next.js, TypeScript, Tailwind CSS, and Supabase authentication/database.

## Features
- Email/password sign up and sign in
- Protected author dashboard
- Create, edit, publish, and delete posts
- Public blog feed and individual post pages
- Supabase Row Level Security
- Responsive layout

## Setup

1. Install Node.js 20 or newer.
2. Install dependencies: `npm install`.
3. Copy `.env.example` to `.env.local`.
4. Add your Supabase project URL and anon/publishable key.
5. Run `supabase/schema.sql` in the Supabase SQL Editor.
6. Add your local URL (`http://localhost:3000`) to Supabase Auth URL configuration.
7. Start the app: `npm run dev`.

Open `http://localhost:3000`.

## Environment variables

```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
```

This repository contains the application source. A Supabase project and credentials are required to enable authentication and persistence.
