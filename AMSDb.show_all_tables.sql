SELECT * FROM AuditCoverageTypes;
DELETE FROM AuditCoverageTypes WHERE Id = 21;

SELECT Id FROM AuditType;
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'AuditCoverageTypes';


ALTER TABLE AuditCoverageTypes
ADD CoverageType NVARCHAR(100) NULL;

SET IDENTITY_INSERT AuditCoverageTypes ON;
INSERT INTO AuditCoverageTypes (
    ContributesToGCE,
    EntitySectorId,
    CreatedById,
    CreatedOn,
    LastModifiedById,
    LastModifiedOn,
    Id,
    AuditTypeId,
    CoverageType
) VALUES (
    0,                                   -- ContributesToGCE (bit/int)
    NULL,                                -- EntitySectorId (uniqueidentifier, use NULL or a GUID)
    1,                                   -- CreatedById (int)
    GETDATE(),                           -- CreatedOn (datetime)
    1,                                   -- LastModifiedById (int)
    GETDATE(),                           -- LastModifiedOn (datetime)
    12,                                -- Id (int, unique)
    2,                                   -- AuditTypeId (int, must exist in AuditType)
    '2'                                  -- CoverageType (nvarchar, e.g. '1' for a type)
);
SET IDENTITY_INSERT AuditCoverageTypes OFF;




SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';