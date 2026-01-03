-- =========================
-- USERS (ADMIN & STUDENT)
-- =========================
INSERT INTO users (name, email, password, role) VALUES
(
  'Admin LMS',
  'admin@lms.com',
  '$2b$10$xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx',
  'admin'
),
(
  'Student One',
  'student@lms.com',
  '$2b$10$yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy',
  'student'
);

-- =========================
-- COURSES
-- =========================
INSERT INTO courses (title, description) VALUES
(
  'JavaScript Fundamentals',
  'Learn basic JavaScript concepts such as variables, functions, and arrays.'
),
(
  'React for Beginners',
  'Introduction to React components, props, and state.'
);

-- =========================
-- LESSONS
-- =========================
INSERT INTO lessons (course_id, title, content) VALUES
(1, 'Introduction to JavaScript', 'What is JavaScript and how it works'),
(1, 'Variables and Data Types', 'Understanding var, let, const'),
(2, 'Introduction to React', 'What is React and why use it'),
(2, 'Components and Props', 'Building reusable components');

-- =========================
-- ENROLLMENTS
-- =========================
INSERT INTO enrollments (user_id, course_id) VALUES
(2, 1),
(2, 2);

-- =========================
-- PROGRESS
-- =========================
INSERT INTO progress (user_id, lesson_id, completed, completed_at) VALUES
(2, 1, true, CURRENT_TIMESTAMP),
(2, 2, false, NULL);
