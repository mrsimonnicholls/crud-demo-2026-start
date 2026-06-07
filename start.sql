
-- Delete existing table if it exists

DROP TABLE IF EXISTS posts;

-- Create the posts table

CREATE TABLE posts (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Disable Row Level Security

ALTER TABLE posts DISABLE ROW LEVEL SECURITY;

-- Sample data

INSERT INTO posts (title, content)
VALUES
(
    'My First Blog Post',
    'Welcome to my blog. This is my first post.'
),
(
    'Learning Supabase',
    'Today I learned how to connect JavaScript to a database.'
),
(
    'Building a CRUD App',
    'CRUD stands for Create, Read, Update and Delete.'
),
(
    'Best Coffee in Auckland',
    'I spent the weekend exploring local cafes.'
),
(
    'Why I Like JavaScript',
    'JavaScript lets me build interactive websites.'
),
(
    'My Design Process',
    'Research, sketching, prototyping and testing.'
),
(
    'Learning Databases',
    'Databases store information in structured tables.'
),
(
    'Building My Portfolio',
    'This week I added three new projects.'
);