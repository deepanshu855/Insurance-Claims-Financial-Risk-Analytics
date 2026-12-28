CREATE DATABASE insurelytics;
USE insurelytics;

CREATE TABLE contracts (
    contract_id      VARCHAR(20) PRIMARY KEY,
    client_id        VARCHAR(20),
    client_name      VARCHAR(100),
    product          VARCHAR(20),
    start_date       VARCHAR(20),
    end_date         VARCHAR(20),
    annual_premium   DECIMAL(10,2),
    status           VARCHAR(20),
    city             VARCHAR(50),
    postal_code      VARCHAR(10),
    risk_zone        VARCHAR(20),
    client_age       INT,
    channel          VARCHAR(30),
    csp              VARCHAR(50),
    gender           VARCHAR(10),
    start_date_clean DATE,
    end_date_clean   DATE
);

CREATE TABLE claims (
    claim_id               VARCHAR(20) PRIMARY KEY,
    contract_id            VARCHAR(20) NOT NULL,
    occurrence_date        VARCHAR(20),
    declaration_date       VARCHAR(20),
    claim_type             VARCHAR(30),
    damage_amount          DECIMAL(12,2),
    indemnified_amount     DECIMAL(12,2),
    status                 VARCHAR(30),
    expert_id              VARCHAR(20),
    liability              VARCHAR(30),
    occurrence_date_clean  DATE,
    declaration_date_clean DATE,
    report_check           VARCHAR(40),
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id)
);

CREATE TABLE vehicles (
    contract_id     VARCHAR(20) PRIMARY KEY,
    brand           VARCHAR(30),
    model           VARCHAR(30),
    year            INT,
    power           VARCHAR(20),
    fuel_type       VARCHAR(20),
    current_value   DECIMAL(12,2),
    color           VARCHAR(20),
    `usage`         VARCHAR(30),
    previous_claims INT,
    power_hp        DECIMAL(8,2),
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id)
);