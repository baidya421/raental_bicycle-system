-- BikeShare Pro Database Schema

CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Password VARCHAR(255) NOT NULL,
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Updated_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Bicycle (
    BicycleID INT AUTO_INCREMENT PRIMARY KEY,
    Model VARCHAR(100) NOT NULL,
    Availability_Status ENUM('Available', 'Rented', 'Maintenance', 'Stolen') DEFAULT 'Available',
    Current_Location VARCHAR(100),
    Hourly_Rate DECIMAL(10,2) DEFAULT 5.00,
    Battery_Level INT DEFAULT NULL, -- For electric bikes
    Last_Maintenance DATE,
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Updated_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE Rental (
    Rental_ID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    BicycleID INT,
    Start_Time DATETIME,
    End_Time DATETIME NULL,
    Payment_Status ENUM('Paid', 'Unpaid') DEFAULT 'Unpaid',
    Total_Cost DECIMAL(10,2),
    Created_At TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (BicycleID) REFERENCES Bicycle(BicycleID)
);

CREATE TABLE Maintenance (
    Maintenance_ID INT AUTO_INCREMENT PRIMARY KEY,
    BicycleID INT,
    Service_Date DATE,
    Service_Type VARCHAR(100),
    Cost DECIMAL(10,2),
    Description TEXT,
    Technician_Name VARCHAR(100),
    FOREIGN KEY (BicycleID) REFERENCES Bicycle(BicycleID)
);

CREATE TABLE Theft_Report (
    Report_ID INT AUTO_INCREMENT PRIMARY KEY,
    BicycleID INT,
    UserID INT,
    Suspect_ID INT NULL,
    Report_Date DATE,
    Status ENUM('Solved', 'Unsolved') DEFAULT 'Unsolved',
    Description TEXT,
    Police_Report_Number VARCHAR(50),
    FOREIGN KEY (BicycleID) REFERENCES Bicycle(BicycleID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID),
    FOREIGN KEY (Suspect_ID) REFERENCES Users(UserID)
);
