-- CYBERSENTINEL - SPRINT 1
-- DATABASE: CyberSentinelDB
-- STEP 1: CREATE DATABASE
CREATE DATABASE IF NOT EXISTS CyberSentinelDB;
USE CyberSentinelDB;
-- STEP 2: CREATE ALL SIX TABLES


-- TABLE 1: CLIENT

CREATE TABLE Client (
    ClientID INT PRIMARY KEY AUTO_INCREMENT,
    CompanyName VARCHAR(100) NOT NULL
);


-- TABLE 2: ANALYST

CREATE TABLE Analyst (
    AnalystID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);


-- TABLE 3: CORRELATION RULE

CREATE TABLE CorrelationRule (
    RuleID INT PRIMARY KEY AUTO_INCREMENT,
    RuleName VARCHAR(100) NOT NULL,
    PatternDescription VARCHAR(300),
    WindowSeconds INT NOT NULL,
    Active BOOLEAN DEFAULT TRUE,

    CONSTRAINT chk_window_seconds
    CHECK (WindowSeconds > 0)
);


-- TABLE 4: LOG SOURCE

CREATE TABLE LogSource (
    SourceID INT PRIMARY KEY AUTO_INCREMENT,
    ClientID INT NOT NULL,
    SourceName VARCHAR(100) NOT NULL,
    SourceType VARCHAR(30) NOT NULL,
    Status VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT fk_logsource_client
    FOREIGN KEY (ClientID)
    REFERENCES Client(ClientID),

    CONSTRAINT chk_source_status
    CHECK (Status IN ('Active', 'Offline', 'Suppressed'))
);


-- TABLE 5: SECURITY EVENT

CREATE TABLE SecurityEvent (
    EventID BIGINT PRIMARY KEY AUTO_INCREMENT,
    SourceID INT NOT NULL,
    EventType VARCHAR(50) NOT NULL,
    Severity VARCHAR(20) NOT NULL,
    RawMessage VARCHAR(500),
    OccurredAt DATETIME(6) NOT NULL,

    CONSTRAINT fk_event_source
    FOREIGN KEY (SourceID)
    REFERENCES LogSource(SourceID),

    CONSTRAINT chk_event_severity
    CHECK (Severity IN ('Low', 'Medium', 'High', 'Critical'))
);


-- INDEX FOR SECURITY EVENTS

CREATE INDEX idx_source_occurred
ON SecurityEvent(SourceID, OccurredAt);


-- TABLE 6: INCIDENT

CREATE TABLE Incident (
    IncidentID INT PRIMARY KEY AUTO_INCREMENT,
    ClientID INT NOT NULL,
    RuleID INT NOT NULL,
    Severity VARCHAR(20) NOT NULL,
    RaisedAt DATETIME(6) NOT NULL,
    Status VARCHAR(20) DEFAULT 'Open',
    AssignedAnalystID INT,

    CONSTRAINT fk_incident_client
    FOREIGN KEY (ClientID)
    REFERENCES Client(ClientID),

    CONSTRAINT fk_incident_rule
    FOREIGN KEY (RuleID)
    REFERENCES CorrelationRule(RuleID),

    CONSTRAINT fk_incident_analyst
    FOREIGN KEY (AssignedAnalystID)
    REFERENCES Analyst(AnalystID),

    CONSTRAINT chk_incident_severity
    CHECK (Severity IN ('Low', 'Medium', 'High', 'Critical')),

    CONSTRAINT chk_incident_status
    CHECK (Status IN ('Open', 'Closed'))
);

-- STEP 3: INSERT SAMPLE DATA
-- CLIENT: 10 RECORDS

INSERT INTO Client (CompanyName) VALUES
('Apex Technologies'),
('BlueSky Solutions'),
('CyberCore Systems'),
('Delta Networks'),
('Eagle Security'),
('FutureTech'),
('Global Systems'),
('Horizon Ltd'),
('Innovate IT'),
('Jupiter Technologies');


-- ANALYST: 10 RECORDS

INSERT INTO Analyst (FirstName, LastName, Email) VALUES
('Arun', 'Kumar', 'arun@cybersentinel.com'),
('Priya', 'Sharma', 'priya@cybersentinel.com'),
('Rahul', 'Verma', 'rahul@cybersentinel.com'),
('Divya', 'Ravi', 'divya@cybersentinel.com'),
('Kiran', 'Raj', 'kiran@cybersentinel.com'),
('Meena', 'Devi', 'meena@cybersentinel.com'),
('Vijay', 'Kumar', 'vijay@cybersentinel.com'),
('Anitha', 'S', 'anitha@cybersentinel.com'),
('Sanjay', 'R', 'sanjay@cybersentinel.com'),
('Kavya', 'M', 'kavya@cybersentinel.com');


-- CORRELATION RULE: 10 RECORDS

INSERT INTO CorrelationRule
(RuleName, PatternDescription, WindowSeconds, Active)
VALUES
('Multiple Failed Logins', 'Repeated login failures', 60, TRUE),
('Brute Force Attack', 'Many failed login attempts', 120, TRUE),
('Suspicious Login', 'Login from unusual location', 60, TRUE),
('Malware Detection', 'Malware activity detected', 300, TRUE),
('Privilege Escalation', 'Unauthorized privilege change', 120, TRUE),
('Port Scanning', 'Repeated port scanning activity', 90, TRUE),
('Data Exfiltration', 'Unusual outbound data transfer', 300, TRUE),
('Firewall Attack', 'Repeated firewall blocks', 60, TRUE),
('Account Compromise', 'Suspicious account activity', 180, TRUE),
('Server Intrusion', 'Unauthorized server access', 120, TRUE);


-- LOG SOURCE: 10 RECORDS

INSERT INTO LogSource
(ClientID, SourceName, SourceType, Status)
VALUES
(1, 'Apex Firewall', 'Firewall', DEFAULT),
(2, 'BlueSky Server', 'Server', DEFAULT),
(3, 'CyberCore Endpoint', 'Endpoint', DEFAULT),
(4, 'Delta Firewall', 'Firewall', DEFAULT),
(5, 'Eagle Server', 'Server', DEFAULT),
(6, 'FutureTech Endpoint', 'Endpoint', DEFAULT),
(7, 'Global Firewall', 'Firewall', DEFAULT),
(8, 'Horizon Server', 'Server', DEFAULT),
(9, 'Innovate Endpoint', 'Endpoint', DEFAULT),
(10, 'Jupiter Firewall', 'Firewall', DEFAULT);


-- SECURITY EVENT: 200 RECORDS

INSERT INTO SecurityEvent
(SourceID, EventType, Severity, RawMessage, OccurredAt)

WITH RECURSIVE EventNumbers AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM EventNumbers
    WHERE n < 200
)

SELECT
    ((n - 1) MOD 10) + 1,

    CASE
        WHEN n MOD 4 = 0 THEN 'Failed Login'
        WHEN n MOD 4 = 1 THEN 'Successful Login'
        WHEN n MOD 4 = 2 THEN 'Port Scan'
        ELSE 'Firewall Alert'
    END,

    CASE
        WHEN n MOD 4 = 0 THEN 'High'
        WHEN n MOD 4 = 1 THEN 'Low'
        WHEN n MOD 4 = 2 THEN 'Medium'
        ELSE 'Critical'
    END,

    CONCAT('Sample security event number ', n),

    TIMESTAMPADD(SECOND, -n, NOW(6))

FROM EventNumbers;


-- INCIDENT: 10 RECORDS

INSERT INTO Incident
(ClientID, RuleID, Severity, RaisedAt, Status, AssignedAnalystID)
VALUES
(1, 1, 'High', NOW(6), DEFAULT, 1),
(2, 2, 'Critical', NOW(6), 'Open', 2),
(3, 3, 'Medium', NOW(6), 'Closed', 3),
(4, 4, 'High', NOW(6), 'Open', 4),
(5, 5, 'Critical', NOW(6), 'Open', 5),
(6, 6, 'Low', NOW(6), 'Closed', 6),
(7, 7, 'High', NOW(6), 'Open', 7),
(8, 8, 'Medium', NOW(6), 'Open', 8),
(9, 9, 'Critical', NOW(6), 'Open', 9),
(10, 10, 'High', NOW(6), 'Closed', 10);

-- STEP 4: VERIFY RECORD COUNTS

SELECT 'Client' AS TableName, COUNT(*) AS TotalRecords
FROM Client

UNION ALL

SELECT 'LogSource', COUNT(*) FROM LogSource

UNION ALL

SELECT 'Analyst', COUNT(*) FROM Analyst

UNION ALL

SELECT 'CorrelationRule', COUNT(*) FROM CorrelationRule

UNION ALL

SELECT 'SecurityEvent', COUNT(*) FROM SecurityEvent

UNION ALL

SELECT 'Incident', COUNT(*) FROM Incident;


-- STEP 5: VERIFY FOREIGN KEY RELATIONSHIPS

-- CLIENT AND LOG SOURCE

SELECT
    c.ClientID,
    c.CompanyName,
    l.SourceName,
    l.SourceType,
    l.Status
FROM Client c
JOIN LogSource l
ON c.ClientID = l.ClientID;


-- SECURITY EVENTS AND LOG SOURCES

SELECT
    e.EventID,
    l.SourceName,
    e.EventType,
    e.Severity,
    e.OccurredAt
FROM SecurityEvent e
JOIN LogSource l
ON e.SourceID = l.SourceID
LIMIT 20;


-- INCIDENTS, CLIENTS, RULES AND ANALYSTS

SELECT
    i.IncidentID,
    c.CompanyName,
    r.RuleName,
    i.Severity,
    i.Status,
    a.FirstName,
    a.LastName
FROM Incident i

JOIN Client c
ON i.ClientID = c.ClientID

JOIN CorrelationRule r
ON i.RuleID = r.RuleID

LEFT JOIN Analyst a
ON i.AssignedAnalystID = a.AnalystID;


-- STEP 6: VERIFY INDEX

SHOW INDEX FROM SecurityEvent;

-- STEP 7: VERIFY DEFAULT VALUES

SELECT * FROM LogSource;

SELECT * FROM CorrelationRule;

SELECT * FROM Incident;



