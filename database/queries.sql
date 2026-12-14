-- QUERY 1:
-- How many documents were created by each user?
-- JOIN connects users to their documents.
-- LEFT JOIN includes users even if they have no documents.

SELECT
    u.id,
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users AS u
LEFT JOIN documents AS d
    ON u.id = d.author_id
GROUP BY
    u.id,
    u.full_name
ORDER BY total_documents DESC;


-- QUERY 2:
-- How many documents belong to each category?
-- JOIN connects categories to their documents.

SELECT
    c.id,
    c.name AS category_name,
    COUNT(d.id) AS total_documents
FROM categories AS c
LEFT JOIN documents AS d
    ON c.id = d.category_id
GROUP BY
    c.id,
    c.name
ORDER BY total_documents DESC;


-- QUERY 3:
-- Which five tags are used most frequently?
-- JOIN connects tags to the document_tags junction table.

SELECT
    t.name AS tag_name,
    COUNT(dt.document_id) AS times_used
FROM tags AS t
INNER JOIN document_tags AS dt
    ON t.id = dt.tag_id
GROUP BY
    t.id,
    t.name
ORDER BY times_used DESC
LIMIT 5;


-- QUERY 4:
-- Which users have created more than three documents?
-- HAVING filters groups after COUNT() is calculated.

SELECT
    u.id,
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users AS u
INNER JOIN documents AS d
    ON u.id = d.author_id
GROUP BY
    u.id,
    u.full_name
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;


-- QUERY 5:
-- How many documents are associated with each tag?
-- Also show the titles of the associated documents.
-- LEFT JOIN includes tags that have not been used.

SELECT
    t.id,
    t.name AS tag_name,
    COUNT(d.id) AS total_documents,
    COALESCE(
        STRING_AGG(d.title, ', ' ORDER BY d.title),
        'No documents assigned'
    ) AS document_titles
FROM tags AS t
LEFT JOIN document_tags AS dt
    ON t.id = dt.tag_id
LEFT JOIN documents AS d
    ON dt.document_id = d.id
GROUP BY
    t.id,
    t.name
ORDER BY total_documents DESC, t.name;