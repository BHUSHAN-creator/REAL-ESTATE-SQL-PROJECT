CREATE DATABASE RealEstateDB;
USE RealEstateDB;

CREATE TABLE Agent(
    Agent_ID INT PRIMARY KEY,
    Agent_Name VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(50),
    Commission_Percentage DECIMAL(5,2)
);

INSERT INTO Agent VALUES
(101,'Rahul Patil','9876543210','rahul@gmail.com',2.5),
(102,'Amit Sharma','9876543211','amit@gmail.com',3.0),
(103,'Sneha Joshi','9876543212','sneha@gmail.com',2.0),
(104,'Kiran More','9876543213','kiran@gmail.com',2.5),
(105,'Pooja Deshmukh','9876543214','pooja@gmail.com',2.2),
(106,'Rakesh Singh','9876543215','rakesh@gmail.com',3.1),
(107,'Neha Jain','9876543216','neha@gmail.com',2.8),
(108,'Vikas Gupta','9876543217','vikas@gmail.com',2.4),
(109,'Ajay Kumar','9876543218','ajay@gmail.com',2.9),
(110,'Sonal Patil','9876543219','sonal@gmail.com',2.3);

CREATE TABLE Buyer(
    Buyer_ID INT PRIMARY KEY,
    Buyer_Name VARCHAR(50),
    Phone VARCHAR(15),
    City VARCHAR(30)
);

INSERT INTO Buyer VALUES
(201,'Bhushan Bhoi','9876500001','Pune'),
(202,'Rohan Gupta','9876500002','Mumbai'),
(203,'Priya Singh','9876500003','Nashik'),
(204,'Akash Patil','9876500004','Pune'),
(205,'Sakshi Jain','9876500005','Nagpur'),
(206,'Omkar More','9876500006','Kolhapur'),
(207,'Pallavi Joshi','9876500007','Mumbai'),
(208,'Yash Desai','9876500008','Pune'),
(209,'Anjali Sharma','9876500009','Nashik'),
(210,'Kunal Verma','9876500010','Thane');

CREATE TABLE Property_Type(
    Type_ID INT PRIMARY KEY,
    Type_Name VARCHAR(30)
);

INSERT INTO Property_Type VALUES
(1,'Apartment'),
(2,'Villa'),
(3,'Commercial'),
(4,'Plot'),
(5,'Farm House');


CREATE TABLE Property(
    Property_ID INT PRIMARY KEY,
    Property_Name VARCHAR(50),
    Location VARCHAR(50),
    Price DECIMAL(12,2),
    Type_ID INT,
    Agent_ID INT,
    
    FOREIGN KEY(Type_ID)
    REFERENCES Property_Type(Type_ID),

    FOREIGN KEY(Agent_ID)
    REFERENCES Agent(Agent_ID)
);


INSERT INTO Property VALUES
(301,'Green Residency','Pune',5500000,1,101),
(302,'Sky Villa','Mumbai',15000000,2,102),
(303,'Business Hub','Pune',25000000,3,103),
(304,'Sunshine Apartment','Nagpur',4500000,1,104),
(305,'Royal Villa','Nashik',12000000,2,105),
(306,'Tech Park','Mumbai',30000000,3,106),
(307,'Dream Plot','Pune',3500000,4,107),
(308,'Nature Farm','Satara',8500000,5,108),
(309,'Elite Residency','Thane',6500000,1,109),
(310,'Luxury Villa','Pune',18000000,2,110),
(311,'Commercial Plaza','Nagpur',27000000,3,101),
(312,'Future Plot','Kolhapur',4000000,4,102),
(313,'Green Farm House','Nashik',9500000,5,103),
(314,'City Apartment','Mumbai',7000000,1,104),
(315,'Mega Mall Space','Pune',35000000,3,105);


CREATE TABLE Booking(
    Booking_ID INT PRIMARY KEY,
    Buyer_ID INT,
    Property_ID INT,
    Booking_Date DATE,

    FOREIGN KEY(Buyer_ID)
    REFERENCES Buyer(Buyer_ID),

    FOREIGN KEY(Property_ID)
    REFERENCES Property(Property_ID)
);

INSERT INTO Booking VALUES
(401,201,301,'2025-05-01'),
(402,202,302,'2025-05-05'),
(403,203,303,'2025-05-10'),
(404,204,304,'2025-05-04'),
(405,205,305,'2025-05-05'),
(406,206,306,'2025-05-06'),
(407,207,307,'2025-05-07'),
(408,208,308,'2025-05-08'),
(409,209,309,'2025-05-09'),
(410,210,310,'2025-05-10'),
(411,201,311,'2025-05-11'),
(412,202,312,'2025-05-12');


CREATE TABLE Payment(
    Payment_ID INT PRIMARY KEY,
    Booking_ID INT,
    Amount DECIMAL(12,2),
    Payment_Date DATE,

    FOREIGN KEY(Booking_ID)
    REFERENCES Booking(Booking_ID)
);

INSERT INTO Payment VALUES
(501,401,500000,'2025-05-02'),
(502,402,1000000,'2025-05-06'),
(503,403,2000000,'2025-05-11'),
(504,404,400000,'2025-05-04'),
(505,405,900000,'2025-05-05'),
(506,406,2500000,'2025-05-06'),
(507,407,300000,'2025-05-07'),
(508,408,700000,'2025-05-08'),
(509,409,600000,'2025-05-09'),
(510,410,1500000,'2025-05-10'),
(511,411,2200000,'2025-05-11'),
(512,412,450000,'2025-05-12');



commit;












show tables;


-- Property Table (Price Column)-- 

UPDATE Property SET Price = 55000.00 WHERE Property_ID = 301;
UPDATE Property SET Price = 95000.00 WHERE Property_ID = 302;
UPDATE Property SET Price = 85000.00 WHERE Property_ID = 303;
UPDATE Property SET Price = 50000.00 WHERE Property_ID = 304;
UPDATE Property SET Price = 75000.00 WHERE Property_ID = 305;
UPDATE Property SET Price = 100000.00 WHERE Property_ID = 306;
UPDATE Property SET Price = 60000.00 WHERE Property_ID = 307;
UPDATE Property SET Price = 80000.00 WHERE Property_ID = 308;
UPDATE Property SET Price = 65000.00 WHERE Property_ID = 309;
UPDATE Property SET Price = 98000.00 WHERE Property_ID = 310;
UPDATE Property SET Price = 92000.00 WHERE Property_ID = 311;
UPDATE Property SET Price = 58000.00 WHERE Property_ID = 312;
UPDATE Property SET Price = 87000.00 WHERE Property_ID = 313;
UPDATE Property SET Price = 70000.00 WHERE Property_ID = 314;
UPDATE Property SET Price = 99000.00 WHERE Property_ID = 315;

commit;
-- Payment Table (Amount Column)-- 

UPDATE Payment SET Amount = 50000.00 WHERE Payment_ID = 501;
UPDATE Payment SET Amount = 100000.00 WHERE Payment_ID = 502;
UPDATE Payment SET Amount = 95000.00 WHERE Payment_ID = 503;
UPDATE Payment SET Amount = 55000.00 WHERE Payment_ID = 504;
UPDATE Payment SET Amount = 85000.00 WHERE Payment_ID = 505;
UPDATE Payment SET Amount = 98000.00 WHERE Payment_ID = 506;
UPDATE Payment SET Amount = 60000.00 WHERE Payment_ID = 507;
UPDATE Payment SET Amount = 75000.00 WHERE Payment_ID = 508;
UPDATE Payment SET Amount = 65000.00 WHERE Payment_ID = 509;
UPDATE Payment SET Amount = 90000.00 WHERE Payment_ID = 510;
UPDATE Payment SET Amount = 99000.00 WHERE Payment_ID = 511;
UPDATE Payment SET Amount = 70000.00 WHERE Payment_ID = 512;

commit;

FROM Property;

SELECT *
FR