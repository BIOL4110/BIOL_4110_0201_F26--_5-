## Notes

## Native seedling abundance
Native seedling abundance represents the total number of native tree seedlings within each plot-year combination.

Native status was assigned using https://www.ontario.ca/page/tree-atlas#list-native-trees-ontario

Species identified as native were included in the abundance calculations

Dead or decomposing trees which were not identifiable were excluded from calculations

If you'll notice, the source dataset TreeRegeneration only contained native species, thus unnecessary to confirm native status. For our purposes, simply dropping NA values would be sufficient

## Invasive Presence

Invasive presence was summarized by plot-year combinations and assigned to a binary variable

TRUE = at least 1 invasive species was recorded

FALSE = no invasive species were recorded present

If no invasive species were detected across all three sampled areas (AccessPoint, WalktoPlot, InsidePlot), the researchers chose to record this as a comment: "No invasive species observed at access, along trail or in plot", in the notes instead of filling in "absent" in all three rows. As such, NA = absent or FALSE

Presence was determined using any() so that a plot was classified as present if at least 1 invasive species was present either InsidePlot (invs_in_plot) or on WalktoPlot (invs_walk)

## CWD debris

Coarse woody debris (CWD) was calculated by summing the diameter debris (cm) in each plot-year combination. 

If no diameter debris was observed in a plot, the data was stored as the comment: "No debris recorded". NA was thus calculated as 0

## Decline Index average

The average decline index values for each plot-year combination

No changes were made to the original decline index column in OFBN_DeclineIndex




