# X5 Retail Hero - SMS Campaign A/B Test Analysis
 
## Business Question
X5 Retail Group ran a promotional SMS campaign, randomly assigning customers to either receive a marketing SMS(treatment) or not (control), then tracked whether each customer made a purchase.
 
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




