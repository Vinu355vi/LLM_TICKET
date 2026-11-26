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

------1 DEPARTMENTS table------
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
------2. EMPLOYEES table ---------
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



