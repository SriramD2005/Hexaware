# Bank Loan Portfolio - Expected Output

## SQL query 1: loans overdue by more than three instalments

| loan_id | customer_name | installments_overdue | loan_amount |
|---:|---|---:|---:|
| 1001 | Asha Rao | 4 | 100000.00 |
| 1004 | Cia Sen | 5 | 120000.00 |

## SQL query 2: customers with loans in more than one branch

| customer_id | customer_name | branch_count |
|---:|---|---:|
| 1 | Asha Rao | 2 |

## SQL query 3: guarantors who are also borrowers

| customer_id | customer_name |
|---:|---|
| 1 | Asha Rao |
| 2 | Ben Das |

## SQL query 4: branches with no loans

| branch_id | branch_name |
|---:|---|
| 3 | West End |

## SQL query 5: loans with borrower and branch

| loan_id | customer_name | branch_name | loan_amount |
|---:|---|---|---:|
| 1001 | Asha Rao | Downtown | 100000.00 |
| 1002 | Ben Das | Downtown | 50000.00 |
| 1003 | Asha Rao | Northside | 80000.00 |
| 1004 | Cia Sen | Northside | 120000.00 |
| 1005 | Dev Roy | Downtown | 30000.00 |

## SQL query 6: repayment totals per loan

| loan_id | repaid_amount |
|---:|---:|
| 1001 | 10000.00 |
| 1002 | 2000.00 |
| 1003 | 0.00 |
| 1004 | 8000.00 |
| 1005 | 1500.00 |

## SQL query 7: branch loan counts

| branch_id | branch_name | loan_count |
|---:|---|---:|
| 1 | Downtown | 3 |
| 2 | Northside | 2 |
| 3 | West End | 0 |

## SQL query 8: loan customers without a repayment in the last 60 days

| customer_id | customer_name |
|---:|---|
| 2 | Ben Das |
| 4 | Dev Roy |

## SQL query 9: correlated exposure above branch average

| customer_id | customer_name | branch_name | total_exposure |
|---:|---|---|---:|
| 1 | Asha Rao | Downtown | 100000.00 |
| 3 | Cia Sen | Northside | 120000.00 |

## SQL query 11: uncorrelated exposure result

| customer_id | customer_name | branch_name | total_exposure | average_exposure |
|---:|---|---|---:|---:|
| 1 | Asha Rao | Downtown | 100000.00 | 60000.00 |
| 3 | Cia Sen | Northside | 120000.00 | 100000.00 |

## SQL query 10: branch maximum above bank-wide average branch maximum

| branch_id | branch_name | maximum_loan |
|---:|---|---:|
| 2 | Northside | 120000.00 |

## MongoDB pipelines

Loans with customers:

| loanId | customerName | branchId | loanAmount |
|---:|---|---:|---:|
| 1001 | Asha Rao | 1 | 100000 |
| 1002 | Ben Das | 1 | 50000 |
| 1003 | Asha Rao | 2 | 80000 |
| 1004 | Cia Sen | 2 | 120000 |
| 1005 | Dev Roy | 1 | 30000 |

Repayment totals:

| loanId | repaymentCount | repaidAmount |
|---:|---:|---:|
| 1001 | 2 | 10000 |
| 1002 | 1 | 2000 |
| 1003 | 0 | 0 |
| 1004 | 1 | 8000 |
| 1005 | 1 | 1500 |

Last repayment:

| loanId | lastRepaymentDate | lastRepaymentAmount |
|---:|---|---:|
| 1001 | 2026-12-10 | 5000 |
| 1002 | 2026-09-01 | 2000 |
| 1003 | NULL | NULL |
| 1004 | 2026-12-01 | 8000 |
| 1005 | 2026-07-01 | 1500 |
