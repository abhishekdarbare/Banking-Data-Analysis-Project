INSERT INTO customers VALUES
(1, 'Amit Sharma', 28, 'Male', 'Mumbai', 'Savings'),
(2, 'Neha Verma', 34, 'Female', 'Delhi', 'Current'),
(3, 'Rahul Singh', 40, 'Male', 'Pune', 'Savings'),
(4, 'Pooja Patel', 25, 'Female', 'Ahmedabad', 'Salary'),
(5, 'Karan Mehta', 45, 'Male', 'Bangalore', 'Current');

INSERT INTO accounts VALUES
(101, 1, 50000.00, 'Mumbai Branch', '2021-05-10', 'Active'),
(102, 2, 120000.00, 'Delhi Branch', '2020-08-15', 'Active'),
(103, 3, 75000.00, 'Pune Branch', '2019-11-20', 'Active'),
(104, 4, 30000.00, 'Ahmedabad Branch', '2022-01-05', 'Active'),
(105, 5, 200000.00, 'Bangalore Branch', '2018-03-12', 'Active');

INSERT INTO transactions VALUES
(1001, 101, '2024-01-01', 'Credit', 10000.00, 'UPI'),
(1002, 101, '2024-01-05', 'Debit',  2000.00, 'ATM'),
(1003, 102, '2024-01-03', 'Credit', 20000.00, 'Online'),
(1004, 102, '2024-01-06', 'Debit',  5000.00, 'Branch'),
(1005, 103, '2024-01-02', 'Debit',  3000.00, 'ATM'),
(1006, 103, '2024-01-07', 'Credit', 15000.00, 'UPI'),
(1007, 104, '2024-01-04', 'Credit',  8000.00, 'Online'),
(1008, 104, '2024-01-08', 'Debit',  1000.00, 'ATM'),
(1009, 105, '2024-01-02', 'Credit', 50000.00, 'Branch'),
(1010, 105, '2024-01-09', 'Debit', 10000.00, 'UPI');

INSERT INTO loans VALUES
(201, 1, 'Personal', 200000.00, 12.5, 'Approved'),
(202, 2, 'Home', 1500000.00, 8.5, 'Approved'),
(203, 3, 'Education', 500000.00, 9.0, 'Pending'),
(204, 5, 'Car', 600000.00, 10.0, 'Closed');
