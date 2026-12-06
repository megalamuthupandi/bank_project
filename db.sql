CREATE DATABASE bank_db;
USE bank_db;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    account_no BIGINT UNIQUE,
    aadhaar_no CHAR(12) UNIQUE,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    password VARCHAR(255),
    balance DECIMAL(10,2) DEFAULT 0.0
);

CREATE TABLE transactions (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    type ENUM('Deposit','Withdraw'),
    amount DECIMAL(10,2),
    txn_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

SHOW TABLES;




describe users;
describe transactions;


select * from users;
select* from transactions;


select * from transactions where user_id=1;

-- Step 1: Delete all transactions of user_id = 1
DELETE FROM transactions WHERE user_id = 1;

-- Step 2: Now delete the user
DELETE FROM users WHERE  name = 1;


