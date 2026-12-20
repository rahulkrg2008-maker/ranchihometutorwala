-- =========================================================
-- RANCHI HOMETUTOR WALA - DEMO TUTOR + STUDENT (for testing)
-- =========================================================
-- Run AFTER supabase_schema.sql, supabase_hardening.sql and supabase_portal_migration.sql.
-- Safe to run more than once. Creates one verified demo tutor, one demo student
-- (already enrolled and assigned to that tutor) and ready-to-use portal logins.
--
--   Tutor login   : ID  RHT-DEMO1   password  Demo@1234     (/tutor)
--   Student login : ID  HWDEMO1     password  Demo@1234     (/student)
--
-- IMPORTANT: change guardian_mobile below to YOUR OWN WhatsApp number to test the
-- "Send to Parent on WhatsApp" button. Delete the demo rows before real launch (see bottom).

INSERT INTO public.tutors (id, full_name, dob, gender, phone, email, highest_qualification, college,
  subjects, classes, teaching_experience, teaching_area, teaching_mode, availability,
  aadhaar_verified, status, is_hidden)
VALUES ('RHT-DEMO1', 'Demo Tutor', '1998-01-01', 'Male', '9000000001', 'demo.tutor@ranchihometutor.com',
  'M.Sc (Mathematics)', 'Demo College, Ranchi', '["Mathematics","Science"]'::jsonb, '["Class 6","Class 7","Class 8","Class 9","Class 10"]'::jsonb,
  '3 years', 'Ranchi', 'Student Home', 'Evenings', TRUE, 'Approved', TRUE)
ON CONFLICT (id) DO UPDATE SET status = 'Approved', aadhaar_verified = TRUE, is_hidden = TRUE;

INSERT INTO public.tuition_requirements (id, req_code, parent_name, student_name, phone, classes, subjects, area,
  classes_per_week, time_from, time_to, preferred_tutor, status, assigned_tutor_id, assigned_tutor_name)
VALUES ('HWDEMO1', 'HWDEMO1', 'Demo Parent', 'Demo Student', '9000000002', '["Class 8"]'::jsonb, '["Mathematics","Science"]'::jsonb,
  'Ranchi', 5, '05:00 PM', '06:00 PM', 'No Preference', 'Tuition Started', 'RHT-DEMO1', 'Demo Tutor')
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.student_profiles (id, req_code, student_name, guardian_name, guardian_email, guardian_mobile,
  class_board, subjects, area, assigned_tutor_id, scheduled_timing, enrolled, classes_started, portal_registration_enabled, status)
VALUES ('HWDEMO1', 'HWDEMO1', 'Demo Student', 'Demo Parent', 'demo.student@ranchihometutor.com', '9000000002',
  'Class 8 - CBSE', '["Mathematics","Science"]'::jsonb, 'Ranchi', 'RHT-DEMO1', '05:00 PM - 06:00 PM', TRUE, TRUE, TRUE, 'ACTIVE')
ON CONFLICT (id) DO UPDATE SET assigned_tutor_id = 'RHT-DEMO1', enrolled = TRUE, classes_started = TRUE,
  portal_registration_enabled = TRUE, status = 'ACTIVE';

INSERT INTO public.tutor_student_assignments (tutor_id, student_id, active, assigned_by)
SELECT 'RHT-DEMO1', 'HWDEMO1', TRUE, 'demo-seed'
WHERE NOT EXISTS (SELECT 1 FROM public.tutor_student_assignments WHERE student_id = 'HWDEMO1' AND active = TRUE);

INSERT INTO public.portal_accounts (role, linked_id, email, phone, password_hash, status)
VALUES ('TUTOR', 'RHT-DEMO1', 'demo.tutor@ranchihometutor.com', '9000000001', 'scrypt$94ced437469123e86b656b5ee2560de3$0674a8986dea01206b5320c2e98258ab553438901691cabc6c9acef98340a9eee07ca58c4e43001d3d3a929d2aa45e951a5ab01b5770554e461bc6e6708c2c41', 'APPROVED')
ON CONFLICT (role, linked_id) DO UPDATE SET status = 'APPROVED', password_hash = EXCLUDED.password_hash, failed_login_attempts = 0, locked_until = NULL;

INSERT INTO public.portal_accounts (role, linked_id, email, phone, password_hash, status)
VALUES ('STUDENT', 'HWDEMO1', 'demo.student@ranchihometutor.com', '9000000002', 'scrypt$fc669a237a31c6ce28399115e5d7b9bc$70b2d4fb207239d325d31f5a66cc2bc594858f481e2348a700d0e688bd4d13ff85c280c72ae9f0e1b082073961aab73ed150583f5c22c84b50f407d23ea7cfa4', 'APPROVED')
ON CONFLICT (role, linked_id) DO UPDATE SET status = 'APPROVED', password_hash = EXCLUDED.password_hash, failed_login_attempts = 0, locked_until = NULL;

-- ---------------------------------------------------------
-- To REMOVE the demo data before launch, run:
--   DELETE FROM public.portal_accounts WHERE linked_id IN ('RHT-DEMO1','HWDEMO1');
--   DELETE FROM public.tutor_student_assignments WHERE student_id = 'HWDEMO1';
--   DELETE FROM public.attendance_records WHERE student_id = 'HWDEMO1';
--   DELETE FROM public.student_profiles WHERE id = 'HWDEMO1';
--   DELETE FROM public.tuition_requirements WHERE id = 'HWDEMO1';
--   DELETE FROM public.tutors WHERE id = 'RHT-DEMO1';
-- ---------------------------------------------------------
