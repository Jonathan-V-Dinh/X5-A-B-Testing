# X5 Retail Hero - SMS Campaign A/B Test Analysis
 
## Business Question
X5 Retail Group ran a promotional SMS campaign, splitting customers into a group that received a marketing SMS (treatment) and a group that didn't (control), then tracked whether each customer made a purchase afterward.
 
This project analyzes this real, already randomized experiment to answer:
**Did the SMS campaign cause a statistically and practically significant increase in purchase rate, and is the incremental revenue worth the cost of sending SMS messages at scale?**
 
## Dataset
Source: [X5 RetailHero](https://ods.ai/competitions/x5-retailhero-uplift-modeling)
Real transaction and customer data from X5 Retail Group, originally released for a Kaggle style uplift-modeling competition. Repurposed here for A/B testing.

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
 
### Unit of Ranomization
Unit = individual client (`client_id`). Entry into the experiment doesn't require reaching some intermediate step (where dilution is a risk). The SMS is sent directly to the client, so every assigned client is immediately counted in the experiment.

### Which Statistical Test?

- **Primary:** Two-proportion z-test on purchase rate (binary outcome, two independent groups), α = 0.05, two-tailed.
- **Secondary:** Welch's t-test on mean revenue per client (continuous outcome), computed across the full population in each group. α = 0.05

Both are pre-specified before running any analysis (Looking through data). Primary decides "did it work," secondary adds "did it matter financially."

### MDE / Power Analysis

Sample size was already fixed before I received the data, so this wasn't used to design the test. Instead, the observed effect size will be compared directly against the ROI "break even point" to judge whether the effect found is large enough to be worth the cost of implementation.




note about unknown being the most common in gender

The experiment includes ~50% of the total client base (200,039 of 400,162). Whether this subset was randomly sampled from the full population, and thus generalizable, or selected on some other criteria, is not confirmed from available documentation.

Add note about SRM results

add in that the data was in fact randomized experiement of loyalty members.

add notes about the segmentation