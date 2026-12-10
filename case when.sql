# SQL – CASE WHEN Practice

## 1. Basic CASE WHEN

select
    emp_no,
    salary,
    case
        when salary >= 60000 then 'High Salary'
        else 'Low Salary'
    end as salary_status
from salaries;


## 2. CASE WHEN with Multiple Conditions


select
    emp_no,
    salary,
    case
        when salary > 80000 then 'Very High'
        when salary >= 60000 then 'High'
        else 'Low'
    end as salary_status
from salaries;


## 3. CASE WHEN with GROUP BY

select
    case
        when salary > 80000 then 'Very High'
        when salary >= 60000 then 'High'
        else 'Low'
    end as salary_status,
    count(*) as total_salary_records
from salaries
group by salary_status;

## 4. CASE WHEN with SUM() – Count Records


select
    sum(
        case
            when salary > 80000 then 1
            else 0
        end
    ) as count_salary_records
from salaries;


## 5. CASE WHEN with SUM() – Calculate Total Salary

select
    sum(
        case
            when salary > 80000 then salary
            else 0
        end
    ) as total_salary
from salaries;


## 6. Multiple CASE WHEN Expressions in One Query


select
    sum(
        case
            when salary > 80000 then salary
            else 0
        end
    ) as total_salary,

    sum(
        case
            when salary > 80000 then 1
            else 0
        end
    ) as count_salary_records
from salaries;

## 7. Multiple Conditional Calculations


select
    sum(
        case
            when salary >= 60000 then 1
            else 0
        end
    ) as count_high_salary_records,

    sum(
        case
            when salary >= 60000 then salary
            else 0
        end
    ) as total_high_salary,

    sum(
        case
            when salary < 60000 then 1
            else 0
        end
    ) as count_low_salary_records
from salaries;

## 8. COUNT() vs SUM() with CASE WHEN

##Using COUNT():

select
    count(
        case
            when salary > 80000 then 1
        end
    ) as count_salary_records
from salaries;


##Using SUM():**


select
    sum(
        case
            when salary > 80000 then 1
            else 0
        end
    ) as count_salary_records
from salaries;


### Key Learning Points

#`CASE WHEN` is used to apply conditional logic.
# Multiple `WHEN` conditions can be used in one CASE expression.
# `CASE WHEN` can be combined with aggregate functions such as `SUM()` and `COUNT()`.
# `GROUP BY` can categorize records based on conditional results.
# `SUM(CASE WHEN...)` is useful for conditional counting and calculations.
# `COUNT(CASE WHEN...)` counts only the non-NULL results returned by the CASE expression.