-- ============================================================
-- Portfolio admin dashboard: schema + RLS + seed data
--
-- HOW TO RUN THIS (do these in order):
--   1. Create your Supabase project (if you haven't already).
--   2. In Authentication -> Providers -> Email, turn OFF
--      "Allow new users to sign up" (so no stranger can register).
--   3. In Authentication -> Users, manually add yourself as the
--      one admin user (email + password).
--   4. Click that user, copy their UUID.
--   5. Paste the UUID below in place of 'PASTE-ADMIN-UUID-HERE'.
--   6. Paste this whole file into the SQL Editor and run it.
--
-- This file is committed to the repo purely as a version-history
-- record. It is never fetched by the live site.
-- ============================================================

-- ---------- Tables ----------

create table site_content (
  id smallint primary key check (id = 1),
  hero_name text not null,
  hero_tagline text not null,
  hero_intro text not null,
  about_paragraphs jsonb not null default '[]',
  skills jsonb not null default '[]',
  updated_at timestamptz not null default now()
);

create table projects (
  id bigint generated always as identity primary key,
  title text not null,
  description text not null,
  tech_stack text not null,
  links jsonb not null default '[]',
  sort_order int not null default 0,
  published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- ---------- RLS ----------

alter table site_content enable row level security;
alter table projects enable row level security;

create function is_admin() returns boolean
language sql security definer stable as $$
  select auth.uid() = 'PASTE-ADMIN-UUID-HERE'::uuid
$$;

-- site_content: public read, admin-only update, no insert/delete
create policy "site_content public read"
  on site_content for select
  using (true);

create policy "site_content admin update"
  on site_content for update
  using (is_admin())
  with check (is_admin());

-- projects: public sees published only, admin sees everything
create policy "projects public read"
  on projects for select
  using (published = true);

create policy "projects admin read all"
  on projects for select
  using (is_admin());

create policy "projects admin insert"
  on projects for insert
  with check (is_admin());

create policy "projects admin update"
  on projects for update
  using (is_admin())
  with check (is_admin());

create policy "projects admin delete"
  on projects for delete
  using (is_admin());

-- ---------- Seed: real current content ----------

insert into site_content (id, hero_name, hero_tagline, hero_intro, about_paragraphs, skills)
values (
  1,
  'Liew Yu Yuan',
  'CS Student & Freelance Developer',
  E'I build practical software and web solutions — from freelance client sites to data and automation projects. Here''s a look at what I''ve made.',
  '[
    "I''m a Computer Science student with a focus on data analytics, and I work as a freelance developer alongside my studies. My main ongoing client project is MIFFest, where I handle the site end-to-end: WordPress theme customization, WooCommerce store setup, and a custom plugin I built to support the event''s specific needs.",
    "Beyond client work, I like picking up projects that stretch into different parts of the stack rather than staying in one lane — visualizing project schedules with a Gantt/AON tool for a Management Systems Engineering course, working through a data management project in SAS, building a classroom booking app with Flutter and Supabase, and even wiring up an ESP32 to monitor a hydroponics setup.",
    "This site is itself part of that same habit: rather than reach for WordPress like I do for client work, I built it by hand with plain HTML, CSS, and JavaScript to actually learn front-end fundamentals, Git, and deployment from the ground up."
  ]'::jsonb,
  '[
    "HTML / CSS / JavaScript",
    "WordPress & WooCommerce",
    "Python / SAS (data analysis)",
    "Flutter & Supabase",
    "Git & GitHub",
    "Arduino / ESP32 (IoT basics)"
  ]'::jsonb
);

insert into projects (title, description, tech_stack, links, sort_order, published)
values
(
  'MIFFest — Website & WooCommerce',
  'Ongoing freelance work building and maintaining the MIFFest site: WordPress theme customization, WooCommerce store setup, and a custom plugin.',
  'WordPress · WooCommerce · PHP',
  '[{"label":"View Live Site →","url":"https://www.miffest.com.my/"}]'::jsonb,
  1,
  true
),
(
  'Bimage Consulting — Website',
  'Freelance website design and implementation for Bimage Consulting, hand-coded with custom HTML and CSS, including a dedicated Training Center page.',
  'HTML · CSS',
  '[{"label":"View Live Site →","url":"https://bimageconsulting.com.my/"},{"label":"Training Center →","url":"https://bimageconsulting.com.my/bimage-training-center/"}]'::jsonb,
  2,
  true
),
(
  'Custom WordPress Plugin',
  'A plugin built for MIFFest to handle [describe what it does — e.g. ticketing, custom shortcodes, automation].',
  'PHP · WordPress Plugin API',
  '[]'::jsonb,
  3,
  true
),
(
  'IMSE Gantt / AON Visualizer',
  'A tool to visualize project schedules using Gantt charts and Activity-on-Node (AON) diagrams for an Industrial & Management Systems Engineering course.',
  '[fill in tech stack]',
  '[]'::jsonb,
  4,
  true
),
(
  'Data Management — SAS Project',
  'A university data management/analytics project using SAS, covering [briefly describe the dataset/goal/outcome].',
  'SAS',
  '[]'::jsonb,
  5,
  true
),
(
  'Classroom Booking App',
  'A classroom booking app built with Flutter and Supabase, letting users view availability and reserve rooms.',
  'Flutter · Supabase',
  '[]'::jsonb,
  6,
  true
),
(
  'ESP32 Hydroponics',
  'An IoT hydroponics monitoring/control setup using an ESP32 — sensors for [pH/water level/nutrients], with [logging/automation feature].',
  'ESP32 · Arduino · IoT',
  '[]'::jsonb,
  7,
  true
);
