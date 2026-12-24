IF DB_ID('HospitalBedControlDB') IS NULL
    CREATE DATABASE HospitalBedControlDB;
GO

USE HospitalBedControlDB;
GO

CREATE TABLE Ward (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100) NOT NULL,
    bed_capacity INT NOT NULL CHECK (bed_capacity >= 0)
);

CREATE TABLE Admission (
    admission_id INT IDENTITY(1, 1) PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    ward_id INT NOT NULL,
    admission_status VARCHAR(20) NOT NULL,
    admitted_at DATETIME2 NOT NULL,
    CONSTRAINT FK_Admission_Ward FOREIGN KEY (ward_id) REFERENCES Ward(ward_id)
);

CREATE TABLE AdmissionAudit (
    audit_id INT IDENTITY(1, 1) PRIMARY KEY,
    admission_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    patient_name VARCHAR(100) NOT NULL,
    ward_id INT NOT NULL,
    admission_status VARCHAR(20) NOT NULL,
    changed_at DATETIME2 NOT NULL
);
GO
