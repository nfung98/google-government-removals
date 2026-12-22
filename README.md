# Law or policy? How Google classifies government removal requests

*When governments ask Google to remove content, how often does Google record the removal as legal versus policy-classified? An analysis of Google's Transparency Report data, January 2019 to June 2026.*

[![Dashboard preview](docs/dashboard_preview.png)](https://app.powerbi.com/view?r=eyJrIjoiOTRhMzUxNWEtZjgwYi00MDhlLThkZTktMmQxNmYwNmU2NWJmIiwidCI6IjBhYjVjYTkyLThiNzEtNDJkMS1iNWQwLTYxY2JlZGY0ODE3MiJ9)

[**Explore the interactive dashboard**](https://app.powerbi.com/view?r=eyJrIjoiOTRhMzUxNWEtZjgwYi00MDhlLThkZTktMmQxNmYwNmU2NWJmIiwidCI6IjBhYjVjYTkyLThiNzEtNDJkMS1iNWQwLTYxY2JlZGY0ODE3MiJ9) · [**Read the full write-up**](docs/WRITEUP.md) · [**Dashboard PDF**](docs/dashboard.pdf)

## The question

Google records each government-requested removal as either **legal** (Google's "Removed – Legal": removed for legal reasons; Google says it typically removes or restricts such content only in the country where it is deemed illegal) or **policy-classified** (Google's "Removed – Policy": removed for violating Google or YouTube rules; Google says it removes or restricts such content globally). How often does each happen, and who asks?

## How to read the numbers

- **Unit:** Items (individual URLs, videos, posts, and similar), as Google counts them. Items are not unique pieces of content: the same content can be requested more than once, and a follow-up request on a different day counts as a new request.
- **Two bases:** The **policy-classified share** is always a share of **removals**. Country shares are shares of **items requested**. Each figure below says which.
- **Google's labels:** Legal and policy-classified reflect Google's classification of each removal, not what the requester asked for.
- **Rounding:** Percentages may not sum exactly because of rounding.

## Key findings

- **Two countries shape the totals.** Russia accounts for 53.8% of items requested and South Korea for 14.0%. Across all countries, 8.2% of removals were policy-classified; excluding Russia, the policy-classified share rises to 17.8%, and excluding both countries, it falls to 5.6%.
- **Police and military removals were policy-classified far more often than court removals:** 40.0% of removals at police and military request, against 3.0% of removals at court request. *A possible explanation, not tested here: court orders typically address whether content is unlawful, while police may more often flag content that breaks Google's own rules without a court finding.*
- **The U.S. is typical on policy-classified share (4.5% of U.S. removals), while South Korea (39.1%) and Australia (50.1%) stand apart.** In South Korea, 94.9% of policy-classified removals cite privacy and security. In Australia, privacy (47.3%) and obscenity or nudity (37.7%) make up 85.0% of policy-classified removals.
- **About a third of items not removed were closed as "No Action Taken - Other."** Excluding Russia, 40.1% of requested items were not removed. About a third of those (14.4% of requested items) were closed as "No Action Taken - Other," a category that also includes duplicate items. The rest were "Not Enough Information" (12.8%), "Content Already Removed" (8.8%), or "Content Not Found" (4.0%).

See the [write-up](docs/WRITEUP.md) for the full findings, methods, and recommendations.

## Peer countries

The U.S. is compared with the 11 other G20 members rated Free in Freedom House's *Freedom in the World 2026*: Argentina, Australia, Brazil, Canada, France, Germany, Italy, Japan, South Africa, South Korea, and the United Kingdom. South Africa (158 items requested) is left out of percentage comparisons because its shares are unstable, but is included in per-capita volume.

## Limits

- **Self-reported and self-classified.** All figures come from Google, and the legal/policy split is Google's own judgment.
- **Not every request is captured.** Google says requests made through web forms, where it cannot identify the requester, are generally not included. Government-ordered service blocks, child sexual abuse imagery, YouTube restrictions such as age limits, and individuals' "right to be forgotten" requests are also outside this data.
- **Counts, not content.** The data shows how many items were requested and what happened to them, not what they contained or whether removal was justified.

## What is in this repo

| Folder | Contents |
|---|---|
| `sql/` | SQL Server scripts, numbered in run order: database setup, import checks, cleaning view (`vw_removals`), country reference table, and the analysis queries behind each finding |
| `powerbi/` | Power BI report (`.pbix`) and report theme (`.json`) |
| `docs/` | Write-up, dashboard PDF, and preview image |

## Method

1. **Inspect:** Reviewed the CSV in Excel; the original download was kept untouched.
2. **Load and validate (SQL Server):** Imported 30,040 rows and checked row counts, blank values, date coverage, and whether outcome columns add up to items requested.
3. **Clean (SQL views):** Limited to 2019 onward, when Google reports requester types and the legal/policy split; grouped 10 requester types into five groups; fixed a category spelling; kept items with no recorded outcome as their own category.
4. **Analyze (SQL):** Country shares, requester groups, peer comparisons, reasons, and outcomes.
5. **Visualize (Power BI):** DAX measures checked against the SQL results; seven story pages, an About page, a country drillthrough, and a toggle to include or exclude Russia and South Korea.

**Tools:** SQL Server 2025, SQL Server Management Studio, Power BI Desktop, DAX, Excel.

## To reproduce

1. Download the government removal requests CSV from [Google's Transparency Report](https://transparencyreport.google.com/government-removals/overview).
2. In SQL Server Management Studio, run `sql/01_create_database.sql` to create the `GoogleRemovals` database.
3. Import the CSV into `GoogleRemovals` with the **Import Flat File** wizard. Name the table **`raw_removal_requests`** (schema `dbo`), set text columns to `nvarchar(MAX)` and number columns to `int`, and allow nulls. The later scripts depend on this table name.
4. Run scripts 02 through 16 in numbered order. Script 06 creates the `vw_removals` view and script 13 creates the `country_reference` table.
5. Open `powerbi/google_removals_dashboard.pbix` in Power BI Desktop, go to **Transform data → Data source settings**, point the source to your SQL Server instance and the `GoogleRemovals` database, then **Refresh**.

## Data sources and reuse

- [Google Transparency Report: Government requests to remove content](https://transparencyreport.google.com/government-removals/overview) (downloaded December 2026)
- [Google Transparency Report FAQ](https://support.google.com/transparencyreport/answer/7347744) (definitions and limits)
- [Freedom House: Freedom in the World 2026](https://freedomhouse.org/countries/freedom-world/scores) (peer selection)
- [World Bank: Internet users](https://data.worldbank.org/indicator/IT.NET.USER.ZS) and [population](https://data.worldbank.org/indicator/SP.POP.TOTL), 2024 (per-capita figures)

Google's data is not redistributed in this repo; download it from the source above. 

## AI assistance

I used Claude Opus 5.5 (Anthropic) in December 2026 as a tutor, reviewer, and copyeditor throughout this project. I wrote the first draft of every SQL query and DAX measure myself. When code failed or did not behave as expected, I used Claude to explain approaches, provide examples, and troubleshoot errors, and I incorporated some of its suggested fixes. Claude also suggested dashboard layouts and gave feedback on the README and dashboard annotations. I chose the questions and the peer group, verified every figure against the SQL results and Google's definitions, reviewed every draft of the code and write-up, and made the final decisions on findings and wording. I take full responsibility for the final content. 

## About

Nicole Fung, PhD, CIPP/US, AIGP. Federal policy writer and editor with a background in emergency management, working toward privacy, AI governance, and Trust & Safety policy. I use data to test policy claims and turn findings into clear recommendations. [LinkedIn](https://www.linkedin.com/in/nicole-fung-phd)

---

This is an independent project using public data. It does not reflect the views of my employer.
