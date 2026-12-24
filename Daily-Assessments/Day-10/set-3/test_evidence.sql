USE HospitalBedControlDB;
GO

BEGIN TRY
    INSERT INTO Admission (patient_name, ward_id, admission_status, admitted_at)
    VALUES
        ('Ena Paul', 1, 'Admitted', SYSUTCDATETIME()),
        ('Farah Ali', 1, 'Admitted', SYSUTCDATETIME());
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS insert_result;
END CATCH;

SELECT ward_id, COUNT(*) AS occupied_beds
FROM Admission
WHERE admission_status = 'Admitted'
GROUP BY ward_id;

SELECT audit_id, admission_id, action_type, patient_name, ward_id
FROM AdmissionAudit
ORDER BY audit_id;

UPDATE Admission
SET admission_status = 'Discharged'
WHERE admission_id = 1;

DELETE FROM Admission
WHERE admission_id = 2;

SELECT audit_id, admission_id, action_type, patient_name, ward_id
FROM AdmissionAudit
ORDER BY audit_id;
GO
