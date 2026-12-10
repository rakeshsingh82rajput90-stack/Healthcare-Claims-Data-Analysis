CREATE DATABASE healthcare;

USE healthcare;


SHOW TABLES;

SELECT COUNT(*) FROM outpatientdata;

SHOW VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'local_infile';



USE healthcare;

TRUNCATE TABLE outpatientdata;

USE healthcare;

DESCRIBE outpatientdata;


LOAD DATA LOCAL INFILE
'C:/Users/Smart/Downloads/healthcare/Inpatientdata.csv'

INTO TABLE inpatientdata

FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\n'

IGNORE 1 LINES

(
    BeneID,
    ClaimID,
    ClaimStartDt,
    ClaimEndDt,
    Provider,
    InscClaimAmtReimbursed,
    AttendingPhysician,
    OperatingPhysician,
    OtherPhysician,
    AdmissionDt,
    ClmAdmitDiagnosisCode,
    DeductibleAmtPaid,
    DischargeDt,
    DiagnosisGroupCode,
    ClmDiagnosisCode_1,
    ClmDiagnosisCode_2,
    ClmDiagnosisCode_3,
    ClmDiagnosisCode_4,
    ClmDiagnosisCode_5,
    ClmDiagnosisCode_6,
    ClmDiagnosisCode_7,
    ClmDiagnosisCode_8,
    ClmDiagnosisCode_9,
    ClmDiagnosisCode_10,
    ClmProcedureCode_1,
    ClmProcedureCode_2,
    ClmProcedureCode_3,
    ClmProcedureCode_4,
    ClmProcedureCode_5,
    ClmProcedureCode_6
);

USE healthcare;

CREATE TABLE IF NOT EXISTS inpatientdata (
    BeneID VARCHAR(20),
    ClaimID VARCHAR(30),
    ClaimStartDt DATE,
    ClaimEndDt DATE,
    Provider VARCHAR(20),
    InscClaimAmtReimbursed INT,
    AttendingPhysician VARCHAR(20),
    OperatingPhysician VARCHAR(20),
    OtherPhysician VARCHAR(20),
    AdmissionDt DATE,
    ClmAdmitDiagnosisCode VARCHAR(20),
    DeductibleAmtPaid INT,
    DischargeDt DATE,
    DiagnosisGroupCode VARCHAR(20),
    ClmDiagnosisCode_1 VARCHAR(20),
    ClmDiagnosisCode_2 VARCHAR(20),
    ClmDiagnosisCode_3 VARCHAR(20),
    ClmDiagnosisCode_4 VARCHAR(20),
    ClmDiagnosisCode_5 VARCHAR(20),
    ClmDiagnosisCode_6 VARCHAR(20),
    ClmDiagnosisCode_7 VARCHAR(20),
    ClmDiagnosisCode_8 VARCHAR(20),
    ClmDiagnosisCode_9 VARCHAR(20),
    ClmDiagnosisCode_10 VARCHAR(20),
    ClmProcedureCode_1 VARCHAR(20),
    ClmProcedureCode_2 VARCHAR(20),
    ClmProcedureCode_3 VARCHAR(20),
    ClmProcedureCode_4 VARCHAR(20),
    ClmProcedureCode_5 VARCHAR(20),
    ClmProcedureCode_6 VARCHAR(20)
);

USE healthcare;

SELECT COUNT(*) AS Total_Rows
FROM inpatientdata;


USE healthcare;

CREATE TABLE beneficiarydata (
    BeneID VARCHAR(20),
    DOB DATE,
    DOD DATE,
    Gender INT,
    Race INT,
    RenalDiseaseIndicator VARCHAR(5),
    State INT,
    County INT,
    NoOfMonths_PartACov INT,
    NoOfMonths_PartBCov INT,
    ChronicCond_Alzheimer INT,
    ChronicCond_Heartfailure INT,
    ChronicCond_KidneyDisease INT,
    ChronicCond_Cancer INT,
    ChronicCond_ObstrPulmonary INT,
    ChronicCond_Depression INT,
    ChronicCond_Diabetes INT,
    ChronicCond_IschemicHeart INT,
    ChronicCond_Osteoporasis INT,
    ChronicCond_rheumatoidarthritis INT,
    ChronicCond_stroke INT,
    IPAnnualReimbursementAmt INT,
    IPAnnualDeductibleAmt INT,
    OPAnnualReimbursementAmt INT,
    OPAnnualDeductibleAmt INT
);

LOAD DATA LOCAL INFILE
'C:/Users/Smart/Downloads/healthcare/Beneficiarydata.csv'
INTO TABLE beneficiarydata
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    BeneID,
    DOB,
    @DOD,
    Gender,
    Race,
    RenalDiseaseIndicator,
    State,
    County,
    NoOfMonths_PartACov,
    NoOfMonths_PartBCov,
    ChronicCond_Alzheimer,
    ChronicCond_Heartfailure,
    ChronicCond_KidneyDisease,
    ChronicCond_Cancer,
    ChronicCond_ObstrPulmonary,
    ChronicCond_Depression,
    ChronicCond_Diabetes,
    ChronicCond_IschemicHeart,
    ChronicCond_Osteoporasis,
    ChronicCond_rheumatoidarthritis,
    ChronicCond_stroke,
    IPAnnualReimbursementAmt,
    IPAnnualDeductibleAmt,
    OPAnnualReimbursementAmt,
    OPAnnualDeductibleAmt
)
SET DOD = NULLIF(@DOD, 'NA');



USE healthcare;

CREATE TABLE provider (
    Provider VARCHAR(20)
);


LOAD DATA LOCAL INFILE
'C:/Users/Smart/Downloads/healthcare/Provider.csv'
INTO TABLE provider
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(Provider);




SELECT 'outpatientdata' AS TableName, COUNT(*) AS TotalRows FROM outpatientdata
UNION ALL
SELECT 'inpatientdata', COUNT(*) FROM inpatientdata
UNION ALL
SELECT 'beneficiarydata', COUNT(*) FROM beneficiarydata
UNION ALL
SELECT 'provider', COUNT(*) FROM provider;



TRUNCATE TABLE inpatientdata;



LOAD DATA LOCAL INFILE
'C:/Users/Smart/Downloads/healthcare/Inpatientdata.csv'
INTO TABLE inpatientdata
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    BeneID,
    ClaimID,
    ClaimStartDt,
    ClaimEndDt,
    Provider,
    InscClaimAmtReimbursed,
    AttendingPhysician,
    OperatingPhysician,
    OtherPhysician,
    AdmissionDt,
    ClmAdmitDiagnosisCode,
    @DeductibleAmtPaid,
    DischargeDt,
    DiagnosisGroupCode,
    ClmDiagnosisCode_1,
    ClmDiagnosisCode_2,
    ClmDiagnosisCode_3,
    ClmDiagnosisCode_4,
    ClmDiagnosisCode_5,
    ClmDiagnosisCode_6,
    ClmDiagnosisCode_7,
    ClmDiagnosisCode_8,
    ClmDiagnosisCode_9,
    ClmDiagnosisCode_10,
    ClmProcedureCode_1,
    ClmProcedureCode_2,
    ClmProcedureCode_3,
    ClmProcedureCode_4,
    ClmProcedureCode_5,
    ClmProcedureCode_6
)
SET DeductibleAmtPaid = NULLIF(NULLIF(TRIM(@DeductibleAmtPaid), 'NA'), '');


USE healthcare;

CREATE OR REPLACE VIEW all_claims AS

SELECT
    BeneID,
    ClaimID,
    ClaimStartDt,
    ClaimEndDt,
    Provider,
    InscClaimAmtReimbursed,
    AttendingPhysician,
    OperatingPhysician,
    OtherPhysician,
    AdmissionDt,
    DischargeDt,
    DiagnosisGroupCode,
    'IP' AS ClaimType
FROM inpatientdata

UNION ALL

SELECT
    BeneID,
    ClaimID,
    ClaimStartDt,
    ClaimEndDt,
    Provider,
    InscClaimAmtReimbursed,
    AttendingPhysician,
    OperatingPhysician,
    OtherPhysician,
    NULL AS AdmissionDt,
    NULL AS DischargeDt,
    NULL AS DiagnosisGroupCode,
    'OP' AS ClaimType
FROM outpatientdata;



SELECT
    ClaimType,
    COUNT(*) AS TotalClaims
FROM all_claims
GROUP BY ClaimType;



-- Question 1 – Patient Demographics by State


USE healthcare;

WITH patient_profile AS (
    SELECT
        BeneID,
        State,

        TIMESTAMPDIFF(
            YEAR,
            DOB,
            COALESCE(DOD, '2009-12-01')
        ) AS Age,

        Gender,
        RenalDiseaseIndicator,

        (ChronicCond_Alzheimer = 1) +
        (ChronicCond_Heartfailure = 1) +
        (ChronicCond_KidneyDisease = 1) +
        (ChronicCond_Cancer = 1) +
        (ChronicCond_ObstrPulmonary = 1) +
        (ChronicCond_Depression = 1) +
        (ChronicCond_Diabetes = 1) +
        (ChronicCond_IschemicHeart = 1) +
        (ChronicCond_Osteoporasis = 1) +
        (ChronicCond_rheumatoidarthritis = 1) +
        (ChronicCond_stroke = 1)
        AS ChronicConditionCount

    FROM beneficiarydata
),

state_summary AS (
    SELECT
        State,
        COUNT(*) AS TotalPatients,

        ROUND(AVG(Age), 2) AS AverageAge,

        ROUND(
            SUM(CASE WHEN Gender = 2 THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS FemalePercentage,

        ROUND(
            SUM(CASE WHEN RenalDiseaseIndicator = 'Y'
                THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS ESRDPercentage,

        ROUND(
            SUM(CASE WHEN ChronicConditionCount >= 4
                THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS FourOrMoreChronicPercentage

    FROM patient_profile
    GROUP BY State
)

SELECT
    State,
    TotalPatients,
    AverageAge,
    FemalePercentage,
    ESRDPercentage,
    FourOrMoreChronicPercentage,

    RANK() OVER (
        ORDER BY TotalPatients DESC
    ) AS StateRank

FROM state_summary
ORDER BY StateRank;


-- Question 2 – Claims Volume and Cost

SELECT
    ClaimType,
    COUNT(*) AS TotalClaims,

    SUM(InscClaimAmtReimbursed) AS TotalReimbursed,

    ROUND(
        AVG(InscClaimAmtReimbursed), 2
    ) AS AvgPerClaim,

    ROUND(
        SUM(InscClaimAmtReimbursed) * 100.0 /
        SUM(SUM(InscClaimAmtReimbursed)) OVER (),
        2
    ) AS SpendPercentage

FROM all_claims
GROUP BY ClaimType;

-- Monthly Claims and Spend – 2009

WITH monthly_summary AS (
    SELECT
        DATE_FORMAT(ClaimStartDt, '%Y-%m') AS ClaimMonth,
        COUNT(*) AS TotalClaims,
        SUM(InscClaimAmtReimbursed) AS TotalReimbursed
    FROM all_claims
    WHERE ClaimStartDt >= '2009-01-01'
      AND ClaimStartDt < '2010-01-01'
    GROUP BY DATE_FORMAT(ClaimStartDt, '%Y-%m')
),

monthly_lag AS (
    SELECT
        ClaimMonth,
        TotalClaims,
        TotalReimbursed,

        LAG(TotalClaims) OVER (
            ORDER BY ClaimMonth
        ) AS PreviousMonthClaims,

        LAG(TotalReimbursed) OVER (
            ORDER BY ClaimMonth
        ) AS PreviousMonthSpend

    FROM monthly_summary
)

SELECT
    ClaimMonth,
    TotalClaims,
    TotalReimbursed,
    PreviousMonthClaims,

    TotalClaims - PreviousMonthClaims
        AS ChangeInClaims,

    PreviousMonthSpend,

    TotalReimbursed - PreviousMonthSpend
        AS ChangeInSpend

FROM monthly_lag
ORDER BY ClaimMonth;


-- Question 3 – Chronic Condition Burden

USE healthcare;

WITH patient_spend AS (
    SELECT
        BeneID,
        SUM(InscClaimAmtReimbursed) AS TotalSpend
    FROM all_claims
    GROUP BY BeneID
),

condition_data AS (

    SELECT BeneID, 'Alzheimer' AS ConditionName,
           ChronicCond_Alzheimer AS HasCondition
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Heartfailure',
           ChronicCond_Heartfailure
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'KidneyDisease',
           ChronicCond_KidneyDisease
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Cancer',
           ChronicCond_Cancer
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'ObstrPulmonary',
           ChronicCond_ObstrPulmonary
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Depression',
           ChronicCond_Depression
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Diabetes',
           ChronicCond_Diabetes
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'IschemicHeart',
           ChronicCond_IschemicHeart
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Osteoporasis',
           ChronicCond_Osteoporasis
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Rheumatoidarthritis',
           ChronicCond_rheumatoidarthritis
    FROM beneficiarydata

    UNION ALL

    SELECT BeneID, 'Stroke',
           ChronicCond_stroke
    FROM beneficiarydata
),

condition_summary AS (
    SELECT
        ConditionName,

        SUM(CASE WHEN HasCondition = 1
            THEN 1 ELSE 0 END) AS PatientsWithCondition,

        ROUND(
            SUM(CASE WHEN HasCondition = 1 THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*), 2
        ) AS PatientPercentage,

        ROUND(
            AVG(CASE WHEN HasCondition = 1
                THEN TotalSpend END), 2
        ) AS AvgSpendWithCondition,

        ROUND(
            AVG(CASE WHEN HasCondition = 2
                THEN TotalSpend END), 2
        ) AS AvgSpendWithoutCondition

    FROM condition_data
    JOIN patient_spend USING (BeneID)
    GROUP BY ConditionName
)

SELECT
    ConditionName,
    PatientsWithCondition,
    PatientPercentage,
    AvgSpendWithCondition,
    AvgSpendWithoutCondition,

    ROUND(
        AvgSpendWithCondition - AvgSpendWithoutCondition, 2
    ) AS CostGap,

    RANK() OVER (
        ORDER BY
        AvgSpendWithCondition - AvgSpendWithoutCondition DESC
    ) AS CostGapRank

FROM condition_summary
ORDER BY CostGapRank;



-- Question 4: Chronic Condition Count vs Healthcare Cost 

USE healthcare;

WITH patient_conditions AS (
    SELECT
        BeneID,

        (ChronicCond_Alzheimer = 1) +
        (ChronicCond_Heartfailure = 1) +
        (ChronicCond_KidneyDisease = 1) +
        (ChronicCond_Cancer = 1) +
        (ChronicCond_ObstrPulmonary = 1) +
        (ChronicCond_Depression = 1) +
        (ChronicCond_Diabetes = 1) +
        (ChronicCond_IschemicHeart = 1) +
        (ChronicCond_Osteoporasis = 1) +
        (ChronicCond_rheumatoidarthritis = 1) +
        (ChronicCond_stroke = 1) AS ChronicCount

    FROM beneficiarydata
),

patient_summary AS (
    SELECT
        BeneID,
        COUNT(*) AS TotalClaims,
        SUM(InscClaimAmtReimbursed) AS TotalSpend
    FROM all_claims
    GROUP BY BeneID
),

patient_data AS (
    SELECT
        pc.BeneID,
        pc.ChronicCount,
        ps.TotalClaims,
        ps.TotalSpend,

        CASE
            WHEN pc.ChronicCount = 0 THEN '0'
            WHEN pc.ChronicCount BETWEEN 1 AND 2 THEN '1-2'
            WHEN pc.ChronicCount BETWEEN 3 AND 4 THEN '3-4'
            WHEN pc.ChronicCount BETWEEN 5 AND 6 THEN '5-6'
            ELSE '7+'
        END AS ConditionBucket

    FROM patient_conditions pc
    JOIN patient_summary ps
        ON pc.BeneID = ps.BeneID
),

ranked_patients AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY TotalSpend DESC
        ) AS SpendRank,

        COUNT(*) OVER () AS TotalPatients

    FROM patient_data
),

top_10 AS (
    SELECT
        SUM(
            CASE
                WHEN SpendRank <= CEIL(TotalPatients * 0.10)
                THEN TotalSpend
                ELSE 0
            END
        ) AS Top10Spend,

        SUM(TotalSpend) AS OverallSpend

    FROM ranked_patients
)

SELECT
    ConditionBucket,

    COUNT(*) AS TotalPatients,

    ROUND(AVG(TotalClaims), 2) AS AvgClaimsPerPatient,

    ROUND(AVG(TotalSpend), 2) AS AvgSpendPerPatient,

    ROUND(
        (SELECT Top10Spend FROM top_10) * 100.0 /
        (SELECT OverallSpend FROM top_10),
        2
    ) AS Top10SpendPercentage

FROM ranked_patients
GROUP BY ConditionBucket

ORDER BY
    CASE ConditionBucket
        WHEN '0' THEN 1
        WHEN '1-2' THEN 2
        WHEN '3-4' THEN 3
        WHEN '5-6' THEN 4
        WHEN '7+' THEN 5
    END;
    
    
    -- Question 5: Inpatient Claims Analysis
    
    USE healthcare;

WITH drg_summary AS (
    SELECT
        DiagnosisGroupCode AS DRG,

        COUNT(*) AS TotalClaims,

        ROUND(
            AVG(DATEDIFF(DischargeDt, AdmissionDt)),
            2
        ) AS AvgLOS,

        ROUND(
            AVG(InscClaimAmtReimbursed),
            2
        ) AS AvgReimbursed,

        ROUND(
            SUM(InscClaimAmtReimbursed) /
            SUM(
                CASE
                    WHEN DATEDIFF(DischargeDt, AdmissionDt) = 0
                    THEN 1
                    ELSE DATEDIFF(DischargeDt, AdmissionDt)
                END
            ),
            2
        ) AS CostPerIPDay

    FROM inpatientdata
    GROUP BY DiagnosisGroupCode
)

SELECT *
FROM drg_summary
ORDER BY TotalClaims DESC
LIMIT 10;

-- LOS Bands

USE healthcare;

WITH los_data AS (
    SELECT
        InscClaimAmtReimbursed,

        DATEDIFF(DischargeDt, AdmissionDt) AS LOS

    FROM inpatientdata
)

SELECT
    CASE
        WHEN LOS = 0 THEN '0 Days'
        WHEN LOS BETWEEN 1 AND 3 THEN '1-3 Days'
        WHEN LOS BETWEEN 4 AND 7 THEN '4-7 Days'
        WHEN LOS BETWEEN 8 AND 14 THEN '8-14 Days'
        ELSE '15+ Days'
    END AS LOS_Band,

    COUNT(*) AS TotalClaims,

    ROUND(
        AVG(InscClaimAmtReimbursed), 2
    ) AS AvgReimbursed

FROM los_data
GROUP BY LOS_Band
ORDER BY
    CASE LOS_Band
        WHEN '0 Days' THEN 1
        WHEN '1-3 Days' THEN 2
        WHEN '4-7 Days' THEN 3
        WHEN '8-14 Days' THEN 4
        WHEN '15+ Days' THEN 5
    END; 
    
    
   --  Question 6 – 30-Day Readmission Analysis।
   
   
   USE healthcare;

WITH readmission_data AS (
    SELECT
        BeneID,
        ClaimID,
        AdmissionDt,
        DischargeDt,

        LAG(DischargeDt) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousDischarge

    FROM inpatientdata
)

SELECT
    COUNT(*) AS TotalAdmissions,

    SUM(
        CASE
            WHEN PreviousDischarge IS NOT NULL
             AND DATEDIFF(
                 AdmissionDt,
                 PreviousDischarge
             ) BETWEEN 0 AND 30
            THEN 1
            ELSE 0
        END
    ) AS Readmissions,

    ROUND(
        SUM(
            CASE
                WHEN PreviousDischarge IS NOT NULL
                 AND DATEDIFF(
                     AdmissionDt,
                     PreviousDischarge
                 ) BETWEEN 0 AND 30
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS OverallReadmissionRate

FROM readmission_data;

-- Provider-wise 30-Day Readmission Rate

USE healthcare;

WITH readmission_data AS (
    SELECT
        Provider,
        BeneID,
        ClaimID,
        AdmissionDt,
        DischargeDt,

        LAG(DischargeDt) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousDischarge

    FROM inpatientdata
),

provider_summary AS (
    SELECT
        Provider,

        COUNT(*) AS TotalAdmissions,

        SUM(
            CASE
                WHEN PreviousDischarge IS NOT NULL
                 AND DATEDIFF(
                     AdmissionDt,
                     PreviousDischarge
                 ) BETWEEN 0 AND 30
                THEN 1
                ELSE 0
            END
        ) AS Readmissions

    FROM readmission_data
    GROUP BY Provider
    HAVING COUNT(*) >= 20
)

SELECT
    Provider,
    TotalAdmissions,
    Readmissions,

    ROUND(
        Readmissions * 100.0 / TotalAdmissions,
        2
    ) AS ReadmissionRate,

    RANK() OVER (
        ORDER BY
        Readmissions * 100.0 / TotalAdmissions DESC
    ) AS ProviderRank

FROM provider_summary
ORDER BY ProviderRank;


-- Question 7 – Provider Concentration Analysis।

USE healthcare;

WITH provider_spend AS (
    SELECT
        Provider,
        SUM(InscClaimAmtReimbursed) AS TotalReimbursed
    FROM all_claims
    GROUP BY Provider
),

provider_ranking AS (
    SELECT
        Provider,
        TotalReimbursed,

        RANK() OVER (
            ORDER BY TotalReimbursed DESC
        ) AS ProviderRank,

        SUM(TotalReimbursed) OVER (
            ORDER BY TotalReimbursed DESC
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS RunningSpend,

        SUM(TotalReimbursed) OVER () AS OverallSpend

    FROM provider_spend
),

provider_concentration AS (
    SELECT
        *,
        ROUND(
            RunningSpend * 100.0 / OverallSpend,
            2
        ) AS CumulativeSpendPercentage
    FROM provider_ranking
)

SELECT
    COUNT(*) AS ProvidersRequiredFor80Percent,
    MAX(CumulativeSpendPercentage) AS CumulativeSpendPercentage
FROM provider_concentration
WHERE RunningSpend - TotalReimbursed < OverallSpend * 0.80;


-- Top 10 Providers Detailed Analysis

USE healthcare;

WITH provider_summary AS (
    SELECT
        Provider,

        SUM(InscClaimAmtReimbursed) AS TotalReimbursed,

        COUNT(*) AS TotalClaims,

        COUNT(DISTINCT BeneID) AS UniquePatients,

        COUNT(DISTINCT AttendingPhysician)
            AS AttendingPhysicians,

        AVG(InscClaimAmtReimbursed) AS AvgClaimReimbursement

    FROM all_claims
    GROUP BY Provider
),

provider_ranking AS (
    SELECT
        *,
        RANK() OVER (
            ORDER BY TotalReimbursed DESC
        ) AS ProviderRank

    FROM provider_summary
)

SELECT
    Provider,
    TotalReimbursed,
    TotalClaims,
    UniquePatients,
    AttendingPhysicians,

    ROUND(AvgClaimReimbursement, 2)
        AS AvgClaimReimbursement

FROM provider_ranking
WHERE ProviderRank <= 10
ORDER BY ProviderRank;
 

-- Question 8: Physician Network Analysis


 USE healthcare;

SELECT
    AttendingPhysician,

    COUNT(DISTINCT Provider) AS ProviderCount,

    COUNT(*) AS TotalClaims,

    SUM(InscClaimAmtReimbursed) AS TotalReimbursed

FROM all_claims

WHERE AttendingPhysician IS NOT NULL
  AND AttendingPhysician <> ''
  AND AttendingPhysician <> 'NA'

GROUP BY AttendingPhysician

HAVING COUNT(DISTINCT Provider) > 1

ORDER BY ProviderCount DESC, TotalReimbursed DESC;


-- Same Physician Pair Across IP and OP

USE healthcare;

SELECT
    AttendingPhysician,
    OperatingPhysician,

    COUNT(DISTINCT ClaimType) AS ClaimTypeCount,

    SUM(
        CASE WHEN ClaimType = 'IP'
        THEN 1 ELSE 0 END
    ) AS IP_Claims,

    SUM(
        CASE WHEN ClaimType = 'OP'
        THEN 1 ELSE 0 END
    ) AS OP_Claims,

    COUNT(*) AS TotalClaims,

    SUM(InscClaimAmtReimbursed) AS TotalReimbursed

FROM all_claims

WHERE AttendingPhysician IS NOT NULL
  AND AttendingPhysician NOT IN ('', 'NA')
  AND OperatingPhysician IS NOT NULL
  AND OperatingPhysician NOT IN ('', 'NA')

GROUP BY
    AttendingPhysician,
    OperatingPhysician

HAVING COUNT(DISTINCT ClaimType) = 2

ORDER BY TotalReimbursed DESC;


-- Q9 – Claims Anomaly Analysis (F1, F2, F3)

-- F1: OP Claim During Inpatient Stay


USE healthcare;

SELECT DISTINCT
    op.BeneID,
    op.ClaimID AS OP_ClaimID,
    op.Provider AS OP_Provider,
    op.ClaimStartDt AS OP_ClaimDate,
    ip.ClaimID AS IP_ClaimID,
    ip.AdmissionDt,
    ip.DischargeDt,
    op.InscClaimAmtReimbursed AS OP_Reimbursed
FROM outpatientdata op
JOIN inpatientdata ip
    ON op.BeneID = ip.BeneID
WHERE op.ClaimStartDt > ip.AdmissionDt
  AND op.ClaimStartDt < ip.DischargeDt
ORDER BY op.BeneID, op.ClaimStartDt;


-- F1 Provider-wise Summary


WITH F1_Claims AS (
    SELECT DISTINCT
        op.ClaimID,
        op.Provider,
        op.InscClaimAmtReimbursed
    FROM outpatientdata op
    JOIN inpatientdata ip
        ON op.BeneID = ip.BeneID
    WHERE op.ClaimStartDt > ip.AdmissionDt
      AND op.ClaimStartDt < ip.DischargeDt
)

SELECT
    Provider,
    COUNT(*) AS FlaggedClaims,
    SUM(InscClaimAmtReimbursed) AS TotalReimbursed
FROM F1_Claims
GROUP BY Provider
ORDER BY FlaggedClaims DESC, TotalReimbursed DESC;

-- F2: Inpatient Admission Before Previous Discharge


USE healthcare;

WITH Previous_Stay AS (
    SELECT
        BeneID,
        ClaimID,
        Provider,
        AdmissionDt,
        DischargeDt,
        InscClaimAmtReimbursed,

        LAG(DischargeDt) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousDischargeDt,

        LAG(ClaimID) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousClaimID

    FROM inpatientdata
)

SELECT
    BeneID,
    ClaimID,
    Provider,
    AdmissionDt,
    PreviousClaimID,
    PreviousDischargeDt,
    InscClaimAmtReimbursed
FROM Previous_Stay
WHERE PreviousDischargeDt IS NOT NULL
  AND AdmissionDt < PreviousDischargeDt
ORDER BY BeneID, AdmissionDt;

-- F2 Provider-wise Summary



USE healthcare;

WITH Previous_Stay AS (
    SELECT
        BeneID,
        ClaimID,
        Provider,
        AdmissionDt,
        DischargeDt,
        InscClaimAmtReimbursed,

        LAG(DischargeDt) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousDischargeDt

    FROM inpatientdata
),

F2_Claims AS (
    SELECT *
    FROM Previous_Stay
    WHERE PreviousDischargeDt IS NOT NULL
      AND AdmissionDt < PreviousDischargeDt
)

SELECT
    Provider,
    COUNT(*) AS FlaggedClaims,
    SUM(InscClaimAmtReimbursed) AS TotalReimbursed
FROM F2_Claims
GROUP BY Provider
ORDER BY FlaggedClaims DESC, TotalReimbursed DESC;


-- F3: Zero Reimbursement Claims


USE healthcare;

SELECT
    ClaimType,
    ClaimID,
    BeneID,
    Provider,
    InscClaimAmtReimbursed
FROM all_claims
WHERE InscClaimAmtReimbursed = 0
ORDER BY ClaimType, Provider;


-- F3 Provider-wise Summary



USE healthcare;

SELECT
    ClaimType,
    Provider,
    COUNT(*) AS FlaggedClaims,
    SUM(InscClaimAmtReimbursed) AS TotalReimbursed
FROM all_claims
WHERE InscClaimAmtReimbursed = 0
GROUP BY ClaimType, Provider
ORDER BY FlaggedClaims DESC, ClaimType;


-- Q10. Provider Audit Watchlist

-- Final Audit Watchlist Query

USE healthcare;

WITH

-- F1: OP claim during an IP stay
F1 AS (
    SELECT DISTINCT
        op.Provider
    FROM outpatientdata op
    JOIN inpatientdata ip
        ON op.BeneID = ip.BeneID
    WHERE op.ClaimStartDt > ip.AdmissionDt
      AND op.ClaimStartDt < ip.DischargeDt
),

-- F2: Overlapping IP admissions
Previous_Stay AS (
    SELECT
        BeneID,
        Provider,
        AdmissionDt,
        LAG(DischargeDt) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousDischargeDt
    FROM inpatientdata
),

F2 AS (
    SELECT DISTINCT Provider
    FROM Previous_Stay
    WHERE PreviousDischargeDt IS NOT NULL
      AND AdmissionDt < PreviousDischargeDt
),

-- F3: Zero reimbursement claims
F3 AS (
    SELECT DISTINCT Provider
    FROM all_claims
    WHERE InscClaimAmtReimbursed = 0
),

-- F4: Provider average IP reimbursement
Provider_IP_Avg AS (
    SELECT
        Provider,
        AVG(InscClaimAmtReimbursed) AS AvgIPClaim
    FROM inpatientdata
    GROUP BY Provider
),

Median_Ranked AS (
    SELECT
        AvgIPClaim,
        ROW_NUMBER() OVER (ORDER BY AvgIPClaim) AS rn,
        COUNT(*) OVER () AS total_rows
    FROM Provider_IP_Avg
),

Median_Value AS (
    SELECT AVG(AvgIPClaim) AS MedianIPClaim
    FROM Median_Ranked
    WHERE rn IN (
        FLOOR((total_rows + 1) / 2),
        FLOOR((total_rows + 2) / 2)
    )
),

F4 AS (
    SELECT p.Provider
    FROM Provider_IP_Avg p
    CROSS JOIN Median_Value m
    WHERE p.AvgIPClaim > 2 * m.MedianIPClaim
),

-- F5: High provider readmission rate
IP_Previous AS (
    SELECT
        BeneID,
        ClaimID,
        Provider,
        AdmissionDt,
        LAG(DischargeDt) OVER (
            PARTITION BY BeneID
            ORDER BY AdmissionDt, ClaimID
        ) AS PreviousDischargeDt
    FROM inpatientdata
),

Readmission_Flag AS (
    SELECT
        Provider,
        COUNT(*) AS TotalAdmissions,
        SUM(
            CASE
                WHEN PreviousDischargeDt IS NOT NULL
                 AND DATEDIFF(AdmissionDt, PreviousDischargeDt)
                     BETWEEN 0 AND 30
                THEN 1 ELSE 0
            END
        ) AS Readmissions
    FROM IP_Previous
    GROUP BY Provider
),

Overall_Rate AS (
    SELECT
        SUM(Readmissions) / SUM(TotalAdmissions) AS OverallRate
    FROM Readmission_Flag
),

F5 AS (
    SELECT r.Provider
    FROM Readmission_Flag r
    CROSS JOIN Overall_Rate o
    WHERE r.TotalAdmissions >= 20
      AND r.Readmissions / r.TotalAdmissions > 2 * o.OverallRate
),

-- F6: Attending physicians billing through multiple providers
Physician_Providers AS (
    SELECT
        AttendingPhysician,
        COUNT(DISTINCT Provider) AS ProviderCount
    FROM all_claims
    WHERE AttendingPhysician IS NOT NULL
      AND AttendingPhysician NOT IN ('', 'NA')
    GROUP BY AttendingPhysician
),

F6 AS (
    SELECT DISTINCT a.Provider
    FROM all_claims a
    JOIN Physician_Providers p
        ON a.AttendingPhysician = p.AttendingPhysician
    WHERE p.ProviderCount >= 3
),

-- Total reimbursement by provider
Provider_Spend AS (
    SELECT
        Provider,
        SUM(InscClaimAmtReimbursed) AS TotalReimbursed
    FROM all_claims
    GROUP BY Provider
),

-- Combine all flags
Audit AS (
    SELECT
        p.Provider,
        p.TotalReimbursed,

        IF(f1.Provider IS NOT NULL, 1, 0) AS F1,
        IF(f2.Provider IS NOT NULL, 1, 0) AS F2,
        IF(f3.Provider IS NOT NULL, 1, 0) AS F3,
        IF(f4.Provider IS NOT NULL, 1, 0) AS F4,
        IF(f5.Provider IS NOT NULL, 1, 0) AS F5,
        IF(f6.Provider IS NOT NULL, 1, 0) AS F6

    FROM Provider_Spend p
    LEFT JOIN F1 f1 ON p.Provider = f1.Provider
    LEFT JOIN F2 f2 ON p.Provider = f2.Provider
    LEFT JOIN F3 f3 ON p.Provider = f3.Provider
    LEFT JOIN F4 f4 ON p.Provider = f4.Provider
    LEFT JOIN F5 f5 ON p.Provider = f5.Provider
    LEFT JOIN F6 f6 ON p.Provider = f6.Provider
)

SELECT
    Provider,
    TotalReimbursed,
    F1, F2, F3, F4, F5, F6,

    (F1 + F2 + F3 + F4 + F5 + F6) AS RiskScore

FROM Audit
WHERE (F1 + F2 + F3 + F4 + F5 + F6) > 0
ORDER BY RiskScore DESC, TotalReimbursed DESC
LIMIT 20; 
 
 
 

