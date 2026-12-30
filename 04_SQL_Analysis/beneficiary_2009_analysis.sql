/*
PROJECT: Diabetes prevalence in the 2009 synthetic beneficiary sample
DATABASE: PostgreSQL
TABLE: public.beneficiary_2009
GRAIN: One beneficiary-year per source row
JOIN KEY: N/A; single-table analysis
NOTE: Reconstructed from the queries and reported results in the chat.
Earlier import and cleaning steps are not documented here because they
were not available. Results are descriptive, not population estimates.
*/

-- 01. Validate record count and beneficiary uniqueness.
-- Expected: 9856 rows, 9856 distinct IDs, zero missing IDs.
SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT desynpuf_id) AS unique_beneficiaries,
       COUNT(*) - COUNT(desynpuf_id) AS missing_ids
FROM public.beneficiary_2009;

-- 02. Validate diabetes flag distribution.
-- Coding: 1 = present, 2 = absent; confirm against source dictionary.
-- Reported: 1 = 4153; 2 = 5703; no other groups.
SELECT sp_diabetes, COUNT(*) AS total
FROM public.beneficiary_2009
GROUP BY sp_diabetes
ORDER BY sp_diabetes;

-- 03. Overall diabetes prevalence.
-- Grain: Entire 2009 sample. Numerator: diabetes-positive beneficiaries.
-- Denominator: All beneficiaries, after confirming complete valid flags.
-- Expected: 9856 total, 4153 positive, 42.14%.
SELECT COUNT(*) AS total_beneficiaries,
       COUNT(CASE WHEN sp_diabetes = 1 THEN 1 END) AS diabetic_beneficiaries,
       ROUND(100.0 * COUNT(CASE WHEN sp_diabetes = 1 THEN 1 END)
             / NULLIF(COUNT(*), 0), 2) AS diabetes_prevalence_pct
FROM public.beneficiary_2009;

-- 04. Diabetes prevalence by recorded sex.
-- Grain: One row per sex code. Numerator and denominator within each group.
-- Confirm sex coding against source dictionary.
-- Reported: Female 2335/5404 (43.21%); Male 1818/4452 (40.84%).
-- Validation: Group counts sum to 9856 total and 4153 positive.
SELECT CASE WHEN bene_sex_ident_cd = 1 THEN 'Male'
            WHEN bene_sex_ident_cd = 2 THEN 'Female'
            ELSE 'Unknown' END AS sex,
       COUNT(*) AS total_beneficiaries,
       COUNT(CASE WHEN sp_diabetes = 1 THEN 1 END) AS diabetic_beneficiaries,
       ROUND(100.0 * COUNT(CASE WHEN sp_diabetes = 1 THEN 1 END)
             / NULLIF(COUNT(*), 0), 2) AS diabetes_prevalence_pct
FROM public.beneficiary_2009
GROUP BY 1
ORDER BY diabetes_prevalence_pct DESC;

-- 05. Inspect birth-date range and completeness before age analysis.
-- Reported: 19090101 to 19831201, zero missing dates.
-- This does not establish validity of every individual date.
SELECT MIN(bene_birth_dt) AS earliest_birth_date,
       MAX(bene_birth_dt) AS latest_birth_date,
       COUNT(*) - COUNT(bene_birth_dt) AS missing_dates
FROM public.beneficiary_2009;

-- 06. Diabetes prevalence by age band.
-- Grain: One row per age band. Numerator and denominator within each band.
-- Age reference: 31 Dec 2009; bands are analyst-defined.
-- Assumes valid YYYYMMDD dates; validate source date values before reuse.
-- Reported: 85+ 769/1556 (49.42%); 75-84 1335/2908 (45.91%);
-- Under 65 613/1538 (39.86%); 65-74 1436/3854 (37.26%).
-- Validation: 9856 total, 4153 positive across bands.
WITH age_data AS (
    SELECT EXTRACT(YEAR FROM AGE(DATE '2009-12-31',
               TO_DATE(bene_birth_dt::text, 'YYYYMMDD'))) AS age,
           sp_diabetes
    FROM public.beneficiary_2009
), age_groups AS (
    SELECT CASE WHEN age IS NULL THEN 'Unknown'
                WHEN age < 65 THEN 'Under 65'
                WHEN age < 75 THEN '65-74'
                WHEN age < 85 THEN '75-84'
                ELSE '85+' END AS age_group,
           sp_diabetes
    FROM age_data
)
SELECT age_group,
       COUNT(*) AS total_beneficiaries,
       COUNT(CASE WHEN sp_diabetes = 1 THEN 1 END) AS diabetic_beneficiaries,
       ROUND(100.0 * COUNT(CASE WHEN sp_diabetes = 1 THEN 1 END)
             / NULLIF(COUNT(*), 0), 2) AS diabetes_prevalence_pct
FROM age_groups
GROUP BY age_group
ORDER BY diabetes_prevalence_pct DESC;

/* Findings and limitations:
1. Overall recorded prevalence: 42.14%.
2. Female prevalence exceeds male prevalence by 2.37 percentage points
   using the displayed rounded percentages.
3. The 85+ group has the highest displayed prevalence (49.42%).
Synthetic data; unadjusted descriptive comparisons; no causal inference.
Age is calculated at year-end, not at diagnosis or encounter.
*/
-- 07: Heart failure flag validation
-- Grain: One row per heart failure flag
-- Join: N/A
-- Numerator/denominator: N/A
-- Expected total: 9856

SELECT
    sp_chf,
    COUNT(*) AS total_beneficiaries
FROM beneficiary_2009
GROUP BY sp_chf
ORDER BY sp_chf;
/*---missiong flags: 0
invalid flags : 0 
overall heart failure prevalence 34.56%*/
-- 08: Heart failure prevalence by diabetes status
-- Grain: One row per diabetes status
-- Join: N/A
-- Numerator: Beneficiaries with heart failure
-- Denominator: Beneficiaries within each diabetes group

SELECT
    CASE
        WHEN sp_diabetes = 1 THEN 'Diabetic'
        WHEN sp_diabetes = 2 THEN 'Non-diabetic'
        ELSE 'Unknown'
    END AS diabetes_status,
    COUNT(*) AS total_beneficiaries,
    COUNT(CASE WHEN sp_chf = 1 THEN 1 END)
        AS chf_beneficiaries,
    ROUND(
        100.0 * COUNT(CASE WHEN sp_chf = 1 THEN 1 END)
        / NULLIF(COUNT(*), 0), 2
    ) AS chf_prevalence_pct
FROM beneficiary_2009
GROUP BY sp_diabetes
ORDER BY chf_prevalence_pct DESC;
/*
Finding:
Heart failure prevalence was 59.02% among
beneficiaries with diabetes and 16.75% among
those without diabetes.

Prevalence ratio: 3.52
Absolute difference: 42.27 percentage points.

Validation: All group counts reconcile.

Limitations:
Synthetic data, unadjusted comparison.
Potential confounding by age and comorbidities.
Association does not establish causation.
*/
