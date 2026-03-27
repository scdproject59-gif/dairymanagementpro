-- Disable RLS on public tables
ALTER TABLE IF EXISTS public.animals DISABLE ROW LEVEL SECURITY;
ALTER TABLE IF EXISTS public.milking_records DISABLE ROW LEVEL SECURITY;

-- Ensure the images bucket exists and is public
INSERT INTO storage.buckets (id, name, public) 
VALUES ('images', 'images', true)
ON CONFLICT (id) DO UPDATE SET public = true;

-- Drop any existing policies on the images bucket to avoid conflicts
DROP POLICY IF EXISTS "Public Access" ON storage.objects;
DROP POLICY IF EXISTS "Users can upload images" ON storage.objects;
DROP POLICY IF EXISTS "Anyone can read images" ON storage.objects;
DROP POLICY IF EXISTS "Give full access to all users" ON storage.objects;
DROP POLICY IF EXISTS "Allow public uploads" ON storage.objects;

-- Create an unrestricted policy for all operations (Select, Insert, Update, Delete) on the images bucket
CREATE POLICY "Public Access" 
ON storage.objects FOR ALL 
USING ( bucket_id = 'images' )
WITH CHECK ( bucket_id = 'images' );
