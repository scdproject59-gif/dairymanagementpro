-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create Animals Table
CREATE TABLE public.animals (
    id TEXT PRIMARY KEY DEFAULT uuid_generate_v4()::text,
    "tagNumber" TEXT NOT NULL,
    name TEXT,
    category TEXT NOT NULL,
    status TEXT NOT NULL,
    farm TEXT NOT NULL,
    "inseminationDate" TIMESTAMP WITH TIME ZONE,
    "semenName" TEXT,
    "expectedCalvingDate" TIMESTAMP WITH TIME ZONE,
    "calvingDate" TIMESTAMP WITH TIME ZONE,
    remarks TEXT,
    medications TEXT,
    "lastUpdated" TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    "motherId" TEXT,
    "calvesIds" JSONB,
    image TEXT,
    images JSONB,
    history JSONB,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE
);

-- Note: App uses upsert with `onConflict: 'id'` for animals

-- Create Milking Records Table
CREATE TABLE public.milking_records (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    animal_id TEXT REFERENCES public.animals(id) ON DELETE CASCADE,
    tag_number TEXT NOT NULL,
    date DATE NOT NULL,
    morning_milk NUMERIC DEFAULT 0,
    evening_milk NUMERIC DEFAULT 0,
    total_milk NUMERIC GENERATED ALWAYS AS (morning_milk + evening_milk) STORED,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(animal_id, date)
);

-- Enable RLS (Optional but recommended)
-- ALTER TABLE public.animals ENABLE ROW LEVEL SECURITY;
-- ALTER TABLE public.milking_records ENABLE ROW LEVEL SECURITY;

-- Storage Bucket for Images (If needed, based on some tests in codebase)
INSERT INTO storage.buckets (id, name, public) 
VALUES ('images', 'images', true)
ON CONFLICT (id) DO NOTHING;

-- Storage Policy allowing authenticated users to upload and read
-- CREATE POLICY "Users can upload images" ON storage.objects FOR INSERT TO authenticated WITH CHECK (bucket_id = 'images');
-- CREATE POLICY "Anyone can read images" ON storage.objects FOR SELECT TO public USING (bucket_id = 'images');
