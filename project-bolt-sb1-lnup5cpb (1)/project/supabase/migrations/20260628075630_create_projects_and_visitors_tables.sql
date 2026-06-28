/*
# Create projects and visitor_logs tables

1. New Tables
- `projects`
  - `id` (uuid, primary key)
  - `name` (text, not null) - project name
  - `website_link` (text) - link to the live website
  - `business_type` (text) - type of business
  - `pricing_tier` (text) - which tier was chosen
  - `pinned` (boolean, default false) - whether pinned to top
  - `created_at` (timestamptz, default now)
- `visitor_logs`
  - `id` (uuid, primary key)
  - `page` (text, not null) - which page was visited
  - `visited_at` (timestamptz, default now)

2. Security
- Enable RLS on both tables.
- Allow anon + authenticated full access since this is a single-tenant app with no sign-in.
*/

CREATE TABLE IF NOT EXISTS projects (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  website_link text,
  business_type text,
  pricing_tier text,
  pinned boolean NOT NULL DEFAULT false,
  created_at timestamptz DEFAULT now()
);

CREATE TABLE IF NOT EXISTS visitor_logs (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  page text NOT NULL,
  visited_at timestamptz DEFAULT now()
);

ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE visitor_logs ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "anon_select_projects" ON projects;
CREATE POLICY "anon_select_projects" ON projects FOR SELECT
  TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_insert_projects" ON projects;
CREATE POLICY "anon_insert_projects" ON projects FOR INSERT
  TO anon, authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "anon_update_projects" ON projects;
CREATE POLICY "anon_update_projects" ON projects FOR UPDATE
  TO anon, authenticated USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "anon_delete_projects" ON projects;
CREATE POLICY "anon_delete_projects" ON projects FOR DELETE
  TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_select_visitor_logs" ON visitor_logs;
CREATE POLICY "anon_select_visitor_logs" ON visitor_logs FOR SELECT
  TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "anon_insert_visitor_logs" ON visitor_logs;
CREATE POLICY "anon_insert_visitor_logs" ON visitor_logs FOR INSERT
  TO anon, authenticated WITH CHECK (true);
