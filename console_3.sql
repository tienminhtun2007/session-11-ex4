CREATE TABLE accounts (
                          account_id SERIAL PRIMARY KEY,
                          customer_name VARCHAR(100),
                          balance NUMERIC(12,2)
);

CREATE TABLE transactions (
                              trans_id SERIAL PRIMARY KEY,
                              account_id INT REFERENCES accounts(account_id),
                              amount NUMERIC(12,2),
                              trans_type VARCHAR(20),
                              created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO accounts (customer_name, balance) VALUES
                                                  ('Nguyen Van A', 5000000),
                                                  ('Tran Thi B', 3000000);

ALTER TABLE accounts ADD CONSTRAINT check_balance CHECK(balance >= 0);

BEGIN;


UPDATE accounts
SET balance = balance - 1000000
WHERE account_id = 1;

INSERT INTO transactions(account_id, amount, trans_type) VALUES (1,1000000,'WITHDRAW');

COMMIT;
ROLLBACK;
SELECT balance FROM accounts
WHERE account_id = 1;
SELECT * FROM transactions;

BEGIN;

UPDATE accounts
SET balance = balance - 1000000
WHERE account_id = 1;
INSERT INTO transactions(account_id, amount, trans_type) VALUES (10,1000000,'WITHDRAW');
COMMIT;
ROLLBACK;
