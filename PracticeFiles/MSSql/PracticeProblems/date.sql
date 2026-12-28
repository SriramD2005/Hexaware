SELECT DATEDIFF(DAY, '04-11-2026', '05-10-2026') as datediff;
SELECT FORMAT(cast('04-11-2026' as date),'yyyy');
SELECT DATEADD(day, 2, '2026-11-04') as addedDate;
SELECT EOMONTH('2026-2-04') as last_date;
select DATENAME(MONTH, '2026-2-04') as month_name;
SELECT YEAR('2026-2-04') as year_method;
SELECT DATEADD(DAY, 2, '2026-2-27') as added;