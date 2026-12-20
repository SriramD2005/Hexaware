# Bank Loan Portfolio - Join Selection

| Report | Join |
|---|---|
| Overdue loans and borrower | INNER |
| Loans across branches | INNER + GROUP BY |
| Guarantors who are borrowers | Self join through Customer |
| Branches with no loans | LEFT |
| Loans with borrower and branch | INNER |
| Repayment totals per loan | LEFT |
| Branch totals including empty branches | LEFT |
| Recent-repayment check | EXISTS + NOT EXISTS |

| Exposure form | SQL form |
|---|---|
| Branch-average exposure | Correlated scalar subquery |
| Same result | Uncorrelated derived aggregate joined by branch |
