CREATE DATABASE IF NOT EXISTS mynewsmitra;
USE mynewsmitra;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    category_id INT,
    author VARCHAR(100) NOT NULL,
    image VARCHAR(255),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
        ON DELETE SET NULL
);

INSERT IGNORE INTO categories (name) VALUES
('Politics'),
('Sports'),
('Technology'),
('Entertainment');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'Technology Trends in 2024',
       (SELECT id FROM categories WHERE name = 'Technology'),
       'My News Mitra Team', '',
       'Technology continues to evolve rapidly with advances in cloud computing, automation, and connected software. Organizations are adopting modern digital tools to make everyday services faster and more reliable.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'Technology Trends in 2024');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'New AI Tools to Know',
       (SELECT id FROM categories WHERE name = 'Technology'),
       'My News Mitra Team', '',
       'Artificial Intelligence tools are helping students, writers, and developers work more efficiently. From summarizing research to assisting with coding and data analysis, modern AI applications continue to grow.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'New AI Tools to Know');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'Future of Smart Devices',
       (SELECT id FROM categories WHERE name = 'Technology'),
       'My News Mitra Team', '',
       'Smart devices are becoming more energy efficient and tightly integrated into daily life. Wearables, smart home appliances, and mobile hardware now offer seamless connectivity and improved user privacy.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'Future of Smart Devices');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'New Public Infrastructure Policy Announced',
       (SELECT id FROM categories WHERE name = 'Politics'),
       'My News Mitra Team', '',
       'Government officials unveiled a new public infrastructure plan aimed at improving urban transport, clean water access, and digital connectivity across regional towns over the next five years.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'New Public Infrastructure Policy Announced');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'National Cricket Team Prepares for Upcoming Series',
       (SELECT id FROM categories WHERE name = 'Sports'),
       'My News Mitra Team', '',
       'Players completed an intensive training camp ahead of the upcoming international series. Coaches emphasized fitness, fielding consistency, and strong teamwork for the opening match.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'National Cricket Team Prepares for Upcoming Series');

INSERT INTO articles (title, category_id, author, image, content)
SELECT 'Annual Film Festival Highlights Independent Cinema',
       (SELECT id FROM categories WHERE name = 'Entertainment'),
       'My News Mitra Team', '',
       'This year''s film festival showcased creative works from emerging directors and screenwriters. Audiences praised the diverse storytelling, regional music scores, and documentary features.'
WHERE NOT EXISTS (SELECT 1 FROM articles WHERE title = 'Annual Film Festival Highlights Independent Cinema');
