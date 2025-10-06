-- Create the database
CREATE DATABASE ClinicBookingSystem;
USE ClinicBookingSystem;

-- Table: Patients
CREATE TABLE Patients (
    patientID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    dateOfBirth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- Table: Doctors
CREATE TABLE Doctors (
    doctorID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE
);

-- Table: Appointments
CREATE TABLE Appointments (
    appointmentID INT AUTO_INCREMENT PRIMARY KEY,
    patientID INT NOT NULL,
    doctorID INT NOT NULL,
    appointmentDate DATETIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patientID) REFERENCES Patients(patientID),
    FOREIGN KEY (doctorID) REFERENCES Doctors(doctorID)
);

-- Table: Treatments
CREATE TABLE Treatments (
    treatmentID INT AUTO_INCREMENT PRIMARY KEY,
    treatmentName VARCHAR(100) NOT NULL,
    description TEXT
);

-- Table: Appointment_Treatments (Many-to-Many)
CREATE TABLE Appointment_Treatments (
    appointmentID INT NOT NULL,
    treatmentID INT NOT NULL,
    PRIMARY KEY (appointmentID, treatmentID),
    FOREIGN KEY (appointmentID) REFERENCES Appointments(appointmentID),
    FOREIGN KEY (treatmentID) REFERENCES Treatments(treatmentID)
);

-- Table: Billing
CREATE TABLE Billing (
    billID INT AUTO_INCREMENT PRIMARY KEY,
    appointmentID INT UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paymentStatus ENUM('Pending', 'Paid') DEFAULT 'Pending',
    FOREIGN KEY (appointmentID) REFERENCES Appointments(appointmentID)
);
