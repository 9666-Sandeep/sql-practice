CREATE TABLE expenses (
  id       INTEGER PRIMARY KEY,
  spent_on TEXT NOT NULL,
  item     TEXT NOT NULL,
  category TEXT NOT NULL,
  amount   INTEGER NOT NULL,
  paid_by  TEXT
);

INSERT INTO expenses (id, spent_on, item, category, amount, paid_by)
VALUES (1, '2026-10-01', 'House rent', 'Rent', 9000, 'UPI');
SELECT * FROM expenses;

INSERT INTO expenses (id, spent_on, item, category, amount, paid_by)
VALUES (2, '2026-10-02', 'Vegetables', 'Food', 340, 'Cash'),
       (3, '2026-10-03', 'Bus pass', 'Travel', 600, 'UPI'),
       (4, '2026-10-05', 'Electricity bill', 'Bills', 780, 'UPI'),
       (5, '2026-10-08', 'Lunch with friends', 'Food', 450, 'UPI'),
       (6, '2026-10-11', 'Movie ticket', 'Fun', 250, 'UPI'),
       (7, '2026-10-14', 'Mobile recharge', 'Bills', 299, 'UPI'),
       (8, '2026-10-18', 'Shirt', 'Shopping', 1200, 'Card'),
       (9, '2026-10-22', 'Groceries', 'Food', 1850, 'Card'),
       (10, '2026-10-27', 'Doctor visit', 'Health', 500, 'Cash'),
       (11, '2026-11-01', 'House rent', 'Rent', 9000, 'UPI'),
       (12, '2026-11-02', 'Vegetables', 'Food', 310, 'Cash'),
       (13, '2026-11-04', 'Auto to station', 'Travel', 120, 'Cash'),
       (14, '2026-11-05', 'Electricity bill', 'Bills', 820, 'UPI'),
       (15, '2026-11-07', 'Train ticket', 'Travel', 940, 'UPI'),
       (16, '2026-11-09', 'Dinner outside', 'Food', 680, 'UPI'),
       (17, '2026-11-12', 'Shoes', 'Shopping', 2400, 'Card'),
       (18, '2026-11-14', 'Mobile recharge', 'Bills', 299, 'UPI'),
       (19, '2026-11-15', 'Medicines', 'Health', 260, 'Cash'),
       (20, '2026-11-16', 'Groceries', 'Food', 1920, 'Card');
SELECT COUNT(*) FROM expenses;

-- Step 4: count the rows (expect 20)
SELECT COUNT(*) FROM expenses;

-- Step 5: only food (expect 6 rows)
SELECT spent_on, item, amount
FROM expenses
WHERE category = 'Food';

-- Step 6: big spends, biggest first (expect 6 rows)
SELECT spent_on, item, amount
FROM expenses
WHERE amount > 1000
ORDER BY amount DESC, spent_on;

-- Step 7: food paid in cash (expect 2 rows)
SELECT spent_on, item, amount
FROM expenses
WHERE category = 'Food'
  AND paid_by = 'Cash';

-- Step 8: November, fun and shopping (expect 1 row)
SELECT spent_on, item, category, amount
FROM expenses
WHERE spent_on BETWEEN '2026-11-01' AND '2026-11-30'
  AND category IN ('Fun', 'Shopping');

-- Step 9: top 5 without rent (expect 5 rows)
SELECT item, category, amount
FROM expenses
WHERE category <> 'Rent'
ORDER BY amount DESC
LIMIT 5;

-- Step 10: the totals
SELECT COUNT(*) AS spends,
       SUM(amount) AS total,
       MIN(amount) AS smallest,
       MAX(amount) AS biggest
FROM expenses;

-- Step 11: total for each category
SELECT category,
       COUNT(*) AS spends,
       SUM(amount) AS total
FROM expenses
GROUP BY category
ORDER BY total DESC;

-- Step 12: total for each month
SELECT SUBSTR(spent_on, 1, 7) AS month,
       SUM(amount) AS total
FROM expenses
GROUP BY month
ORDER BY month;

-- Step 13: month and category
SELECT SUBSTR(spent_on, 1, 7) AS month,
       category,
       SUM(amount) AS total
FROM expenses
WHERE category IN ('Food', 'Travel')
GROUP BY month, category
ORDER BY month, category;

-- Step 14: categories above 2000
SELECT category, SUM(amount) AS total
FROM expenses
GROUP BY category
HAVING SUM(amount) > 2000
ORDER BY total DESC;

-- Step 15: percent for each category
SELECT category,
       SUM(amount) AS total,
       ROUND(100.0 * SUM(amount) / (SELECT SUM(amount) FROM expenses), 1) AS percent
FROM expenses
GROUP BY category
ORDER BY total DESC;

-- Step 16a: look before you change
SELECT * FROM expenses WHERE id = 17;

-- Step 16b: change it
UPDATE expenses
SET amount = 2240
WHERE id = 17;

-- Step 17a: a wrong row, added on purpose
INSERT INTO expenses (id, spent_on, item, category, amount, paid_by)
VALUES (21, '2026-11-14', 'Mobile recharge', 'Bills', 299, 'UPI');

-- Step 17b: find the double rows
SELECT * FROM expenses
WHERE item = 'Mobile recharge' AND spent_on = '2026-11-14';

-- Step 17c: remove the wrong one
DELETE FROM expenses
WHERE id = 21;

-- Step 18: final check
SELECT COUNT(*) AS spends, SUM(amount) AS total
FROM expenses;

