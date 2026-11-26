## Data dictionary

The data was collected at individual plots across two sampling years: 2008 and 2014

Some plots were sampled in both years while others were only sampled in one year

Only plot-year combinations with observations across all 4 source datasets (WoodyDebris, DeclineIndex, InvasivePlant, TreeRegeneration) were kept

For this reason, Plot2 was dropped due to missing Diameter Debris (cm) values.

#### The final dataset contains 101 distinct plots from 143 plot-year observations

## Variables

| Variable | Definition | Units | 
| --- | --- | --- |
| Plot | Unique plot number of plot sampled | Character |
| Year | Year of sampling | 2008, 2014 |
| NativeSeedlings | Total abundance of native seedlings for each plot year combination  | Number of seedlings |
| invs_in_plot | Indicates whether an invasive species was detected inside the plot | TRUE = present, FALSE = absent |
| invs_walk | Indicates whether an invasive species was detected on the walk to plot | TRUE = present, FALSE = absent |
| CWD_sum | Sum of Diameter debris (cm) for each plot year combination | cm |
| Decline Index average | Average decline index   | % |


