      
CREATE DATABASE BTTH_SS10;
USE BTTH_SS10;

CREATE TABLE Patients (
    patient_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    admission_time DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Vitals_logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id VARCHAR(5),
    heart_rate INT CHECK(heart_rate > 0),
    blood_pressure VARCHAR(10),
    record_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

CREATE INDEX idx_patient_vitals ON Vitals_logs(patient_id, record_time);

INSERT INTO Patients (patient_id, full_name) VALUES  
('BN101', 'Phạm Minh Hoàng'),
('BN102', 'Nguyễn Thu Thủy'),
('BN103', 'Hoàng Gia Bảo'),
('BN104', 'Lê Văn Tám');

INSERT INTO Vitals_logs (patient_id, heart_rate, blood_pressure) VALUES  
('BN101', 72, '115/75'),
('BN101', 130, '140/90'),
('BN102', 45, '90/60'),
('BN103', 65, '110/70');

CREATE VIEW ER_Dashboard_View AS 
SELECT p.patient_id, p.full_name, COALESCE(CAST(v.heart_rate AS CHAR), 'Pending') AS heart_rate, COALESCE(v.blood_pressure, 'Pending') AS blood_pressure,
    CASE 
        WHEN v.heart_rate > 120 OR v.heart_rate < 50 THEN 'CRITICAL'
        WHEN v.heart_rate IS NULL THEN 'Pending'
        ELSE 'STABLE'
    END AS Urgency_Level,
    v.record_time
FROM Patients p
LEFT JOIN Vitals_logs v ON p.patient_id = v.patient_id;

SELECT * FROM ER_Dashboard_View;

INSERT INTO ER_Dashboard_View (patient_id, full_name, heart_rate, blood_pressure)
VALUES ('BN105', 'Lý Hải Nam', 80, '120/80');

UPDATE ER_Dashboard_View 
SET heart_rate = 90 
WHERE patient_id = 'BN101';
