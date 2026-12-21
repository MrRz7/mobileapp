-- ═══════════════════════════════════════════════════════════════════════════
-- SUPABASE DATABASE SCHEMA FOR ADAPTIVE FITNESS COACH
-- ═══════════════════════════════════════════════════════════════════════════
-- 
-- Optional example for a fresh development project. The local demo does
-- not need this schema. See README.md before enabling Supabase Auth.
-- This file does not migrate existing projects or sync local fitness data.
-- ═══════════════════════════════════════════════════════════════════════════

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ═══════════════════════════════════════════════════════════════════════════
-- TABLE: user_profiles
-- Stores user profile information linked to Supabase Auth
-- ═══════════════════════════════════════════════════════════════════════════
CREATE TABLE IF NOT EXISTS user_profiles (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE UNIQUE NOT NULL,
    email TEXT NOT NULL,
    display_name TEXT,
    role TEXT DEFAULT 'free' CHECK (role IN ('free', 'premium', 'admin')),
    
    -- Physical attributes
    age INTEGER,
    gender TEXT CHECK (gender IN ('male', 'female', 'other')),
    height DECIMAL(5,2),  -- in cm
    weight DECIMAL(5,2),  -- in kg
    
    -- Fitness data
    fitness_goal TEXT CHECK (fitness_goal IN ('loseWeight', 'gainMuscle', 'maintain', 'improveEndurance')),
    activity_level TEXT CHECK (activity_level IN ('sedentary', 'light', 'moderate', 'active', 'veryActive')),
    
    -- Health metrics (calculated)
    bmi DECIMAL(4,2),
    bmr INTEGER,
    tdee INTEGER,
    daily_calorie_target INTEGER,
    
    -- Streak tracking
    current_streak INTEGER DEFAULT 0,
    longest_streak INTEGER DEFAULT 0,
    last_workout_date DATE,
    workouts_completed INTEGER DEFAULT 0,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ═══════════════════════════════════════════════════════════════════════════
-- TABLE: workout_logs
-- Stores completed workout sessions
-- ═══════════════════════════════════════════════════════════════════════════
CREATE TABLE IF NOT EXISTS workout_logs (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    
    workout_date DATE NOT NULL DEFAULT CURRENT_DATE,
    exercises_completed INTEGER DEFAULT 0,
    calories_burned INTEGER DEFAULT 0,
    duration_minutes INTEGER DEFAULT 0,
    
    -- Workout details (JSON for flexibility)
    exercises JSONB,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- ═══════════════════════════════════════════════════════════════════════════
-- TABLE: weight_logs
-- Tracks weight history for progress charts
-- ═══════════════════════════════════════════════════════════════════════════
CREATE TABLE IF NOT EXISTS weight_logs (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    
    weight DECIMAL(5,2) NOT NULL,
    logged_date DATE NOT NULL DEFAULT CURRENT_DATE,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- One weight entry per day per user
    UNIQUE(user_id, logged_date)
);

-- ═══════════════════════════════════════════════════════════════════════════
-- TABLE: nutrition_logs
-- Tracks daily nutrition intake
-- ═══════════════════════════════════════════════════════════════════════════
CREATE TABLE IF NOT EXISTS nutrition_logs (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    
    log_date DATE NOT NULL DEFAULT CURRENT_DATE,
    calories_consumed INTEGER DEFAULT 0,
    protein_grams DECIMAL(6,2) DEFAULT 0,
    carbs_grams DECIMAL(6,2) DEFAULT 0,
    fat_grams DECIMAL(6,2) DEFAULT 0,
    water_ml INTEGER DEFAULT 0,
    
    -- Meals (JSON for flexibility)
    meals JSONB,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- One nutrition log per day per user
    UNIQUE(user_id, log_date)
);

-- ═══════════════════════════════════════════════════════════════════════════
-- INDEXES for better query performance
-- ═══════════════════════════════════════════════════════════════════════════
CREATE INDEX IF NOT EXISTS idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX IF NOT EXISTS idx_workout_logs_user_id ON workout_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_workout_logs_date ON workout_logs(workout_date);
CREATE INDEX IF NOT EXISTS idx_weight_logs_user_id ON weight_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_nutrition_logs_user_id ON nutrition_logs(user_id);

-- ═══════════════════════════════════════════════════════════════════════════
-- ROW LEVEL SECURITY (RLS) - Users can only access their own data
-- ═══════════════════════════════════════════════════════════════════════════

-- Enable RLS on all tables
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE workout_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE weight_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE nutrition_logs ENABLE ROW LEVEL SECURITY;

-- Policies for user_profiles
-- Only a trusted backend can assign roles. The app inserts the identifying
-- columns and lets the database supply the default role and timestamps.
REVOKE INSERT, UPDATE ON public.user_profiles FROM PUBLIC, anon, authenticated;
GRANT SELECT ON public.user_profiles TO authenticated;
GRANT INSERT (user_id, email, display_name) ON public.user_profiles TO authenticated;
GRANT UPDATE (display_name) ON public.user_profiles TO authenticated;

CREATE POLICY "Users can view own profile" ON user_profiles
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own profile" ON user_profiles
    FOR INSERT WITH CHECK (auth.uid() = user_id AND role = 'free');

CREATE POLICY "Users can update own profile" ON user_profiles
    FOR UPDATE USING (auth.uid() = user_id);

-- Policies for workout_logs
CREATE POLICY "Users can view own workouts" ON workout_logs
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own workouts" ON workout_logs
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Policies for weight_logs
CREATE POLICY "Users can view own weight logs" ON weight_logs
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own weight logs" ON weight_logs
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own weight logs" ON weight_logs
    FOR UPDATE USING (auth.uid() = user_id);

-- Policies for nutrition_logs
CREATE POLICY "Users can view own nutrition logs" ON nutrition_logs
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own nutrition logs" ON nutrition_logs
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own nutrition logs" ON nutrition_logs
    FOR UPDATE USING (auth.uid() = user_id);

-- ═══════════════════════════════════════════════════════════════════════════
-- FUNCTION: Auto-update updated_at timestamp
-- ═══════════════════════════════════════════════════════════════════════════
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers for auto-updating timestamps
CREATE TRIGGER update_user_profiles_updated_at
    BEFORE UPDATE ON user_profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_nutrition_logs_updated_at
    BEFORE UPDATE ON nutrition_logs
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- ═══════════════════════════════════════════════════════════════════════════
-- SUCCESS! Your database is ready.
-- ═══════════════════════════════════════════════════════════════════════════
