USE HospitalBedControlDB;
GO

INSERT INTO Ward (ward_id, ward_name, bed_capacity) VALUES
(1, 'General', 3),
(2, 'ICU', 2);

INSERT INTO Admission (patient_name, ward_id, admission_status, admitted_at) VALUES
('Asha Rao', 1, 'Admitted', SYSUTCDATETIME()),
('Ben Das', 1, 'Admitted', SYSUTCDATETIME()),
('Cia Sen', 1, 'Admitted', SYSUTCDATETIME()),
('Dev Roy', 2, 'Admitted', SYSUTCDATETIME());
GO
