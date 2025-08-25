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
/*
CREATE TABLE StandardDays (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    EntityType INT NOT NULL,      -- e.g., 1 = Board, 2 = Ministry, etc. (from your frontend enum)
    EntityId INT NOT NULL,        -- ID of the referenced entity (if applicable)
    Duration INT NOT NULL,        -- Standard duration in days
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE(),
    UpdatedAt DATETIME NOT NULL DEFAULT GETDATE()
);*/

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'StandardDays';


    SELECT * FROM StandardDays;


INSERT INTO StandardDays (EntityType, Duration)
VALUES (1, 10, 30);

INSERT INTO StandardDays (EntityType, Duration)
VALUES (2, 5, 45);

INSERT INTO StandardDays (EntityType, Duration)
VALUES (1, 12, 20);

INSERT INTO StandardDays (EntityType, Duration)
VALUES (4, 13, 10);

INSERT INTO StandardDays (EntityType, Duration)
VALUES (9, 13, 10);


ALTER TABLE StandardDays DROP COLUMN EntityId;