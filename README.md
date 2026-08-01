# X5 SMS A/B Test Analysis

 <img src="images/x5_logo.png" width="200">

## Business Question
X5 Retail Group ran a promotional SMS campaign, splitting customers into a group that received a marketing SMS (treatment) and a group that didn't (control), then tracked whether each customer made a purchase afterward.
 
This project analyzes this real, randomized experiment to answer:
**Did the SMS campaign cause a statistically and practically significant increase in purchase rate, and is the incremental revenue worth the cost of sending SMS messages at scale?**

## Brief Summary
The SMS campaign caused a **statistically significant 3.32 percentage point increase in purchase rate** (60.33% to 63.65%, p < 0.0001), though it did **not** significantly change average revenue per client.

Using a conservative Russian domestic SMS rate estimate (₽5/message), the campaign generated an estimated **₽4.48M in net incremental revenue overall** (~10x return on spend). But this aggregate number understates how much better the campaign performs when targeted at older customers specifically.
 
**By segment:** the increase was statistically significant across every age group tested except 18-24 year olds. Effect size and ROI both increased with age: **Aged 65+ customers showed the largest conversion increase (+5.9 percentage points) and the highest returns (17.83x ROI)**, followed by 50-64 (+4.25%, 12.90x ROI).
 
**Recommendation:** Prioritize SMS spend toward customers aged 35+, where the effect is both stronger and more reliably profitable, rather than sending the SMS to the entire customer base.

 
## Dataset
Source: [X5 RetailHero](https://ods.ai/competitions/x5-retailhero-uplift-modeling)
Real transaction and customer data from X5 Retail Group (Russian Company), originally released for a Kaggle style uplift-modeling competition. Repurposed here for A/B testing.

## Methodology/Work

### Is this worth testing? 
 
Yes, every SMS message a company sends has a small price, but sending out messages to thousands of customers can be extremely expensive. So before scaling a campaign like this to the full customer base, we need evidence it actually increases sales to the point of outweighing the costs.
 
### Hypothesis
 
- **H₀:** The SMS does not affect purchase rate.
- **H₁:** The SMS changes purchase rate.

### Metrics

- **Primary:** Did a customer make a purchase after the treatment window? (`target`)
- **Secondary:** Revenue per client *(available in this dataset)*; Average cart size, Time to purchase after SMS *(not available, I would add these if I had access to actually planning the experiment)*
- **Guardrail:** Refund rate, Unsubscribe rate, Complaint rate, App/loyalty churn *(none available in this dataset, these are what I'd track in a live deployment, called out here rather than skipped)*
 
### Unit of Randomization
Unit = individual client. Entry into the experiment doesn't require reaching some intermediate step (where dilution is a risk). The SMS is sent directly to the client, so every assigned client is immediately counted in the experiment.

### Which Statistical Test?

- **Primary:** Two-proportion z-test on purchase rate (binary outcome, two independent groups), α = 0.05, two-tailed.
- **Secondary:** Welch's t-test on mean revenue per client (continuous outcome), computed across the full population in each group. α = 0.05

Both are pre-specified before running any analysis (Looking through data). Primary decides "did it work," secondary adds "did it matter financially."

### MDE / Power Analysis

Sample size was already fixed before I received the data, so this wasn't used to design the test. Instead, the observed effect size will be compared directly against the ROI "break even point" to judge whether the effect found is large enough to be worth the cost of implementation.

### Sample Ratio Mismatch (SRM) Check
 
Before trusting any comparison between groups, the split itself was validated using a chi-square goodness of fit test against an expected 50/50 split.
 
**χ² = 0.0296, p = 0.8633** The split is statistically consistent with actual randomization. 
 
### Primary Test: Conversion Rate
 
**Test:** Two proportion z-test, α = 0.05
 
**z = 15.31, p < 0.0001** — reject H₀. 

Absolute Effect Size: **3.32 percentage point increase** 
Relative Effect Size : **5.51%**.
95% CI: [2.90, 3.75]
 
The SMS caused a statistically significant increase in purchase rate.
 
### Secondary Test: Revenue per Client
 
**Test:** Welch's t-test (unequal variance assumed), α = 0.05
 
**t = 1.41, p = 0.158** fail to reject H₀. No statistically significant difference in average revenue per client.
 
**Why this doesn't contradict the primary result** The ~3,276 incremental purchasers in the treatment group spent far less on average (~₽1,519 / ~$19) than a typical purchaser (~₽14,205 / ~$178). Makes me believe this SMS just pushes some "On the fence" customers to make small minor purchases. And when you average this small increase from 3,276 additional purchasers across a 100,000 person experiment, the results will be incredibly diluted and not big enough to yield a significant result. Because of this I wanted to see if this change was more severe within age groups and gender.
 
*(Using ~80 RUB/USD as an approximate conversion rate)*
 
### Segmentation
 
Conversion rate was re-tested within age and gender subgroups, with a Bonferroni correction applied (adjusted α = 0.00625) for the number of comparisons (8 total). Groups are 18-24, 25-34, 35-49, 50-64, 65+, Male, Female, Unknown.
 
**Result:** the SMS's effect was statistically significant in **every segment except 18-24 year olds** (p = 0.19). Effect size generally increased with age. The aged 65+ group showed both the largest z-statistic (10.78) and the largest raw conversion increase (+5.9 percentage points). Females showed a larger raw increase (+4.0 percentage points) than Males (+2.9 percentage points) or unknown genders (+2.9 percentage points), though all three were statistically significant.
 
The 18-24 group also had the smallest sample size of any age bucket (~6,800), so the lack of significance may partially reflect reduced statistical power rather than a true absence of an effect.
 
## Business Recommendation
 
### ROI Summary
 
**Assumption:** ₽5 per SMS (mid range Russian domestic bulk rate according to Google search)
 
| Metric | Value |
|---|---|
| Incremental purchasers | 3,276 |
| Incremental revenue | ₽4,976,766.40 |
| SMS cost (99,981 × ₽5) | ₽499,905.00 |
| Net ROI | ₽4,476,861.40 |
| ROI ratio | 9.96x |
 
Note: This reflects incremental *revenue*, not profit. True profit would depend on other costs.
 
### Different SMS price estimates
 
| Cost per SMS | Net ROI | ROI Ratio |
|---|---|---|
| ₽1.50 | ₽4,826,794.90 | 33.18x |
| ₽5.00 | ₽4,476,861.40 | 9.96x |
| ₽10.00 | ₽3,976,956.40 | 4.98x |
 

### ROI by Segment
| Segment | Increase in Purchase Rate (%) | Incremental Purchasers | Incremental Revenue | SMS Cost | Net ROI | ROI Ratio |
|---|---|---|---|---|---|---|
| 18-24 | 1.10 | 75.1 | ₽114,032.22 | ₽34,025 | ₽80,007.22 | 3.35x |
| 25-34 | 1.58 | 299.6 | ₽455,163.16 | ₽94,545 | ₽360,618.16 | 4.81x |
| 35-49 | 2.77 | 839.6 | ₽1,275,372.52 | ₽151,370 | ₽1,124,002.52 | 8.43x |
| 50-64 | 4.25 | 1,163.4 | ₽1,767,196.88 | ₽136,980 | ₽1,630,216.88 | 12.90x |
| 65+ | 5.87 | 875.4 | ₽1,329,768.34 | ₽74,565 | ₽1,255,203.34 | 17.83x |
| F | 4.03 | 1,485.8 | ₽2,256,966.91 | ₽184,555 | ₽2,072,411.91 | 12.23x |
| M | 2.93 | 490.0 | ₽744,333.89 | ₽83,625 | ₽660,708.89 | 8.90x |
| U | 2.90 | 1,342.6 | ₽2,039,342.57 | ₽231,725 | ₽1,807,617.57 | 8.80x |
 
### Recommendation
Continue or expand the SMS campaign. The conversion increase is large, highly significant, and holds across nearly every customer segment. Even with an extremely conservative SMS cost estimate, the SMS always has a significant ROI. However if the company is struggling on funds, I would recommend targeting older customers first, then working down in age as needed.
 
Two considerations for future testing
1. **The 18-24 segment** did not show a significant conversion increase, but it had a relatively small sample size. Would be worth to test this specific age group again with a larger sample.
2. **This is a revenue based, not profit based, recommendation**: a full margin analysis would significantly increase the accuracy of predicting the actual financial gain.
 
## Limitations
- No guardrail metric available in this dataset, If I made the experiment I would track these to ensure other import metrics don't drop
- No A/A test data available to validate the randomization mechanism beyond the SRM check.
- SMS cost and RUB/USD conversion are estimates based on general market prices, I don't know their exact costs
- ROI reflects incremental gross revenue, not profit
- Unknown was the largest group in the Gender Category.


## Tech Stack
- PostgreSQL for data storage and SQL analysis
- Python (pandas, scipy, statsmodels) for statistical testing
- Data sourced from the X5 RetailHero Kaggle dataset

### Small Note: purchases.csv was excluded from git because it's too large