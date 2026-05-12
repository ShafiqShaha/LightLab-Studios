CREATE DATABASE lightlab_db;
USE lightlab_db;
-- =========================================
-- USERS TABLE
-- =========================================
CREATE TABLE USERS (
                       UserID INT AUTO_INCREMENT PRIMARY KEY,
                       FirstName VARCHAR(50) NOT NULL,
                       LastName VARCHAR(50) NOT NULL,
                       Username VARCHAR(50) UNIQUE NOT NULL,
                       Email VARCHAR(100) UNIQUE NOT NULL,
                       Password VARCHAR(255) NOT NULL,
                       PhoneNumber VARCHAR(20),
                       Role ENUM(
        'ADMIN',
        'STAFF',
        'CUSTOMER'
    ) NOT NULL,
                       AccountStatus ENUM(
        'ACTIVE',
        'DISABLED'
    ) DEFAULT 'ACTIVE',

                       CreatedAt TIMESTAMP
                           DEFAULT CURRENT_TIMESTAMP
);
-- =========================================
-- PHOTO PACKAGE TABLE
-- =========================================
CREATE TABLE PHOTO_PACKAGE (
                               PackageID INT AUTO_INCREMENT PRIMARY KEY,
                               PackageName VARCHAR(100) NOT NULL,
                               PackagePrice DECIMAL(10,2) NOT NULL,
                               CoverageTime VARCHAR(50),
                               PackageDescription TEXT,
                               PackageStatus ENUM(
        'AVAILABLE',
        'UNAVAILABLE'
    ) DEFAULT 'AVAILABLE'
);
-- =========================================
-- PRODUCT TABLE
-- =========================================
CREATE TABLE PRODUCT (
                         ProductID INT AUTO_INCREMENT PRIMARY KEY,
                         ProductName VARCHAR(100) NOT NULL,
                         ProductPrice DECIMAL(10,2) NOT NULL,
                         ProductDescription TEXT,
                         ProductStatus ENUM(
        'AVAILABLE',
        'UNAVAILABLE'
    ) DEFAULT 'AVAILABLE'
);
-- =========================================
-- BOOKING TABLE
-- =========================================
CREATE TABLE BOOKING (
                         BookingID INT AUTO_INCREMENT PRIMARY KEY,
                         CustomerID INT NOT NULL,
                         StaffID INT,
                         PackageID INT NOT NULL,
                         ContactName VARCHAR(100) NOT NULL,
                         ContactPhone VARCHAR(20) NOT NULL,
                         ContactEmail VARCHAR(100) NOT NULL,
                         BookingDate TIMESTAMP
                             DEFAULT CURRENT_TIMESTAMP,
                         EventDate DATE NOT NULL,
                         EventTime TIME,
                         EventAddress VARCHAR(255),
                         AdditionalDetails TEXT,
                         TotalPrice DECIMAL(10,2)
                             DEFAULT 0.00,
                         BookingStatus ENUM(
        'PENDING',
        'CONFIRMED',
        'COMPLETED',
        'CANCELLED'
    ) DEFAULT 'PENDING',
                         FOREIGN KEY (CustomerID)
                             REFERENCES USERS(UserID),
                         FOREIGN KEY (StaffID)
                             REFERENCES USERS(UserID),
                         FOREIGN KEY (PackageID)
                             REFERENCES PHOTO_PACKAGE(PackageID)
);
-- =========================================
-- BOOKING PRODUCT TABLE
-- =========================================
CREATE TABLE BOOKING_PRODUCT (
                                 BookingID INT,
                                 ProductID INT,
                                 Quantity INT DEFAULT 1,
                                 PRIMARY KEY (
                                              BookingID,
                                              ProductID
                                     ),
                                 FOREIGN KEY (BookingID)
                                     REFERENCES BOOKING(BookingID)
                                     ON DELETE CASCADE,
                                 FOREIGN KEY (ProductID)
                                     REFERENCES PRODUCT(ProductID)
                                     ON DELETE CASCADE
);

-- =========================================
-- PAYMENT TABLE
-- =========================================
CREATE TABLE PAYMENT (
                         PaymentID INT AUTO_INCREMENT PRIMARY KEY,
                         BookingID INT NOT NULL,
                         PaymentAmount DECIMAL(10,2) NOT NULL,
                         PaymentMethod ENUM(
        'CASH',
        'BANK_TRANSFER',
        'ONLINE_PAYMENT'
    ) DEFAULT 'ONLINE_PAYMENT',
                         PaymentStatus ENUM(
        'PENDING',
        'PAID',
        'FAILED'
    ) DEFAULT 'PENDING',
                         PaymentDate TIMESTAMP
                             DEFAULT CURRENT_TIMESTAMP,
                         FOREIGN KEY (BookingID)
                             REFERENCES BOOKING(BookingID)
                             ON DELETE CASCADE
);


