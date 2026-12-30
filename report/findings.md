CivicPulse – Findings Report

1. Executive Summary – Answer to the Client's Question
Rural consumers did not consistently meet the permitted 24-hour restoration standard. In the analysed docket data, 50 out of 266 rural dockets were beyond the standard. Urban consumers had 397 out of 738 dockets beyond the 4-hour standard. Unallocated dockets also showed poor performance, with 20 out of 32 beyond standard. These results indicate service delays in both rural and urban areas. A widening or narrowing rural–urban gap cannot be confirmed without verified monthly trend figures.

2. Scope and Data
Reporting period: November 2025 – October 2026
Data source: VUVL monthly docket files
Exclusions: Billing, new connections and TEST records

3. Rural and Urban Restoration Performance
Rural areas recorded 266 dockets, of which 216 met the applicable service standard and 50 breached it. The compliance rate was 81.2%.
Urban areas recorded 738 dockets, of which 341 met the applicable service standard and 397 breached it. The compliance rate was 46.2%.
Unallocated dockets recorded 32 complaints, with 12 meeting the standard and 20 breaching it. The compliance rate was 37.5%.
Urban areas showed a higher number of service standard breaches than rural areas.

4. Subdivision-wise Performance
The subdivision-wise analysis identified the highest number of service standard breaches in the following areas:
SAONER: 141 breaches out of 162 complaints.
UMRED: 114 breaches out of 130 complaints.
SITABULDI: 103 breaches out of 166 complaints.
These subdivisions require priority attention to improve complaint resolution performance.

5. Rural–Urban Performance Trend
The available overall results show that rural areas had an 81.2% service standard compliance rate, while urban areas had a 46.2% compliance rate.
This indicates that urban areas performed less effectively than rural areas during the analysed period. However, the available verified monthly trend figures are not sufficient to confirm whether the rural–urban performance gap is widening or narrowing over time.

6. Weekly Docket Position
Week: 3 November – 9 November 2025
Subdivision  Brought Forward  Logged  Closed  Pending  Pending Beyond Standard
Butibori      7                21       18      10       8
Dharampeth    4                36       31       9       8
Gandhibagh    3                35       30       8       8
Hingna        5                36       30       11      9
Kamptee       4                39       25       18      15
Katol         5                24       14       15      14
Mahal         6                44       33       17      16
Manewada      7                30       18       19      18
Nandanvan     7                40       35       12      12

Remarks / Feeder Faults

7. Monthly Standards of Performance Statement
Nature of Complaint  Received  Within Standard  Late  Pending   % Within Standard 

8. Charts and Visual Evidence
The following charts provide visual evidence of complaint volume, service standard performance and compliance across rural, urban and unallocated areas.
Chart 1: Total Dockets by Area Shows the total number of complaints recorded in each service area.
Chart 2: Service Standard Met vs Missed by Area Compares the number of complaints resolved within and beyond the applicable service standards.
Chart 3: Service Standard Compliance Rate Highlights the percentage of complaints resolved within the applicable service standards.
Additional Evidence: Subdivision-wise SLA Performance SAONER, UMRED and SITABULDI recorded the highest numbers of missed service standards in the analysed results.
## Visual Evidence
### Area Performance
[Area Performance](area%20performance.png)
### Standard Compliance
[Standard Compliance](Standard%20compliance.png)
### Subdivision Performance
[Subdivision Performance](Subdivision%20performance.png)

9. Limitations and Confidence
The analysis is based on the available VUVL docket records from November 2025 to October 2026. Some records contained missing or inconsistent dates, blank subdivision names, and variations in complaint categories. Duplicate complaints and invalid TEST records were handled during data cleaning.
Unallocated records were reported separately because their subdivision information was missing. The findings are based only on available and valid records. Therefore, results should be interpreted with these data quality limitations in mind.

10. Recommendations
[Recommendation 1]
[Recommendation 2]
[Recommendation 3]

11. Query References
The following SQL files and DuckDB queries were used to support the analysis:
1. SQL/dim_category.sql – Created the consumer category dimension.
2. SQL/fact_dockets.sql – Created the cleaned docket fact table.
3. SQL/daily_summary.sql – Generated daily subdivision-level summaries.
4. DuckDB SLA analysis queries – Used to calculate total dockets, service standards met and missed, compliance rates, and subdivision-wise SLA performance.
The findings are based on the available VUVL docket data for November 2025 to October 2026.

### Recommendations
Rural subdivisions should be monitored closely because 50 dockets did not meet the service standard.
Unallocated dockets should be reviewed and corrected to improve data quality and accurate reporting.
VUVL should regularly monitor subdivision-wise service performance and take corrective action where delays are high.

## Charts
### Chart 1: Total Dockets by Area
| Area | Total Dockets |
|---|---:|
| Rural | 266 |
| Unallocated | 32 |
| Urban | 738 |

### Chart 2: Service Standard Met vs Missed by Area
| Area | Met | Missed |
|---|---:|---:|
| Rural | 216 | 50 |
| Unallocated | 12 | 20 |
| Urban | 341 | 397 |

### Chart 3: Service Standard Compliance Rate
| Area | Compliance Rate |
|---|---:|
| Rural | 81.2% |
| Unallocated | 37.5% |
| Urban | 46.2% |

### Subdivision-wise SLA Performance
The analysis shows that SAONER recorded 141 missed SLA cases out of 162 complaints, followed by UMRED with 114 missed cases out of 130 complaints. SITABULDI recorded 103 missed cases out of 166 complaints.
These subdivisions require priority attention to improve complaint resolution performance.


### Monthly SoP Results – November 2025

Rural Performance

No Supply: Total 207 | Met 142 | Breached 44
Line Snapped: Total 7 | Met 3 | Breached 3
Meter: Total 22 | Met 19 | Breached 2
Street Light: Total 10 | Met 6 | Breached 4
Transformer: Total 10 | Met 3 | Breached 7
Voltage: Total 45 | Met 37 | Breached 4

Urban Performance

No Supply: Total 957 | Met 387 | Breached 463
Line Snapped: Total 53 | Met 22 | Breached 27
Meter: Total 143 | Met 97 | Breached 32
Street Light: Total 36 | Met 21 | Breached 13
Transformer: Total 60 | Met 30 | Breached 26
Voltage: Total 210 | Met 174 | Breached 9

Key Findings:
No Supply had the highest complaint volume in both areas.
Urban No Supply recorded 463 SoP breaches.
Rural Transformer recorded 7 breaches out of 10 complaints.

Note: Dockets without valid closure duration or an applicable target are excluded from SoP met/breached counts.
