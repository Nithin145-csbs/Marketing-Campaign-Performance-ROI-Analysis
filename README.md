# Marketing ROI & Budget Optimization

## Executive summary
A simulated e-commerce business allocates INR 1,000,000 per month across five marketing channels. This portfolio case study evaluates acquisition efficiency and contribution-based marketing ROI and proposes a budget-neutral reallocation. The dataset is synthetic, not actual campaign performance.

## Files
- `Campaign_Data.csv`: five channel-level records for one illustrative month.
- `Marketing_ROI_Model.xlsx`: editable Excel model with Campaign Analysis and Budget Scenario sheets, formula-driven KPIs and allocation chart.
- `Marketing_Analysis.sql`: MySQL table creation, sample inserts and KPI queries.

## Metric definitions
- Conversion rate = new paying customers / attributed visits.
- Marketing-only CAC = marketing spend / unique new paying customers.
- ROAS = attributed net sales / spend.
- Marketing ROI = (net sales × contribution margin − marketing spend) / marketing spend.
- Contribution margin before marketing = 40% (assumption).
- Assume each customer and their revenue are attributed to one channel; no duplicated credit.

## Results

| Channel | Spend (INR) | Conversion rate | CAC (INR) | ROAS | ROI | Proposed spend (INR) |
|---|---:|---:|---:|---:|---:|---:|
| Google Search | 300,000 | 4.00% | 250.00 | 4.80x | 92.00% | 350,000 |
| Meta Ads | 250,000 | 2.00% | 250.00 | 4.00x | 60.00% | 270,000 |
| Email Marketing | 100,000 | 4.00% | 125.00 | 9.60x | 284.00% | 180,000 |
| Affiliate Marketing | 150,000 | 3.00% | 333.33 | 3.60x | 44.00% | 150,000 |
| Display Ads | 200,000 | 1.00% | 500.00 | 2.00x | -20.00% | 50,000 |

## Recommendations
1. Email: increase from INR 100,000 to 180,000; pilot opt-in acquisition and prospect nurturing campaigns. Check that customers are truly new and email reach can expand.
2. Google Search: increase from INR 300,000 to 350,000; prioritize high-intent non-brand keywords with positive incremental contribution.
3. Meta: increase from INR 250,000 to 270,000; test creative and audience targeting. Maintain affiliate spend at INR 150,000 and monitor partner quality.
4. Display: reduce from INR 200,000 to 50,000; retain a controlled awareness/remarketing test and measure assisted conversions using holdouts.

## Budget scenario
The revised plan totals INR 1,000,000. Retained spend keeps baseline revenue and customer yield per rupee; additional spend is assumed to earn 80% of baseline yield. Cuts are modeled proportionally. Margin remains 40%.

| Metric | Baseline | Scenario |
|---|---:|---:|
| Customers | 3,850 | 4,286 |
| Attributed revenue (INR) | 4,340,000 | 4,910,400 |
| CAC (INR) | 259.74 | 233.32 |
| Net marketing contribution (INR) | 736,000 | 964,160 |
| Marketing ROI | 73.60% | 96.42% |

Incremental net contribution = INR 228,160 per month. This is a conditional scenario, not a forecast or mathematically proven optimum.

## Validation and implementation
Open the workbook and edit blue cells for input data, budget and incremental efficiency. Confirm that the budget remaining is zero and review the scenario outputs. Run the SQL in MySQL on a new schema (the script creates and populates a campaigns table).

Pilot the reallocation in stages over one month. Use unique customer IDs, consistent attribution windows, contribution margin by product, holdout tests and spend caps. Review incremental CAC, net contribution and conversion quality weekly. Reallocate further only if actual marginal returns justify it.

## Limitations
Synthetic input figures and assumed margins, capacity and attribution. No actual customer-level data, long-term value, cross-channel effects, overhead costs or incrementality tests. SQL has not been executed in MySQL. The Excel calculations were inspected and checked for formula errors. No native Power BI dashboard is included.
