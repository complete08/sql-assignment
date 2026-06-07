
CREATE TABLE Product (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    StockPrice DECIMAL(18,2) NOT NULL,
    UnitPrice DECIMAL(18,2) NOT NULL
);


CREATE TABLE Sales (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    SaleDate DATE NOT NULL,
    TotalAmount DECIMAL(18,2) NOT NULL
);


CREATE TABLE SalesItem (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    SaleID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    LineTotal DECIMAL(18,2) NOT NULL,
    FOREIGN KEY (SaleID) REFERENCES Sales(ID),
    FOREIGN KEY (ProductID) REFERENCES Product(ID)
);

INSERT INTO Product (Name, StockPrice, UnitPrice) VALUES
('Laptop', 500.00, 650.00),
('Smartphone', 300.00, 450.00),
('Tablet', 200.00, 280.00),
('Headphones', 50.00, 80.00),
('Keyboard', 20.00, 35.00),
('Mouse', 15.00, 25.00),
('Monitor', 150.00, 220.00),
('Printer', 100.00, 150.00),
('Router', 40.00, 60.00),
('External HDD', 70.00, 100.00);

INSERT INTO Sales (SaleDate, TotalAmount) VALUES
('2026-06-01', 1300.00),
('2026-06-02', 450.00),
('2026-06-03', 280.00),
('2026-06-04', 160.00),
('2026-06-05', 60.00),
('2026-06-06', 220.00),
('2026-06-07', 150.00),
('2026-06-08', 100.00),
('2026-06-09', 60.00),
('2026-06-10', 200.00);

INSERT INTO SalesItem (SaleID, ProductID, Quantity, LineTotal) VALUES
(1, 1, 2, 1300.00),   
(2, 2, 1, 450.00),    
(3, 3, 1, 280.00),    
(4, 4, 2, 160.00),    
(5, 5, 2, 60.00),     
(6, 7, 1, 220.00),    
(7, 8, 1, 150.00),    
(8, 9, 2, 100.00),   
(9, 6, 2, 60.00),     
(10, 10, 2, 200.00);  