# Workforce Analytics Using SQL

A business-focused SQL project exploring workforce composition, attrition, compensation, performance, attendance, and hiring trends using MySQL.

## Project Overview

This project explores how SQL can be used to analyze workforce data and answer practical HR and business questions.

Using a fictional dataset of approximately **30,000 employee records**, I developed a relational database and worked through 20 business-focused analytical questions. The analysis examines different dimensions of workforce data, from employee demographics and compensation to attrition, attendance, performance, and hiring activity.

The objective is to demonstrate how SQL can transform raw workforce records into structured information that supports HR reporting and data-informed decision-making.

## Business Objectives

- Understand workforce composition and employment status.
- Examine employee attrition and separation patterns.
- Analyze salary and bonus distributions.
- Explore employee performance ratings.
- Examine attendance patterns.
- Identify hiring trends over time.
- Practice extracting insights from multiple related workforce tables.

## Dataset Overview

The project uses a fictional workforce dataset sourced from a YouTube tutorial.

The database is organized into four relational tables:

| Table | Description |
|---|---|
| `employees` | Employee demographics, department, designation, salary, hire date, and employment status |
| `departments` | Department identifiers and names |
| `attendance` | Employee attendance dates and attendance status |
| `performance` | Performance review years, ratings, and bonus information |

The `employees` table serves as the central table, connected to the other tables through employee and department identifiers.

## Analytical Questions

The project addresses 20 questions across the following areas:

### 1. Workforce Composition
- Total workforce size
- Active employee count
- Gender distribution
- Age-group distribution
- Average employee tenure

### 2. Attrition & Employment Status
- Employee separation counts
- Department-wise resignation and termination patterns

### 3. Compensation & Bonuses
- Average salary
- Salary distribution by department and designation
- Employee salary rankings
- Salary-band distribution

### 4. Performance
- Average performance ratings
- Performance rating distribution

### 5. Attendance
- Attendance patterns
- Proportion of recorded attendance entries marked present

### 6. Hiring Trends
- Hiring activity across periods
- Hiring and performance trends by year
- Annual and cumulative hiring figures
- Consolidated workforce summary

## Tools & Technologies

- **MySQL** – Database querying and workforce analysis
- **MySQL Workbench** – SQL development and execution

## SQL Concepts Applied

- SELECT, WHERE, ORDER BY
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and other JOIN operations
- CASE statements
- Subqueries
- Date functions
- Window functions
- Ranking and cumulative calculations

## Repository Contents

The repository contains the SQL script with the analytical questions and corresponding queries.

## Key Learning Outcomes

Through this project, I applied SQL to:
- Work with relational databases and connected datasets.
- Extract and combine information across multiple tables.
- Perform aggregations and conditional analysis.
- Analyze workforce metrics across different dimensions.
- Translate HR-related business questions into SQL queries.

## Limitations

- The dataset is fictional and does not represent an actual organization's workforce.
- The analysis is primarily descriptive and does not establish causal relationships.
- Attendance percentages are based on recorded attendance entries and may not represent attendance against scheduled working days.
- Cumulative hiring figures represent total recorded hires over time, not historical employee headcount.

## Project Context

This is an independent learning project developed to demonstrate the application of SQL to workforce and People Analytics.

---

**Author:** Kaushal Wadnerkar  
**Focus Areas:** People Analytics | Workforce Analytics | HR Data Analysis
