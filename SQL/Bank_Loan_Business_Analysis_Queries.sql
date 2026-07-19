
SELECT * FROM bank_loan_data


-- Q1. How many loan applications are there in the dataset?
SELECT COUNT(*) AS Total_Loan_Applications
FROM bank_loan_data


-- Q2. What is the total loan amount issued?
SELECT SUM(loan_amount) AS Total_Loan_Amount_Issued
FROM bank_loan_data


-- Q3. What is the average loan amount issued?
SELECT AVG(loan_amount) AS Average_Loan_Amount
FROM bank_loan_data


-- Q4. What is the average interest rate?
SELECT ROUND(AVG(interest_rate),2) AS Average_Interest_Rate
FROM bank_loan_data


-- Q5. What is the average annual income of borrowers?
SELECT ROUND(AVG(annual_income), 2) AS Average_Annual_Income
FROM bank_loan_data


-- Q6. How many loan applications are there in each state?
SELECT state , COUNT(*) AS Total_Loan_Applications
FROM bank_loan_data
GROUP BY state
ORDER BY Total_Loan_Applications DESC


-- Q7. What is the distribution of borrowers by home ownership?
SELECT  homeownership , COUNT(*) AS Total_Borrowers
FROM bank_loan_data
GROUP BY homeownership
ORDER BY Total_Borrowers DESC


-- Q8. How many borrowers belong to each employment length category?
SELECT emp_length , COUNT(*) AS Total_Borrowers
FROM bank_loan_data
GROUP BY emp_length
ORDER BY Total_Borrowers DESC


-- Q9. What is the distribution of income verification status?
SELECT verified_income , COUNT(*) AS Total_Borrowers
FROM bank_loan_data
GROUP BY verified_income
ORDER BY Total_Borrowers DESC


-- Q10. What is the average annual income by state?
SELECT state , ROUND(AVG(annual_income), 2) AS Average_Annual_Income
FROM bank_loan_data
GROUP BY state
ORDER BY Average_Annual_Income DESC


-- Q11. What is the distribution of loan status?
SELECT loan_status , COUNT(*) AS Total_Loans
FROM bank_loan_data
GROUP BY loan_status
ORDER BY Total_Loans DESC


-- Q12. What are the most common loan purposes?
SELECT loan_purpose , COUNT(*) AS Total_Loan_Applications
FROM bank_loan_data
GROUP BY loan_purpose
ORDER BY Total_Loan_Applications DESC


-- Q13. How many loans belong to each loan grade?
SELECT grade , COUNT(*) AS Total_Loans
FROM bank_loan_data
GROUP BY grade
ORDER BY grade


-- Q14. How many loans belong to each sub-grade?
SELECT sub_grade , COUNT(*) AS Total_Loans
FROM bank_loan_data
GROUP BY sub_grade
ORDER BY sub_grade


-- Q15. What is the distribution of loan terms?
SELECT term , COUNT(*) AS Total_Loans
FROM bank_loan_data
GROUP BY term
ORDER BY term


-- Q16. What is the average debt-to-income ratio for each loan grade?
SELECT grade , ROUND(AVG(debt_to_income), 2) AS Average_Debt_To_Income_Ratio
FROM bank_loan_data
GROUP BY grade
ORDER BY grade


-- Q17. What is the average interest rate for each loan grade?
SELECT grade , ROUND(AVG(interest_rate), 2) AS Average_Interest_Rate
FROM bank_loan_data
GROUP BY grade
ORDER BY grade


-- Q18. What is the total amount of principal paid by borrowers?
SELECT ROUND(SUM(paid_principal), 2) AS Total_Principal_Paid
FROM bank_loan_data


-- Q19. What is the total amount of interest paid by borrowers?
SELECT ROUND(SUM(paid_interest), 2) AS Total_Interest_Paid
FROM bank_loan_data


-- Q20. What is the outstanding loan balance by loan status?
SELECT loan_status , ROUND(SUM(balance), 2) AS Outstanding_Loan_Balance
FROM bank_loan_data
GROUP BY loan_status
ORDER BY Outstanding_Loan_Balance DESC


-- Q21. Rank all states based on total loan amount issued.
SELECT state , 
       ROUND(SUM(loan_amount), 2) AS Total_Loan_Amount ,
       RANK() OVER (ORDER BY SUM(loan_amount) DESC) AS State_Rank
FROM bank_loan_data
GROUP BY state
ORDER BY State_Rank


-- Q22. Find the Top 5 loan purposes based on the number of loan applications.
SELECT TOP 5 loan_purpose , COUNT(*) AS Total_Loan_Applications
FROM bank_loan_data
GROUP BY loan_purpose
ORDER BY Total_Loan_Applications DESC


-- Q23. Calculate the running total of loan amounts ordered by issue month.
SELECT issue_month ,
       SUM(loan_amount) AS Monthly_Loan_Amount ,
       SUM(SUM(loan_amount)) OVER ( ORDER BY issue_month) AS Running_Total_Loan_Amount
FROM bank_loan_data
GROUP BY issue_month
ORDER BY issue_month


-- Q24. Calculate the average loan amount for each loan grade using window functions.
SELECT grade , loan_amount ,
       AVG(loan_amount) OVER(PARTITION BY grade) AS Average_Loan_Amount
FROM bank_loan_data


-- Q25. Rank borrowers based on annual income from highest to lowest.
SELECT annual_income ,
       RANK() OVER (ORDER BY annual_income DESC) AS Income_Rank
FROM bank_loan_data
ORDER BY Income_Rank



