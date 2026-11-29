/*users table*/

CREATE TABLE users(
user_id SERIAL PRIMARY KEY,
username VARCHAR(50) UNIQUE,
email VARCHAR(100) UNIQUE,
full_name VARCHAR(100),
created_at TIMESTAMP
);

/*posts table*/

CREATE TABLE posts(
post_id SERIAL PRIMARY KEY,
user_id int,
content TEXT,
created_at TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id)
);

/*comments table*/

CREATE TABLE comments(
comment_id SERIAL PRIMARY KEY,
post_id int,
user_id int,
comment_text TEXT,
created_at TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

/*likes table*/

CREATE TABLE likes(
like_id SERIAL PRIMARY KEY,
post_id int,
user_id int,
created_at TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (post_id) REFERENCES posts(post_id)
);

/*insert to user table*/

INSERT INTO users (username, email, full_name) VALUES
('Amos_Mwas', 'amos23@gmail.com','Amos Mwangi'),
('Annshiku', 'annwanjiku2@gmail.com', 'Ann Wanjiku'),
('Tafflove', 'tafflove25@yahoo.com', 'Taffie Muthoni'),
('FIFI@22', 'fifi22@gmail.com', 'Fiona Njeri'),
('CEE_mwangi', 'ceemwangi@yahoo.com', 'Cynthia Mwangi');

/*insert to post table*/

INSERT INTO posts (user_id, content) VALUES
(1, 'Financial security is the ultimate freedom.'),
(4, 'Mental health should be a topic of discussion in every circle.'),
(2, 'A good laugh is all one needs most times.'),
(3, 'Some subjects are overrated, i said what i said!'),
(5, 'do you think its better to have loved and lost or to never have loved at all?'),
(2, 'Religion and spirituality are different, know the difference.'),
(5, 'PROCHOICE!'),
(4, 'Love out loud!');

/*insert to comments table*/

INSERT INTO comments(post_id, user_id,comment_text) VALUES
(1, 2, 'I agree fully'),
(2, 5, 'sad how little info people have on it'),
(3, 4, 'and make sure you laugh out loud, loudly'),
(4, 2, 'LOL!'),
(5,1, 'loved and lost for sure!'),
(5, 4, 'might hurt but at least you experienced it'),
(7, 5,'autonomy over your own body is need'),
(8, 2, 'be fearless haha'),
(6, 5, 'knowing the difference would solve too many issues'),
(4, 4, 'i think they help make us adaptable');

/*insert to likes table*/

INSERT INTO likes(post_id, user_id) VALUES
(1, 5),
(5, 2),
(4, 3),
(3, 2),
(7,3), 
(7,5),
(8,2),
(2,1),
(6,4),
(8,4);

SELECT * FROM users;

SELECT * FROM posts;

SELECT * FROM comments;

SELECT * FROM posts WHERE user_id =4;

SELECT * FROM users
WHERE full_name LIKE 'A%';

SELECT COUNT (*) AS total_users
FROM users;

SELECT COUNT(*) AS total_posts
FROM posts;

SELECT COUNT(*) AS total_comments
FROM comments;

SELECT p.post_id, p.content, u.username
FROM posts p
JOIN users u ON p.user_id = u.user_id;

SELECT c.comment_id, c.comment_text, u.username
FROM comments c
JOIN users u ON c.user_id = u.user_id;

SELECT c.comment_id, c.comment_text, p.post_id, p.content AS post_content
FROM comments c
JOIN posts p ON c.post_id = p.post_id;

SELECT p.post_id, p.content, c.comment_id, c.comment_text
FROM posts p
LEFT JOIN comments c ON p.post_id = c.post_id;

SELECT p.post_id, p.content, COUNT(l.like_id) AS like_count
FROM posts p
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content;

SELECT u.username, p.post_id, p.content
FROM users u
JOIN posts p ON u.user_id = p.user_id;


UPDATE users
SET full_name = 'Jane Doe'
WHERE user_id = 1;

UPDATE posts
SET content = 'scratch that!'
WHERE post_id = 5;

DELETE FROM comments
WHERE comment_id = 10;

DELETE FROM posts
WHERE post_id = 5;


ALTER TABLE users
ADD COLUMN bio TEXT;

ALTER TABLE users
ADD COLUMN profile_picture VARCHAR(200);

ALTER TABLE users
ALTER COLUMN username TYPE VARCHAR(100);

SELECT u.username, COUNT(p.post_id) AS total_posts
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username;

SELECT p.content, u.username, COUNT(l.like_id) AS like_count
FROM posts p
JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content, u.username
ORDER BY like_count DESC
LIMIT 5;

SELECT u.user_id, u.username
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
WHERE p.post_id IS NULL;

SELECT u.username, p.content, c.comment_text
FROM posts p
JOIN users u    ON p.user_id = u.user_id
JOIN comments c ON p.post_id = c.post_id;













