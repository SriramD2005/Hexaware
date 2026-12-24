USE HospitalBedControlDB;
GO

CREATE OR ALTER TRIGGER dbo.trg_Admission_Capacity
ON dbo.Admission
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM dbo.Ward w WITH (UPDLOCK, HOLDLOCK)
        JOIN (
            SELECT DISTINCT ward_id
            FROM inserted
            WHERE admission_status = 'Admitted'
        ) i ON i.ward_id = w.ward_id
        JOIN (
            SELECT ward_id, COUNT(*) AS occupied_beds
            FROM dbo.Admission
            WHERE admission_status = 'Admitted'
            GROUP BY ward_id
        ) a ON a.ward_id = w.ward_id
        WHERE a.occupied_beds > w.bed_capacity
    )
        THROW 53101, 'Admission rejected: ward bed capacity is full.', 1;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_Admission_Audit
ON dbo.Admission
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.AdmissionAudit
        (admission_id, action_type, patient_name, ward_id, admission_status, changed_at)
    SELECT
        d.admission_id,
        CASE WHEN i.admission_id IS NULL THEN 'DELETE' ELSE 'UPDATE_OLD' END,
        d.patient_name,
        d.ward_id,
        d.admission_status,
        SYSUTCDATETIME()
    FROM deleted d
    LEFT JOIN inserted i ON i.admission_id = d.admission_id;

    INSERT INTO dbo.AdmissionAudit
        (admission_id, action_type, patient_name, ward_id, admission_status, changed_at)
    SELECT
        i.admission_id,
        CASE WHEN d.admission_id IS NULL THEN 'INSERT' ELSE 'UPDATE_NEW' END,
        i.patient_name,
        i.ward_id,
        i.admission_status,
        SYSUTCDATETIME()
    FROM inserted i
    LEFT JOIN deleted d ON d.admission_id = i.admission_id;
END;
GO

CREATE OR ALTER TRIGGER dbo.trg_AdmissionAudit_Protect
ON dbo.AdmissionAudit
INSTEAD OF UPDATE, DELETE
AS
BEGIN
    THROW 53102, 'Admission audit rows cannot be changed or deleted.', 1;
END;
GO
