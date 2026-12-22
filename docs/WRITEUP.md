# Law or policy? How Google classifies government removal requests



December 19, 2026 · Nicole Fung, PhD



Since 2019, Google has classified 8.2% of the items it removed at governments' request as policy-based rather than legal (390,940 of about 4.79 million removals). That aggregate conceals more than it reveals. Russia accounts for 54.8% of all removals, almost all classified as legal. Excluding Russia, the policy-classified share rises to 17.8%, mostly because of South Korea: excluding both Russia and South Korea, it falls to 5.6%. The distinction matters because [Google says](https://support.google.com/transparencyreport/answer/7347744) it typically removes or restricts access to content for legal reasons only in the country where it is deemed illegal, but removes or restricts access globally to content that violates its policies.



**How to read this data.** Every legal/policy figure here reflects Google's own classification (see "What the data cannot show"). Google defines "Removed – Legal" as "items removed for legal reasons" and "Removed – Policy" as "items removed for violating Google or YouTube Terms of Service and/or Community Guidelines." "Policy-classified share" always means the share of removals that Google classified as policy-based; other percentages are labeled as shares of items requested or of removals. Percentages may not sum exactly because of rounding. Peers are the 11 other G20 members rated Free by Freedom House.



## Key findings



**Two countries shape the totals.** Russia accounts for 53.8% of items requested since 2019 and South Korea for 14.0%, together about two-thirds. The top 15 countries account for 96.3% of items requested. About 99.8% of Russia's removals are classified as legal, so its volume pulls the global policy-classified share down to 8.2%.



**Police and military removals were classified as policy-based far more often than court removals.** When Google removed items at police and military request, it classified 40.0% of those removals as policy-based, against 3.0% of removals at court request, 3.8% of removals at government officials' request, and 2.1% of removals at regulators' request (7.1% for regulators excluding Russia). Two category details matter here: Google defines government officials' requests as personal ones, made by officials acting on their own behalf, and some court orders fall under "Other," so the Courts group does not cover every court order. Police and military requests also have the lowest removal rate, with 28.1% of requested items removed. The police and military figures include Russia; excluding it changes them (40.0% and 28.1%) by less than 0.1 percentage point.



**The U.S. is typical on policy-classified share, while South Korea and Australia are not.** The U.S. policy-classified share is 4.5%, and six of the 10 peers in that comparison fall between 1.8% and 7.8%. Australia's policy-classified share is 50.1% and South Korea's is 39.1%. On volume, the U.S. sits below the middle: it requests 64.3 items per million internet users per year, ranking eighth of 12 (the U.S. and all 11 peers) and below the peer median (Germany, 100.7). South Korea requests 2,869.7 items per million internet users per year.



**The reasons behind policy classifications differ by country.** In the data, reason and outcome are separate fields, so a request can cite privacy and still end in a policy-classified removal. In South Korea, 94.9% of policy-classified removals cite privacy and security. In Australia, privacy (47.3%) and obscenity or nudity (37.7%) make up 85.0% of policy-classified removals. Among the 76,274 policy-classified removals outside Russia and South Korea (Australia accounts for 8,482 of them), fraud (29.1%) and privacy (18.6%) lead, national security accounts for 6.5%, and government criticism is not among the 10 most-cited reasons.



**Google took no action on about a third of the items it did not remove.** Excluding Russia, 40.1% of requested items were not removed. As shares of all requested items outside Russia, 14.4% received no action, 12.8% lacked sufficient information, 8.8% had already been removed, and 4.0% could not be found. No action therefore accounts for about a third of the items not removed (14.4 of 40.1). Google's no-action category also counts duplicate items, so not every item in it reflects a decision to leave content up. Police and military requests most often lacked sufficient information (44.9% of their items, nearly half), and Google recorded no action on 15.6% of their items, close to the 14.4% overall.



## Data and methods



The analysis draws on Google's Transparency Report on government requests to remove content, downloaded in December 2026. The main file covers January 2011 to June 2026 (30,040 rows). This study uses January 2019 to June 2026 (21,466 rows): since 2019, Google has reported 10 requester types and the legal/policy distinction. Earlier rows distinguish only between executive and judicial requesters, and their policy column is zero throughout, so they do not record the legal/policy distinction.



The unit of measure is items, not requests. Because one request can span several rows, request counts may be double-counted.



Validation steps included the following:



* The imported table's 30,040 rows matched the row count of the source CSV.



* Outcome columns add up to items requested on all but 117 rows. In 78 of them, outcomes fall short: 80,932 items have no recorded outcome, 95.5% of them in four recent Russian rows, and these are kept as a separate category. In the other 39, outcomes exceed items by 583 in total, a negligible amount.



* Every dashboard measure was checked against the SQL results.



I grouped Google's 10 requester types into five groups: Courts (court orders directed at Google, court orders directed at third parties, and suppression orders), Regulators (data protection authorities, consumer protection authorities, and information and communications authorities), Police and military, Government officials, and Other. This grouping is a judgment call. Peers are G20 members rated Free in Freedom House's *Freedom in the World 2026* (checked December 17, 2026). South Africa is excluded from the percentage-share comparisons (the U.S. and 10 peers), where its 158 items make shares unstable, but included in per-capita volume (the U.S. and all 11). Per-capita figures use World Bank 2024 internet-user data (ITU) and population, applied to all years and expressed as items per million internet users per year over 7.5 years.



Cleaning and analysis were performed in SQL Server views, and the dashboard was built in Power BI with DAX measures, each verified against the SQL results. The dashboard includes a toggle to include or exclude Russia and South Korea, so readers can see how two countries shape the totals. [Explore the dashboard](https://app.powerbi.com/view?r=eyJrIjoiOTRhMzUxNWEtZjgwYi00MDhlLThkZTktMmQxNmYwNmU2NWJmIiwidCI6IjBhYjVjYTkyLThiNzEtNDJkMS1iNWQwLTYxY2JlZGY0ODE3MiJ9). The README included with Google's download did not match the file contents, so the files themselves were checked directly.

I used Claude Opus 5.5 (Anthropic) to explain approaches, troubleshoot SQL and DAX, and copyedit drafts. I verified all figures against the SQL results. See the "AI assistance" section of the README for details. 

Google shares many government notices with the Lumen database at Harvard. A sample check of South Korean and Australian cases against Lumen would be a useful next step, though only a spot-check, not a full validation.



## What the data cannot show



**Independence of the classification.** The legal/policy split is Google's own judgment, applied to each item. No second source confirms it.



**Justification.** The data counts items but does not show what they contained, so it cannot establish whether removals were warranted.



**Motive.** Governments' intent and any pressure applied do not appear.



**Identity within "Other."** Google defines "Other" as "government agencies and court orders that do not fall under any of the other categories," so the data cannot say who these requesters are.



**Excluded activity.** Government-ordered service blocks, child sexual abuse imagery, and YouTube restrictions are outside the data. Individuals' right-to-be-forgotten requests are reported separately, so individuals' privacy claims appear elsewhere; only government privacy requests are counted here.



**Reporting source.** The figures are self-reported by one company, and requester categories are Google's labels.



**Causation.** Country differences cannot be attributed to any one law, as the U.S. differs from its peers in many respects at once.



## Recommendations



**Break "Other" into named requester types.** The category accounts for 84.0% of South Korea's and 55.1% of Australia's policy-classified removals, the two peers with the highest policy-classified shares. Because Google says it removes or restricts access globally to content that violates its policies, knowing who is asking matters.



**Report the legal basis for legal removals.** The data gives broad reason categories, such as privacy and defamation, but not the statute behind a legal removal, so removals cannot be tied to specific laws. Naming the statute would show which laws drive removals and allow direct comparison of legal regimes.



## Expected vs. found



Hypotheses were recorded before the data was examined.



|Hypothesis|Finding|Verdict|
|-|-|-|
|Google classifies a larger share of removals as policy-based for police and government-official requests than for court requests, because courts carry formal legal authority|Police and military 40.0% vs. courts 3.0%; officials 3.8%|Confirmed for police and military; the causal explanation is untested. Officials are only marginally higher, and their requests are personal rather than official|
|Because the U.S. lacks right-to-be-forgotten laws that give individuals their own route, I expect U.S. governments to send more privacy-related requests per internet user than peers with such laws|U.S. eighth of 12 per internet user (64.3 items per million internet users per year); privacy share of requested items 4.1%, within the range of GDPR countries (Germany 7.3%, France 7.1%, U.K. 3.3%, Italy 1.3%); 2.7 privacy-related items per million internet users per year, below every GDPR peer (Italy 4.0, Germany 7.4, France 10.5, U.K. 16.3)|Not supported; privacy law likely acts through individuals' requests, which this data excludes|



Exploratory: Canada (16.1) and Japan (10.8) have national data protection laws yet request fewer items per million internet users per year than the U.S. (64.3), which suggests law alone does not explain the U.S. position.



## Sources



* [Google Transparency Report: Government requests to remove content](https://transparencyreport.google.com/government-removals/overview)
* [Google: What is a content removal request? (FAQ)](https://support.google.com/transparencyreport/answer/7347744)
* [Freedom House: Freedom in the World 2026 scores](https://freedomhouse.org/countries/freedom-world/scores)
* [World Bank: Individuals using the Internet (% of population)](https://data.worldbank.org/indicator/IT.NET.USER.ZS)
* [World Bank: Population, total](https://data.worldbank.org/indicator/SP.POP.TOTL)
* [Google: About Lumen](https://support.google.com/legal/answer/12158374)
* Related work: [Kieran Maynard's dashboard of the same dataset](https://kieranmaynard.com/google-removals.html) and [a study linking removal requests to democracy scores](https://www.degruyterbrill.com/document/doi/10.1515/omgc-2024-0020/html?lang=en)



---

*This is an independent project using public data. It does not reflect the views of my employer.*

