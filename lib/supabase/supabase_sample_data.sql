-- Helper function to insert users into auth.users table
CREATE OR REPLACE FUNCTION insert_user_to_auth(
    p_email TEXT,
    p_password TEXT
)
RETURNS UUID AS $$
DECLARE
    v_user_id UUID;
BEGIN
    INSERT INTO auth.users (
        instance_id,
        id,
        aud,
        role,
        email,
        encrypted_password,
        email_confirmed_at,
        confirmation_token,
        confirmation_sent_at,
        recovery_token,
        recovery_sent_at,
        email_change_token_new,
        email_change,
        email_change_sent_at,
        last_sign_in_at,
        raw_app_meta_data,
        raw_user_meta_data,
        is_sso_user,
        updated_at,
        created_at
    ) VALUES (
        '00000000-0000-0000-0000-000000000000', -- instance_id (default for local Supabase)
        gen_random_uuid(), -- id
        'authenticated', -- aud
        'authenticated', -- role
        p_email, -- email
        crypt(p_password, gen_salt('bf')), -- encrypted_password
        NOW(), -- email_confirmed_at
        '', -- confirmation_token
        NOW(), -- confirmation_sent_at
        '', -- recovery_token
        NOW(), -- recovery_sent_at
        '', -- email_change_token_new
        '', -- email_change
        NOW(), -- email_change_sent_at
        NOW(), -- last_sign_in_at
        '{"provider": "email"}', -- raw_app_meta_data
        '{}', -- raw_user_meta_data
        FALSE, -- is_sso_user
        NOW(), -- updated_at
        NOW() -- created_at
    )
    RETURNING id INTO v_user_id;

    RETURN v_user_id;
END;
$$ LANGUAGE plpgsql;

-- Insert users into auth.users
SELECT insert_user_to_auth('john.doe@example.com', 'password123');
SELECT insert_user_to_auth('jane.smith@example.com', 'securepass');
SELECT insert_user_to_auth('sok.chan@example.com', 'khmerpass');
SELECT insert_user_to_auth('srey.leak@example.com', 'cambodia');

-- Insert sample data into students table
INSERT INTO students (khmer_name, latin_name, gender, dob, address, tel) VALUES
('ចាន់ សុខ', 'Chan Sok', 'male', '2005-03-15', 'Phnom Penh, Cambodia', '012345678'),
('លី សុខា', 'Ly Sokha', 'female', '2006-07-22', 'Siem Reap, Cambodia', '098765432'),
('វណ្ណ ដារ៉ា', 'Vann Dara', 'male', '2004-11-01', 'Battambang, Cambodia', '077112233'),
('សុខ ស្រីលក្ខណ៍', 'Sok Sreyleak', 'female', '2007-01-30', 'Kampong Cham, Cambodia', '088445566'),
('គឹម សុខុម', 'Kim Sokhom', 'male', '2003-09-10', 'Prey Veng, Cambodia', '092998877'),
('នី សុខុម', 'Ny Sokhom', 'female', '2008-05-05', 'Takeo, Cambodia', '010123456'),
('សេង វណ្ណៈ', 'Seng Vannak', 'male', '2005-02-18', 'Kandal, Cambodia', '011987654'),
('រ័ត្ន ស្រីនាង', 'Rath Sreynang', 'female', '2006-10-25', 'Kampot, Cambodia', '069112233'),
('ឈុន សុខា', 'Chhun Sokha', 'male', '2004-04-12', 'Koh Kong, Cambodia', '097445566'),
('ម៉ៅ ស្រីពេជ្រ', 'Mao Sreypich', 'female', '2007-08-08', 'Kep, Cambodia', '086778899');

-- Clean up the helper function after use (optional, but good practice if not needed elsewhere)
DROP FUNCTION IF EXISTS insert_user_to_auth(TEXT, TEXT);