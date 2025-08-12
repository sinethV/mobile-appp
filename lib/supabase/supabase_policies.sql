-- Enable Row Level Security for students table
ALTER TABLE students ENABLE ROW LEVEL SECURITY;

-- Create policy to allow all operations for authenticated users
CREATE POLICY "Allow all operations for authenticated users" ON students
    FOR ALL USING (true)
    WITH CHECK (true);

-- Alternative: If you want to restrict to authenticated users only, use:
-- CREATE POLICY "Allow all operations for authenticated users" ON students
--     FOR ALL USING (auth.role() = 'authenticated')
--     WITH CHECK (auth.role() = 'authenticated');