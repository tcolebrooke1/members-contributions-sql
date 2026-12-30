-- Run the setup once in a fresh Oracle schema.
CREATE TABLE members (
    member_id NUMBER PRIMARY KEY,
    member_name VARCHAR2(50) NOT NULL
);

CREATE TABLE contributions (
    contribution_id NUMBER PRIMARY KEY,
    member_id NUMBER NOT NULL REFERENCES members(member_id),
    amount NUMBER(8, 2) NOT NULL
);

-- Sample members and contributions
INSERT INTO members (member_id, member_name) VALUES (1, 'Maya Rolle');
INSERT INTO members (member_id, member_name) VALUES (2, 'Evan Moss');
INSERT INTO members (member_id, member_name) VALUES (3, 'Nia Bain');

INSERT INTO contributions (contribution_id, member_id, amount) VALUES (101, 1, 50.00);
INSERT INTO contributions (contribution_id, member_id, amount) VALUES (102, 2, 40.00);
INSERT INTO contributions (contribution_id, member_id, amount) VALUES (103, 1, 75.50);

COMMIT;

-- 1. List all contributions for member 1.
SELECT *
FROM contributions
WHERE member_id = 1
ORDER BY contribution_id;

-- 2. Count the contributions for member 1.
SELECT COUNT(*) AS contribution_count
FROM contributions
WHERE member_id = 1;

-- 3. Show every member, including those with no contributions yet.
SELECT m.member_name, c.contribution_id, c.amount
FROM members m
LEFT JOIN contributions c ON m.member_id = c.member_id
ORDER BY m.member_id, c.contribution_id;
