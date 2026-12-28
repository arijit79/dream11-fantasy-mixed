-- Dream11 Fantasy Contest Engagement Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_sport
SELECT sport, COUNT(*) AS records, ROUND(SUM(entry_fee_inr),2) AS total_value, ROUND(AVG(entry_fee_inr),2) AS avg_value FROM records GROUP BY sport ORDER BY total_value DESC;

-- 02_flag_rate_by_sport
SELECT sport, ROUND(AVG(won_prize)*100,2) AS flag_rate_pct FROM records GROUP BY sport ORDER BY flag_rate_pct DESC;

-- 03_total_by_contest_type
SELECT contest_type, COUNT(*) AS records, ROUND(SUM(entry_fee_inr),2) AS total_value FROM records GROUP BY contest_type ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(entry_fee_inr),2) AS total_value, ROUND(AVG(won_prize)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_sport
SELECT sport, ROUND(SUM(entry_fee_inr),2) AS total_value, RANK() OVER (ORDER BY SUM(entry_fee_inr) DESC) AS value_rank FROM records GROUP BY sport;

-- 06_secondary_bands
SELECT CASE WHEN teams_created < 9.4 THEN 'Low' WHEN teams_created < 13.5 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(won_prize)*100,2) AS flag_rate_pct, ROUND(AVG(entry_fee_inr),2) AS avg_value FROM records GROUP BY band;

