USE InsurancePremiumDB;
GO

CREATE TABLE PolicyStatusLog (
    log_id INT IDENTITY(1, 1) PRIMARY KEY,
    policy_id INT NOT NULL,
    old_status VARCHAR(20) NOT NULL,
    new_status VARCHAR(20) NOT NULL,
    log_date DATETIME2 NOT NULL
);
GO

DECLARE @PolicyId INT;
DECLARE @OldStatus VARCHAR(20);

DECLARE policy_cursor CURSOR LOCAL FAST_FORWARD FOR
    SELECT policy_id, policy_status
    FROM Policy
    WHERE premium_amount = 0;

OPEN policy_cursor;
FETCH NEXT FROM policy_cursor INTO @PolicyId, @OldStatus;

WHILE @@FETCH_STATUS = 0
BEGIN
    UPDATE Policy
    SET policy_status = 'Lapsed'
    WHERE policy_id = @PolicyId;

    INSERT INTO PolicyStatusLog
        (policy_id, old_status, new_status, log_date)
    VALUES
        (@PolicyId, @OldStatus, 'Lapsed', SYSUTCDATETIME());

    FETCH NEXT FROM policy_cursor INTO @PolicyId, @OldStatus;
END;

CLOSE policy_cursor;
DEALLOCATE policy_cursor;

INSERT INTO PolicyStatusLog
    (policy_id, old_status, new_status, log_date)
SELECT
    policy_id,
    policy_status,
    'Lapsed',
    SYSUTCDATETIME()
FROM Policy
WHERE premium_amount = 0
  AND policy_status <> 'Lapsed';

UPDATE Policy
SET policy_status = 'Lapsed'
WHERE premium_amount = 0
  AND policy_status <> 'Lapsed';

SELECT * FROM PolicyStatusLog;
GO
