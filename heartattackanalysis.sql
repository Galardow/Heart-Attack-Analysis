CREATE DATABASE HeartAttack
USE HeartAttack

SELECT 
    obesity,
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count
FROM 
	heart_attack_prediction_cleaned
GROUP BY obesity

SELECT 
    previous_heart_disease,
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count
FROM 
	heart_attack_prediction_cleaned
GROUP BY
	previous_heart_disease

SELECT 
    CONCAT((age / 10) * 10, '-', (age / 10) * 10 + 9) AS age_group,
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count
FROM 
	heart_attack_prediction_cleaned
GROUP BY 
	(age / 10)
ORDER BY 
	(age / 10)

SELECT 
    CASE 
        WHEN fasting_blood_sugar < 100 THEN 'Normal'
        WHEN fasting_blood_sugar < 126 THEN 'Prediabetes'
        ELSE 'Diabetes'
    END AS blood_sugar_category,
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count
FROM 
	heart_attack_prediction_cleaned
GROUP BY 
    CASE 
        WHEN fasting_blood_sugar < 100 THEN 'Normal'
        WHEN fasting_blood_sugar < 126 THEN 'Prediabetes'
        ELSE 'Diabetes'
    END

SELECT 
    physical_activity,
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count
FROM 
	heart_attack_prediction_cleaned
GROUP BY 
	physical_activity

SELECT 
    (
        CASE WHEN hypertension = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN diabetes = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN obesity = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN smoking_status = 'Current' THEN 1 ELSE 0 END +
        CASE WHEN cholesterol_level > 240 THEN 1 ELSE 0 END
    ) AS risk_score,
    
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count

FROM 
	heart_attack_prediction_cleaned
GROUP BY 
    (
        CASE WHEN hypertension = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN diabetes = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN obesity = 'Yes' THEN 1 ELSE 0 END +
        CASE WHEN smoking_status = 'Current' THEN 1 ELSE 0 END +
        CASE WHEN cholesterol_level > 240 THEN 1 ELSE 0 END
    )
ORDER BY 
	risk_score

SELECT 
    smoking_status,
    alcohol_consumption,
    SUM(CASE WHEN heart_attack = 'Yes' THEN 1 ELSE 0 END) AS heart_attack_count,
    SUM(CASE WHEN heart_attack = 'No' THEN 1 ELSE 0 END) AS no_heart_attack_count
FROM 
	heart_attack_prediction_cleaned
GROUP BY 
	smoking_status, 
	alcohol_consumption
ORDER BY 
	smoking_status, 
	alcohol_consumption