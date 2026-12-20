# Insurance Policy Reporting - Expected Output

## SQL query 1: policies expiring in the next 30 days

| policy_id | policy_number | end_date |
|---:|---|---|
| 1003 | HM-003-EF | 2026-12-25 |
| 1006 | HM-006-KL | 2026-12-28 |
| 1002 | AU 002 CD | 2026-12-31 |
| 1001 | HL-001-AB | 2027-01-01 |

## SQL query 2: premium collected per product

| product_name | premium_collected |
|---|---:|
| Auto | 2400.00 |
| Home | 1000.00 |
| Life | 2700.00 |

## SQL query 3: customers with more than one active policy

| customer_id | customer_name | active_policy_count |
|---:|---|---:|
| 1 | Alice Green | 2 |

## SQL query 4: claim ratio per product

| product_name | claims_total | premium_total | claim_ratio_percent |
|---|---:|---:|---:|
| Auto | 100.00 | 2400.00 | 4.17 |
| Home | 500.00 | 1000.00 | 50.00 |
| Life | 600.00 | 2700.00 | 22.22 |

## SQL query 5: policies without claims

| policy_id | policy_number | customer_id |
|---:|---|---:|
| 1004 | AU-004-GH | 2 |
| 1006 | HM-006-KL | 4 |
| 1007 | AU-007-MN | 5 |

## SQL query 6: average premium by age band

| age_band | average_premium |
|---|---:|
| 18-29 | 400.00 |
| 30-44 | 825.00 |
| 60+ | 1500.00 |

## SQL query 7: monthly new policies

| policy_month | new_policy_count |
|---|---:|
| 2023-02-01 | 1 |
| 2024-01-01 | 1 |
| 2024-07-01 | 1 |
| 2025-05-01 | 1 |
| 2025-10-01 | 1 |
| 2026-01-01 | 1 |
| 2026-11-01 | 1 |

## SQL query 8: top agents by premium

| agent_id | agent_name | premium_total |
|---:|---|---:|
| 12 | Noah Patel | 2100.00 |
| 11 | Mira Shah | 2000.00 |
| 13 | Omar Reed | 1600.00 |
| 14 | Pia Cole | 400.00 |

## SQL query 9: masked policy numbers and policy age bands

| policy_id | masked_policy_number | policy_age_band | days_to_expiry | renewal_check_date |
|---:|---|---|---:|---|
| 1001 | HL*****AB | 2-4 years | 12 | 2027-01-19 |
| 1002 | AU*****CD | 0-1 years | 11 | 2027-01-19 |
| 1003 | HM*****EF | 2-4 years | 5 | 2027-01-19 |
| 1004 | AU*****GH | 0-1 years | -20 | 2027-01-19 |
| 1005 | HL*****IJ | 0-1 years | 25 | 2027-01-19 |
| 1006 | HM*****KL | 2-4 years | 8 | 2027-01-19 |
| 1007 | AU*****MN | 0-1 years | 334 | 2027-01-19 |

## MongoDB pipelines

Claims per status:

| status | claimCount |
|---|---:|
| rejected | 1 |
| settled | 4 |
| under_review | 1 |

Average settlement time:

| averageSettlementDays |
|---:|
| 4.75 |

Top damage categories:

| damageCategory | claimCount |
|---|---:|
| Fire | 2 |
| Theft | 2 |
| Water | 2 |
