CREATE OR REPLACE TABLE workspace.casestudy_1.brighttv_summary AS
WITH user_profiles AS (
    SELECT UserID,
        CASE
            WHEN Province=' ' THEN 'Uncategorized'
            WHEN Province='None' THEN 'Uncategorized'
            WHEN Province IS NULL THEN 'Uncategorized'
            ELSE Province
        END AS Region,
        age,
        CASE
            WHEN age = 0 THEN 'Infants'
            WHEN age BETWEEN 1 AND 12 THEN 'Kids'
            WHEN age BETWEEN 13 AND 19 THEN 'Teenager'
            WHEN age BETWEEN 20 AND 35 THEN 'Youth'
            WHEN age BETWEEN 36 AND 50 THEN 'Adult'
            WHEN age BETWEEN 51 AND 65 THEN 'Elder'
            WHEN age >65 THEN 'Pensioner'
        END AS age_groups,
        CASE
            WHEN Email IS NOT NULL OR Email=' ' OR Email NOT IN ('None') THEN 1
            ELSE 0
        END AS email_flag,
        CASE
            WHEN (`Social Media Handle` IS NOT NULL) OR (`Social Media Handle`=' ') OR (`Social Media Handle` NOT IN ('None')) THEN 1 
            ELSE 0 
        END AS sm_flag,
        CASE
            WHEN Race='other' THEN 'None'
            WHEN Race=' ' THEN 'None'
            ELSE Race
        END AS Race,
        CASE
            WHEN gender =' ' THEN 'None'
            ELSE gender
        END AS Gender
    FROM june_intake.bright_tv_casestudy.userprofiles
),
viewership AS (
    SELECT
        COALESCE(UserID0,userid4) AS userid,
        
        -- Convert UTC timestamp into South Africa time zone
        from_utc_timestamp(RecordDate2, 'Africa/Johannesburg') AS local_time,
        
        TO_CHAR(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'yyyyMM') AS month_id,
        TO_DATE(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg')) AS watch_date,
        TO_CHAR(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'DD') AS day_of_week,
        DAYNAME(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg')) AS day_name,
        CASE
            WHEN DAYNAME(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg')) IN ('Sat', 'Sun') THEN 'weekend'
            ELSE 'weekday'
        END AS day_classification,
        MONTHNAME(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg')) AS month_name,
        CASE
            WHEN Channel2 IN ('SawSee','Sawsee') THEN 'SawSee'
            WHEN Channel2 IN ('SuperSport Live Events','Live on SuperSport', 'Supersport Live Events','DStv Events 1') THEN 'Live Events'
            ELSE Channel2
        END AS Tv_channel,
        DATE_FORMAT(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'HH:mm:ss') AS watch_time,
        CASE
            WHEN DATE_FORMAT(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'HH:mm:ss') BETWEEN '00:00:00' AND '05:59:59' THEN '01. Midnight'
            WHEN DATE_FORMAT(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'HH:mm:ss') BETWEEN '06:00:00' AND '11:59:59' THEN '02. Morning'
            WHEN DATE_FORMAT(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'HH:mm:ss') BETWEEN '12:00:00' AND '16:59:59' THEN '03. Afternoon'
            WHEN DATE_FORMAT(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg'), 'HH:mm:ss') BETWEEN '17:00:00' AND '23:59:59' THEN '04. Evening'
        END AS time_of_day,
        
        -- Keep readable duration
        DATE_FORMAT(`Duration 2`, 'HH:mm:ss') AS duration_text,
        
        -- Numeric duration in minutes (rounded to 2 decimals)
        ROUND((HOUR(`Duration 2`)*60) + MINUTE(`Duration 2`) + (SECOND(`Duration 2`)/60), 2) AS duration_minutes,
        
        -- Exact duration in seconds
        (HOUR(`Duration 2`)*3600) + (MINUTE(`Duration 2`)*60) + SECOND(`Duration 2`) AS duration_seconds,
        
        CASE
            WHEN (HOUR(`Duration 2`)*3600 + MINUTE(`Duration 2`)*60 + SECOND(`Duration 2`)) < 300  THEN '04. No Usage: <5 min'
            WHEN (HOUR(`Duration 2`)*3600 + MINUTE(`Duration 2`)*60 + SECOND(`Duration 2`)) <= 1800 THEN '01. Low Usage: <30 min'
            WHEN (HOUR(`Duration 2`)*3600 + MINUTE(`Duration 2`)*60 + SECOND(`Duration 2`)) < 3600  THEN '02. Med Usage: <60 min'
            ELSE '03. High Usage: >60 min'
        END AS screen_time_bucket,
        
        HOUR(from_utc_timestamp(RecordDate2, 'Africa/Johannesburg')) AS hour_of_day
    FROM june_intake.bright_tv_casestudy.viewership
)
SELECT 
    COALESCE(A.userid,B.userid) AS sub_id,
    month_id,
    watch_date,
    day_of_week,
    day_name,
    day_classification,
    month_name,
    Tv_channel,
    time_of_day,
    hour_of_day,
    screen_time_bucket,
    duration_text,
    duration_minutes,
    duration_seconds,
    Region,
    age_groups,
    email_flag,
    sm_flag,
    Race,
    Gender
FROM viewership AS A
LEFT JOIN user_profiles AS B
ON A.userid=B.userid;

SELECT * FROM workspace.casestudy_1.brighttv_summary;
