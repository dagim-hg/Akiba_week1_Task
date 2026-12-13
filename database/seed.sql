
-- 1. INSERT USERS
-- These are the people who create support documents.

INSERT INTO users (full_name, email, password_hash)
VALUES
('Sarah Johnson', 'sarah@example.com', 'hashed_password_001'),
('David Smith', 'david@example.com', 'hashed_password_002'),
('Grace Williams', 'grace@example.com', 'hashed_password_003'),
('Michael Brown', 'michael@example.com', 'hashed_password_004'),
('Emily Davis', 'emily@example.com', 'hashed_password_005');


-- 2. INSERT CATEGORIES
-- These are the main groups for organizing documents.

INSERT INTO categories (name, slug, description)
VALUES
('Python Programming', 'python-programming',
 'Guides and tutorials about Python programming.'),

('Django Development', 'django-development',
 'Documentation about building web applications with Django.'),

('Databases', 'databases',
 'Guides about database design and database management.'),

('API Development', 'api-development',
 'Documentation about building and using APIs.'),

('Software Engineering', 'software-engineering',
 'Best practices for software development and testing.');


-- 3. INSERT TAGS
-- These are keywords used to describe documents.

INSERT INTO tags (name, slug)
VALUES
('Python', 'python'),
('Django', 'django'),
('PostgreSQL', 'postgresql'),
('Database Design', 'database-design'),
('REST API', 'rest-api'),
('Authentication', 'authentication'),
('Testing', 'testing'),
('Beginner', 'beginner'),
('Advanced', 'advanced'),
('Security', 'security'),
('Git', 'git'),
('Deployment', 'deployment');


-- 4. INSERT DOCUMENTS
-- Each document belongs to a user and a category.
-- author_id refers to users.id.
-- category_id refers to categories.id.

INSERT INTO documents
(title, slug, summary, content, status, author_id, category_id, published_at)
VALUES

(
 'Python Basics for Beginners',
 'python-basics-for-beginners',
 'An introduction to Python programming.',
 'Learn Python variables, data types, conditions, loops, and functions. This guide helps beginners understand the foundations of Python.',
 'published', 1, 1, CURRENT_TIMESTAMP
),

(
 'Understanding Python Data Types',
 'understanding-python-data-types',
 'Learn about common Python data types.',
 'Python provides data types such as strings, integers, floats, booleans, lists, tuples, dictionaries, and sets.',
 'published', 2, 1, CURRENT_TIMESTAMP
),

(
 'Working with Python Functions',
 'working-with-python-functions',
 'Learn how to create and use functions.',
 'Functions help organize reusable code. Learn how to define functions, pass arguments, return values, and use default parameters.',
 'published', 3, 1, CURRENT_TIMESTAMP
),

(
 'Python Exception Handling',
 'python-exception-handling',
 'Learn how to handle errors in Python.',
 'Use try, except, else, and finally blocks to handle errors and make your Python applications more reliable.',
 'published', 1, 1, CURRENT_TIMESTAMP
),

(
 'Introduction to Django',
 'introduction-to-django',
 'An introduction to the Django web framework.',
 'Django is a Python web framework that helps developers build secure and maintainable web applications.',
 'published', 2, 2, CURRENT_TIMESTAMP
),

(
 'Understanding Django Models',
 'understanding-django-models',
 'Learn how Django models work.',
 'Django models define the structure of application data and allow developers to interact with databases using the ORM.',
 'published', 3, 2, CURRENT_TIMESTAMP
),

(
 'Django Views and URL Routing',
 'django-views-and-url-routing',
 'Learn how requests reach Django views.',
 'Django URL patterns connect incoming requests to views. Views process requests and return responses.',
 'published', 4, 2, CURRENT_TIMESTAMP
),

(
 'Django User Authentication',
 'django-user-authentication',
 'Learn how to manage user authentication in Django.',
 'Django includes authentication features for user accounts, login, logout, password management, and permissions.',
 'published', 1, 2, CURRENT_TIMESTAMP
),

(
 'PostgreSQL Database Basics',
 'postgresql-database-basics',
 'An introduction to PostgreSQL.',
 'PostgreSQL is a relational database system. Learn about databases, tables, rows, columns, and SQL queries.',
 'published', 2, 3, CURRENT_TIMESTAMP
),

(
 'Creating Tables in PostgreSQL',
 'creating-tables-in-postgresql',
 'Learn how to create database tables.',
 'Use CREATE TABLE statements to define columns, data types, primary keys, and constraints in PostgreSQL.',
 'published', 3, 3, CURRENT_TIMESTAMP
),

(
 'Understanding Primary and Foreign Keys',
 'understanding-primary-and-foreign-keys',
 'Learn how primary and foreign keys connect tables.',
 'Primary keys uniquely identify records. Foreign keys connect records between related tables and help maintain referential integrity.',
 'published', 4, 3, CURRENT_TIMESTAMP
),

(
 'Database Normalization and 3NF',
 'database-normalization-and-3nf',
 'Learn how database normalization reduces duplication.',
 'Database normalization organizes data into related tables. Third Normal Form helps reduce unnecessary duplication and dependencies.',
 'published', 5, 3, CURRENT_TIMESTAMP
),

(
 'Introduction to REST APIs',
 'introduction-to-rest-apis',
 'Learn the basics of REST API development.',
 'REST APIs allow applications to communicate using HTTP methods such as GET, POST, PUT, PATCH, and DELETE.',
 'published', 1, 4, CURRENT_TIMESTAMP
),

(
 'Understanding HTTP Status Codes',
 'understanding-http-status-codes',
 'Learn what common HTTP status codes mean.',
 'HTTP status codes describe the result of a request. Examples include 200 for success, 404 for not found, and 500 for server errors.',
 'published', 2, 4, CURRENT_TIMESTAMP
),

(
 'Building API Authentication',
 'building-api-authentication',
 'Learn how APIs verify user identity.',
 'API authentication helps protect resources by checking the identity of users or applications making requests.',
 'published', 3, 4, CURRENT_TIMESTAMP
),

(
 'API Request and Response Validation',
 'api-request-and-response-validation',
 'Learn how to validate API data.',
 'Validate incoming request data and return consistent responses so that API clients can use your application reliably.',
 'draft', 4, 4, NULL
),

(
 'Introduction to Software Testing',
 'introduction-to-software-testing',
 'Learn why software testing is important.',
 'Software testing helps identify defects and check whether an application behaves as expected.',
 'published', 5, 5, CURRENT_TIMESTAMP
),

(
 'Writing Python Unit Tests',
 'writing-python-unit-tests',
 'Learn how to test Python functions.',
 'Python unit tests check individual pieces of code. Learn how to write tests and use assertions to verify results.',
 'published', 1, 5, CURRENT_TIMESTAMP
),

(
 'Using Git for Version Control',
 'using-git-for-version-control',
 'Learn how Git tracks code changes.',
 'Git helps developers track changes, create branches, commit work, and collaborate on software projects.',
 'published', 2, 5, CURRENT_TIMESTAMP
),

(
 'Preparing an Application for Deployment',
 'preparing-an-application-for-deployment',
 'Learn basic application deployment practices.',
 'Prepare an application for deployment by configuring environment variables, checking dependencies, and reviewing security settings.',
 'draft', 3, 5, NULL
);


-- 5. INSERT DOCUMENT-TAG RELATIONSHIPS
-- Connect each document to its relevant tags.
-- document_id refers to documents.id.
-- tag_id refers to tags.id.

INSERT INTO document_tags (document_id, tag_id)
VALUES
-- Document 1: Python Basics for Beginners
(1, 1),
(1, 8),

-- Document 2: Understanding Python Data Types
(2, 1),
(2, 8),

-- Document 3: Working with Python Functions
(3, 1),
(3, 9),

-- Document 4: Python Exception Handling
(4, 1),
(4, 7),

-- Document 5: Introduction to Django
(5, 1),
(5, 2),
(5, 8),

-- Document 6: Understanding Django Models
(6, 2),
(6, 3),
(6, 4),

-- Document 7: Django Views and URL Routing
(7, 2),
(7, 5),

-- Document 8: Django User Authentication
(8, 2),
(8, 6),
(8, 10),

-- Document 9: PostgreSQL Database Basics
(9, 3),
(9, 8),

-- Document 10: Creating Tables in PostgreSQL
(10, 3),
(10, 4),

-- Document 11: Understanding Primary and Foreign Keys
(11, 3),
(11, 4),

-- Document 12: Database Normalization and 3NF
(12, 3),
(12, 4),
(12, 9),

-- Document 13: Introduction to REST APIs
(13, 5),
(13, 8),

-- Document 14: Understanding HTTP Status Codes
(14, 5),

-- Document 15: Building API Authentication
(15, 5),
(15, 6),
(15, 10),

-- Document 16: API Request and Response Validation
(16, 5),
(16, 7),

-- Document 17: Introduction to Software Testing
(17, 7),
(17, 8),

-- Document 18: Writing Python Unit Tests
(18, 1),
(18, 7),

-- Document 19: Using Git for Version Control
(19, 11),

-- Document 20: Preparing an Application for Deployment
(20, 10),
(20, 12);
