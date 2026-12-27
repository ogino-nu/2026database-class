DROP TABLE IF EXISTS accounts;

CREATE TABLE accounts (
    name     varchar(80) primary key,
    balance  dec(15,2)
);

INSERT INTO accounts VALUES ('Alice', 1000.00);
INSERT INTO accounts VALUES ('Bob', 500.00);

-- 送金（まとめて成功させる）
BEGIN;
UPDATE accounts SET balance = balance - 100.00 WHERE name = 'Alice';
UPDATE accounts SET balance = balance + 100.00 WHERE name = 'Bob';
COMMIT;

SELECT * FROM accounts;
