-- ROLLBACK：途中で取り消すと、変更は元に戻る
BEGIN;
UPDATE accounts SET balance = balance - 100.00 WHERE name = 'Alice';
SELECT * FROM accounts;   -- トランザクション内では変わって見える
ROLLBACK;

SELECT * FROM accounts;   -- 取り消されて元の値に戻る
