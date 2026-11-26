-- LLM-Based Smart IT Support Ticket Management System

------=================================================

-- No.	Table name	    Columns	    Table type
-- 1	DEPARTMENTS	       4	    Dimension
-- 2	EMPLOYEES	       7	    Dimension
-- 3	SUPPORT_TEAMS	   5	    Dimension
-- 4	SUPPORT_AGENTS	   6	    Dimension
-- 5	KNOWLEDGE_BASE	   7	    Reference
-- 6	TICKETS	           16	    Main Fact Table
-- 7	TICKET_HISTORY	   7	    Event / Transaction table

-- 	    Total	                52

-- ===================================================

------1 DEPARTMENTS TABLE
-- Dimension table
-- Stores company departments such as IT, HR, Finance, Sales and Marketing.


CREATE TABLE DEPARTMENTS (
DEPT_ID NUMBER(4) PRIMARY KEY,
DEPT_NAME VARCHAR(50) NOT NULL,
DEPT_DESC VARCHAR(200),
TIMESTAMP DEFAULT SYSTIMESTAMP

 CONSTRAINT PK_DEPARTMENTS PRIMARY KEY (DEPT_ID),
 CONSTRAINT UQ_DEPT_NAME UNIQUE (DEPT_NAME)
);
--------------------------------------------
-- INSERT INTO DEPARTMENTS VALUES ();
INSERT INTO DEPARTMENTS VALUES
(101, 'IT', 'Information Technology Department', DEFAULT);

INSERT INTO DEPARTMENTS VALUES
(102, 'HR', 'Human Resources Department', DEFAULT);

INSERT INTO DEPARTMENTS VALUES
(103, 'FINANCE', 'Finance and Accounts Department', DEFAULT);

INSERT INTO DEPARTMENTS VALUES
(104, 'SALES', 'Sales and Business Development Department', DEFAULT);

INSERT INTO DEPARTMENTS VALUES
(105, 'MARKETING', 'Marketing Department', DEFAULT);

INSERT INTO DEPARTMENTS VALUES
(106, 'ADMIN', 'Administration Department', DEFAULT);

------------------------------------------
------2 EMPLOYEES TABLE
-- Dimension table
-- Stores employees who submit tickets.

CREATE TABLE EMPLOYEES (
    EMP_ID       NUMBER(6),
    EMP_NAME     VARCHAR2(100) NOT NULL,
    EMAIL        VARCHAR2(120) NOT NULL,
    DEPT_ID     NUMBER(4) NOT NULL,
    LOCATION     VARCHAR2(50),
    JOIN_DATE   DATE DEFAULT SYSDATE,
    EMP_STATUS  VARCHAR2(15) DEFAULT 'ACTIVE',

    CONSTRAINT PK_EMPLOYEES PRIMARY KEY (EMP_ID),
    CONSTRAINT UQ_EMP_EMAIL UNIQUE (EMAIL),

    CONSTRAINT FK_EMP_DEPT
        FOREIGN KEY (DEPT_ID)
        REFERENCES DEPARTMENTS(DEPT_ID),

    CONSTRAINT CK_EMP_STATUS
        CHECK (EMP_STATUS IN ('ACTIVE', 'INACTIVE'))
);


INSERT INTO EMPLOYEES VALUES
(1001, 'Arun Kumar', 'arun@company.com', 101, 'Chennai', DATE '2024-01-15', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1002, 'Priya Sharma', 'priya@company.com', 102, 'Bangalore', DATE '2023-06-10', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1003, 'Rahul Raj', 'rahul@company.com', 103, 'Chennai', DATE '2022-03-20', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1004, 'Divya S', 'divya@company.com', 104, 'Hyderabad', DATE '2024-08-01', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1005, 'Karthik M', 'karthik@company.com', 105, 'Bangalore', DATE '2023-11-12', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1006, 'Vijay Kumar', 'vijay@company.com', 101, 'Chennai', DATE '2021-05-18', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1007, 'Sneha R', 'sneha@company.com', 102, 'Coimbatore', DATE '2025-02-05', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1008, 'Manoj K', 'manoj@company.com', 103, 'Chennai', DATE '2024-04-22', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1009, 'Nithya P', 'nithya@company.com', 104, 'Bangalore', DATE '2022-09-14', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1010, 'Suresh R', 'suresh@company.com', 101, 'Hyderabad', DATE '2020-12-01', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1011, 'Deepak V', 'deepak@company.com', 106, 'Chennai', DATE '2023-07-11', 'ACTIVE');

INSERT INTO EMPLOYEES VALUES
(1012, 'Meena S', 'meena@company.com', 105, 'Coimbatore', DATE '2024-02-19', 'INACTIVE');

------------------------------------------------------------------------------

--------------3 SUPPORT_TEAMS TABLE
-- Dimension table
-- Stores the support teams to which tickets are routed.

CREATE TABLE SUPPORT_TEAMS (
    TEAM_ID              NUMBER(4),
    TEAM_NAME            VARCHAR2(50) NOT NULL,
    SPECIALIZATION        VARCHAR2(100),
    DEFAULT_SLA_HOURS    NUMBER(3) NOT NULL,
    TEAM_EMAIL           VARCHAR2(120),

    CONSTRAINT PK_SUPPORT_TEAMS PRIMARY KEY (TEAM_ID),
    CONSTRAINT UQ_TEAM_NAME UNIQUE (TEAM_NAME),
    CONSTRAINT UQ_TEAM_EMAIL UNIQUE (TEAM_EMAIL),
    CONSTRAINT CK_TEAM_SLA CHECK (DEFAULT_SLA_HOURS > 0)
);

INSERT INTO SUPPORT_TEAMS VALUES
(201, 'Hardware Support', 'Laptop, Desktop and Printer Issues', 24, 'hardware@company.com');

INSERT INTO SUPPORT_TEAMS VALUES
(202, 'Software Support', 'Software Installation and Application Issues', 12, 'software@company.com');

INSERT INTO SUPPORT_TEAMS VALUES
(203, 'Network Support', 'Internet, LAN and VPN Issues', 8, 'network@company.com');

INSERT INTO SUPPORT_TEAMS VALUES
(204, 'Access Management', 'Login, Password and Permission Issues', 6, 'access@company.com');

INSERT INTO SUPPORT_TEAMS VALUES
(205, 'Email Support', 'Email and Outlook Issues', 8, 'email@company.com');


---------------------------------------------------------------------------------------

---------4 SUPPORT_AGENTS TABLE
-- Dimension table
-- Stores IT staff who resolve tickets.

CREATE TABLE SUPPORT_AGENTS (
    AGENT_ID      NUMBER(6),
    EMP_ID        NUMBER(6) NOT NULL,
    TEAM_ID       NUMBER(4) NOT NULL,
    SHIFT         VARCHAR2(20),
    AGENT_STATUS  VARCHAR2(15) DEFAULT 'ACTIVE',
    JOIN_DATE     DATE DEFAULT SYSDATE,

    CONSTRAINT PK_SUPPORT_AGENTS PRIMARY KEY (AGENT_ID),
    CONSTRAINT UQ_AGENT_EMP UNIQUE (EMP_ID),

    CONSTRAINT FK_AGENT_EMP
        FOREIGN KEY (EMP_ID)
        REFERENCES EMPLOYEES(EMP_ID),

    CONSTRAINT FK_AGENT_TEAM
        FOREIGN KEY (TEAM_ID)
        REFERENCES SUPPORT_TEAMS(TEAM_ID),

    CONSTRAINT CK_AGENT_SHIFT
        CHECK (SHIFT IN ('MORNING', 'EVENING', 'NIGHT')),

    CONSTRAINT CK_AGENT_STATUS
        CHECK (AGENT_STATUS IN ('ACTIVE', 'INACTIVE'))
);


INSERT INTO SUPPORT_AGENTS VALUES
(3001, 1006, 201, 'MORNING', 'ACTIVE', DATE '2022-01-10');

INSERT INTO SUPPORT_AGENTS VALUES
(3002, 1010, 202, 'EVENING', 'ACTIVE', DATE '2021-06-15');

INSERT INTO SUPPORT_AGENTS VALUES
(3003, 1001, 203, 'NIGHT', 'ACTIVE', DATE '2023-04-20');

INSERT INTO SUPPORT_AGENTS VALUES
(3004, 1008, 204, 'MORNING', 'ACTIVE', DATE '2022-11-05');

INSERT INTO SUPPORT_AGENTS VALUES
(3005, 1011, 205, 'EVENING', 'ACTIVE', DATE '2024-01-12');

-------------------------------------------------------------------------

-- 5 KNOWLEDGE_BASE TABLE
-- Reference table
-- Stores solutions for common IT problems. Later, the LLM can retrieve relevant solutions to answer tickets.

CREATE TABLE KNOWLEDGE_BASE (
    KB_ID       NUMBER(6),
    TEAM_ID     NUMBER(4),
    TITLE       VARCHAR2(200) NOT NULL,
    CATEGORY    VARCHAR2(30),
    KEYWORDS    VARCHAR2(500),
    SOLUTION    CLOB NOT NULL,
    CREATED_AT  TIMESTAMP DEFAULT SYSTIMESTAMP,

    CONSTRAINT PK_KNOWLEDGE_BASE PRIMARY KEY (KB_ID),

    CONSTRAINT FK_KB_TEAM
        FOREIGN KEY (TEAM_ID)
        REFERENCES SUPPORT_TEAMS(TEAM_ID),

    CONSTRAINT CK_KB_CATEGORY
        CHECK (CATEGORY IN (
            'HARDWARE', 'SOFTWARE', 'NETWORK',
            'ACCESS', 'EMAIL', 'OTHER'
        ))
);

INSERT INTO KNOWLEDGE_BASE VALUES
(4001, 201, 'Laptop Not Starting', 'HARDWARE',
 'Laptop, power, battery, boot issue',
 '1. Check power adapter.
  2. Verify battery connection.
  3. Perform a power reset.
  4. Contact hardware support if the issue continues.',
 DEFAULT);

INSERT INTO KNOWLEDGE_BASE VALUES
(4002, 202, 'Application Installation Failure', 'SOFTWARE',
 'Software, installation, application error',
 '1. Check system requirements.
  2. Run installer as administrator.
  3. Verify available disk space.
  4. Reinstall the application.',
 DEFAULT);

INSERT INTO KNOWLEDGE_BASE VALUES
(4003, 203, 'Internet Connection Problem', 'NETWORK',
 'Internet, wifi, LAN, connectivity',
 '1. Check network cable or WiFi.
  2. Restart network adapter.
  3. Restart router if applicable.
  4. Contact network support.',
 DEFAULT);

INSERT INTO KNOWLEDGE_BASE VALUES
(4004, 204, 'Account Locked', 'ACCESS',
 'Account, password, login, locked',
 '1. Verify employee identity.
  2. Check account lock status.
  3. Reset password using approved procedure.
  4. Enable account access.',
 DEFAULT);

INSERT INTO KNOWLEDGE_BASE VALUES
(4005, 205, 'Outlook Email Not Working', 'EMAIL',
 'Outlook, email, mailbox, synchronization',
 '1. Check internet connection.
  2. Verify mailbox storage.
  3. Restart Outlook.
  4. Reconfigure the email profile if required.',
 DEFAULT);

INSERT INTO KNOWLEDGE_BASE VALUES
(4006, 202, 'System Running Slowly', 'SOFTWARE',
 'Slow system, performance, memory, CPU',
 '1. Check CPU and memory usage.
  2. Close unnecessary applications.
  3. Check disk space.
  4. Run an approved malware scan.',
 DEFAULT);


 -----------------------------------------------------------------------------------

-- 6 TICKETS TABLE (FACT TABLE )
-- MAIN FACT TABLE
-- This is the most important table in your project. It records the tickets and the AI-generated results.


CREATE TABLE TICKETS (
    TICKET_ID    NUMBER(8),
    EMP_ID       NUMBER(6) NOT NULL,
    AGENT_ID     NUMBER(6),
    TEAM_ID      NUMBER(4) NOT NULL,
    KB_ID        NUMBER(6),

    SUBJECT      VARCHAR2(200) NOT NULL,
    DESCRIPTION  CLOB NOT NULL,

    CATEGORY     VARCHAR2(30),
    PRIORITY    VARCHAR2(15),
    SENTIMENT   VARCHAR2(15),

    AI_SUMMARY  VARCHAR2(500),
    AI_RESPONSE CLOB,

    STATUS      VARCHAR2(20) DEFAULT 'OPEN',
    SLA_HOURS   NUMBER(4),

    CREATED_AT  TIMESTAMP DEFAULT SYSTIMESTAMP,
    UPDATED_AT  TIMESTAMP DEFAULT SYSTIMESTAMP,
    RESOLVED_AT TIMESTAMP,

    CONSTRAINT PK_TICKETS PRIMARY KEY (TICKET_ID),

    CONSTRAINT FK_TICKET_EMP
        FOREIGN KEY (EMP_ID)
        REFERENCES EMPLOYEES(EMP_ID),

    CONSTRAINT FK_TICKET_AGENT
        FOREIGN KEY (AGENT_ID)
        REFERENCES SUPPORT_AGENTS(AGENT_ID),

    CONSTRAINT FK_TICKET_TEAM
        FOREIGN KEY (TEAM_ID)
        REFERENCES SUPPORT_TEAMS(TEAM_ID),

    CONSTRAINT FK_TICKET_KB
        FOREIGN KEY (KB_ID)
        REFERENCES KNOWLEDGE_BASE(KB_ID),

    CONSTRAINT CK_TICKET_CATEGORY
        CHECK (CATEGORY IN (
            'HARDWARE', 'SOFTWARE', 'NETWORK',
            'ACCESS', 'EMAIL', 'OTHER'
        )),

    CONSTRAINT CK_TICKET_PRIORITY
        CHECK (PRIORITY IN (
            'LOW', 'MEDIUM', 'HIGH', 'CRITICAL'
        )),

    CONSTRAINT CK_TICKET_SENTIMENT
        CHECK (SENTIMENT IN (
            'POSITIVE', 'NEUTRAL', 'NEGATIVE'
        )),

    CONSTRAINT CK_TICKET_STATUS
        CHECK (STATUS IN (
            'OPEN', 'IN PROGRESS', 'ON HOLD', 'CLOSED'
        )),

    CONSTRAINT CK_TICKET_SLA
        CHECK (SLA_HOURS > 0),

    CONSTRAINT CK_TICKET_RESOLUTION
        CHECK (RESOLVED_AT IS NULL OR RESOLVED_AT >= CREATED_AT)
);


INSERT INTO TICKETS VALUES
(500001, 1001, 3001, 201, 4001,
 'Laptop Not Starting',
 'My laptop is not turning on even after connecting the charger.',
 'HARDWARE', 'HIGH', 'NEGATIVE',
 'Employee laptop fails to power on.',
 'Please check the charger and battery connection. Our hardware team will inspect the laptop.',
 'IN PROGRESS', 24, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500002, 1002, 3002, 202, 4002,
 'Software Installation Failed',
 'Unable to install Microsoft Office on my system.',
 'SOFTWARE', 'MEDIUM', 'NEGATIVE',
 'Microsoft Office installation failure.',
 'Please verify disk space and administrator permissions before retrying installation.',
 'OPEN', 12, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500003, 1003, 3003, 203, 4003,
 'Internet Not Working',
 'Internet connection is disconnected frequently.',
 'NETWORK', 'CRITICAL', 'NEGATIVE',
 'Frequent internet connectivity interruption.',
 'Network support will investigate the connectivity issue immediately.',
 'IN PROGRESS', 8, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500004, 1004, 3004, 204, 4004,
 'Account Locked',
 'My company account has been locked after multiple login attempts.',
 'ACCESS', 'HIGH', 'NEGATIVE',
 'Employee account locked after failed login attempts.',
 'Please contact access management for identity verification and account recovery.',
 'CLOSED', 6, DEFAULT, DEFAULT, TIMESTAMP '2026-11-20 11:30:00');

INSERT INTO TICKETS VALUES
(500005, 1005, 3005, 205, 4005,
 'Outlook Not Sending Emails',
 'I cannot send or receive emails through Outlook.',
 'EMAIL', 'HIGH', 'NEGATIVE',
 'Outlook email sending and receiving failure.',
 'Please check internet connectivity and mailbox storage.',
 'OPEN', 8, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500006, 1006, 3002, 202, 4006,
 'Computer Running Slowly',
 'My computer takes too much time to open applications.',
 'SOFTWARE', 'LOW', 'NEUTRAL',
 'Computer performance is slow.',
 'Please close unnecessary applications and check CPU and memory utilization.',
 'CLOSED', 12, DEFAULT, DEFAULT, TIMESTAMP '2026-11-21 15:00:00');

INSERT INTO TICKETS VALUES
(500007, 1007, 3001, 201, 4001,
 'Laptop Battery Problem',
 'Laptop battery drains within 30 minutes.',
 'HARDWARE', 'MEDIUM', 'NEGATIVE',
 'Laptop battery backup is very low.',
 'Hardware team will check battery health and charging performance.',
 'ON HOLD', 24, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500008, 1008, 3003, 203, 4003,
 'VPN Connection Failed',
 'Unable to connect to office VPN from home.',
 'NETWORK', 'HIGH', 'NEGATIVE',
 'Remote VPN connection failure.',
 'Please verify VPN configuration and network connectivity.',
 'OPEN', 8, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500009, 1009, 3004, 204, 4004,
 'Access Permission Required',
 'I need access permission to the finance application.',
 'ACCESS', 'MEDIUM', 'NEUTRAL',
 'Employee requests application access.',
 'Please obtain manager approval before granting access.',
 'CLOSED', 6, DEFAULT, DEFAULT, TIMESTAMP '2026-11-22 10:00:00');

INSERT INTO TICKETS VALUES
(500010, 1010, 3005, 205, 4005,
 'Email Synchronization Issue',
 'Emails are not synchronizing properly.',
 'EMAIL', 'LOW', 'NEUTRAL',
 'Outlook mailbox synchronization issue.',
 'Please restart Outlook and check mailbox synchronization settings.',
 'OPEN', 8, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500011, 1011, 3001, 201, NULL,
 'Printer Not Working',
 'Office printer is not printing documents.',
 'HARDWARE', 'HIGH', 'NEGATIVE',
 'Printer is not responding to print commands.',
 'Please check printer connectivity and paper status.',
 'IN PROGRESS', 24, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500012, 1012, 3002, 202, 4006,
 'Application Performance Issue',
 'The application takes too long to load.',
 'SOFTWARE', 'MEDIUM', 'POSITIVE',
 'Application loading time is high.',
 'Support team will investigate application performance.',
 'OPEN', 12, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500013, 1001, 3003, 203, 4003,
 'Office Network Disconnected',
 'The entire department is facing network connectivity issues.',
 'NETWORK', 'CRITICAL', 'NEGATIVE',
 'Multiple employees affected by network outage.',
 'Network team is investigating the department-wide outage.',
 'IN PROGRESS', 8, DEFAULT, DEFAULT, NULL);

INSERT INTO TICKETS VALUES
(500014, 1003, 3004, 204, 4004,
 'Password Reset Request',
 'I forgot my company account password.',
 'ACCESS', 'LOW', 'NEUTRAL',
 'Employee requires password reset.',
 'Follow the approved password reset and identity verification process.',
 'CLOSED', 6, DEFAULT, DEFAULT, TIMESTAMP '2026-11-23 12:00:00');

INSERT INTO TICKETS VALUES
(500015, 1005, 3005, 205, 4005,
 'Email Account Unavailable',
 'I cannot access my official email account.',
 'EMAIL', 'CRITICAL', 'NEGATIVE',
 'Employee cannot access official mailbox.',
 'Email support team will investigate account availability.',
 'OPEN', 8, DEFAULT, DEFAULT, NULL);


 --------------------------------------------------------------------------

--  7 TICKET_HISTORY TABLE
-- EVENT table
-- Stores every status change and action performed on a ticket.

CREATE TABLE TICKET_HISTORY (
    HISTORY_ID   NUMBER(8),
    TICKET_ID   NUMBER(8) NOT NULL,
    AGENT_ID    NUMBER(6),
    OLD_STATUS  VARCHAR2(20),
    NEW_STATUS  VARCHAR2(20) NOT NULL,
    COMMENTS    VARCHAR2(500),
    CHANGED_AT TIMESTAMP DEFAULT SYSTIMESTAMP,

    CONSTRAINT PK_TICKET_HISTORY PRIMARY KEY (HISTORY_ID),

    CONSTRAINT FK_HISTORY_TICKET
        FOREIGN KEY (TICKET_ID)
        REFERENCES TICKETS(TICKET_ID),

    CONSTRAINT FK_HISTORY_AGENT
        FOREIGN KEY (AGENT_ID)
        REFERENCES SUPPORT_AGENTS(AGENT_ID),

    CONSTRAINT CK_HISTORY_OLD_STATUS
        CHECK (OLD_STATUS IN (
            'OPEN', 'IN PROGRESS', 'ON HOLD', 'CLOSED'
        )),

    CONSTRAINT CK_HISTORY_NEW_STATUS
        CHECK (NEW_STATUS IN (
            'OPEN', 'IN PROGRESS', 'ON HOLD', 'CLOSED'
        ))
);

INSERT INTO TICKET_HISTORY VALUES
(600001, 500001, 3001, NULL, 'OPEN',
 'Ticket created by employee.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600002, 500001, 3001, 'OPEN', 'IN PROGRESS',
 'Hardware agent started investigation.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600003, 500002, 3002, NULL, 'OPEN',
 'Software installation ticket created.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600004, 500003, 3003, NULL, 'OPEN',
 'Network issue reported.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600005, 500003, 3003, 'OPEN', 'IN PROGRESS',
 'Network troubleshooting started.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600006, 500004, 3004, NULL, 'OPEN',
 'Account lock ticket created.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600007, 500004, 3004, 'OPEN', 'IN PROGRESS',
 'Identity verification completed.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600008, 500004, 3004, 'IN PROGRESS', 'CLOSED',
 'Account unlocked successfully.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600009, 500005, 3005, NULL, 'OPEN',
 'Email issue reported.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600010, 500006, 3002, NULL, 'OPEN',
 'Computer performance issue reported.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600011, 500006, 3002, 'OPEN', 'CLOSED',
 'System performance improved.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600012, 500007, 3001, NULL, 'OPEN',
 'Battery issue reported.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600013, 500007, 3001, 'OPEN', 'ON HOLD',
 'Waiting for replacement battery.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600014, 500008, 3003, NULL, 'OPEN',
 'VPN connection issue reported.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600015, 500009, 3004, NULL, 'OPEN',
 'Access permission requested.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600016, 500009, 3004, 'OPEN', 'CLOSED',
 'Access granted after approval.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600017, 500011, 3001, NULL, 'OPEN',
 'Printer issue reported.', DEFAULT);

INSERT INTO TICKET_HISTORY VALUES
(600018, 500011, 3001, 'OPEN', 'IN PROGRESS',
 'Printer troubleshooting started.', DEFAULT);

COMMIT;

-------------------------------------------------------------------------------------------




