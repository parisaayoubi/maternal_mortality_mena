# Maternal Mortality Trends in Conflict-Affected and Comparison Countries in the Middle East and North Africa (2000–2023)

# Maternal Mortality Trends in Conflict-Affected and Comparison Countries in the Middle East and North Africa (2000–2023)

## Overview

This project examines maternal mortality trends across selected countries in the Middle East and North Africa (MENA) between 2000 and 2023. Using maternal mortality ratio (MMR) estimates published by Our World in Data and derived from the World Health Organization's Global Health Observatory, I compared countries that experienced prolonged periods of armed conflict with a group of regional comparison countries.

The project was motivated by a broader interest in how conflict, political instability, and health system disruption shape population health outcomes over time. While maternal mortality is often discussed in relation to healthcare access and economic development, it is also deeply intertwined with war, displacement, governance, and the resilience of public institutions.

Two visualizations were produced. The first compares average maternal mortality ratios among conflict-affected and comparison countries. The second examines country-level trajectories to highlight variation that may be obscured by regional averages.

---

## Research Question

How have maternal mortality trends differed between conflict-affected and comparison countries in the Middle East and North Africa between 2000 and 2023?

---

## Data Source

Data were obtained from Our World in Data, which publishes maternal mortality ratio estimates derived from the World Health Organization's Global Health Observatory.

Maternal mortality ratio (MMR) is defined as the number of maternal deaths per 100,000 live births.

The dataset used in this project covers the period from 2000 to 2023 and was downloaded through Our World in Data's public data repository. According to the dataset documentation, the underlying estimates originate from the World Health Organization's Global Health Observatory.

All data cleaning, analysis, and visualization were conducted in R using the tidyverse package.

---

## Country Selection

### Conflict-Affected Countries

The following countries were classified as conflict-affected:

* Syria
* Yemen
* Iraq
* Libya

Each experienced prolonged periods of armed conflict, foreign intervention, civil war, or substantial political instability during the study period.

### Comparison Countries

The comparison group included:

* Jordan
* Lebanon
* Egypt
* Iran
* Tunisia
* Morocco
* Saudi Arabia
* Kuwait
* Qatar
* Oman
* United Arab Emirates

It's important to note that the distinction between conflict-affected and comparison countries should not be interpreted as a strict binary. Several countries in the comparison group experienced political instability, economic crises, refugee influxes, or localized security challenges. Lebanon and Iran, in particular, occupy positions that are more analytically complex than the label "comparison country" might suggest.

They were nevertheless retained within the comparison group because the objective was to contrast countries that experienced prolonged, large-scale armed conflicts with countries whose healthcare systems remained comparatively intact throughout most of the study period.

---

## Findings

### Long-Term Regional Progress

Maternal mortality declined substantially across nearly all countries included in the analysis. This pattern is consistent with broader improvements in maternal healthcare access, skilled birth attendance, emergency obstetric care, and health system capacity throughout the region.

The overall trajectory is encouraging. Across much of MENA, maternal mortality fell steadily between 2000 and 2023, reflecting decades of investment in maternal and child health.

### Persistent Differences Between Conflict-Affected and Comparison Countries

Despite improvements in both groups, conflict-affected countries consistently exhibited higher maternal mortality ratios throughout the study period.

The gap narrowed over time but never disappeared; countries affected by prolonged conflict began the study period with substantially higher mortality ratios and continued to experience poorer outcomes more than two decades later.

This finding is consistent with existing evidence demonstrating that conflict can disrupt healthcare delivery through the destruction of infrastructure, displacement of health workers, interruptions in medical supply chains, and reduced access to emergency obstetric care.

### The Influence of Yemen

Among the countries included in the analysis, Yemen consistently reported the highest maternal mortality ratios.

Its values remained substantially above those observed in Iraq, Libya, and Syria for much of the study period. Because the conflict-affected group contains only four countries, Yemen exerts considerable influence on group-level averages.

At the same time, Yemen's trajectory reflects the cumulative consequences of prolonged conflict, humanitarian crisis, food insecurity, and health system deterioration.

### A Regional Increase Around 2020–2021

One of the most notable findings in the dataset is a visible increase in maternal mortality around 2020–2021.

The increase appears across multiple countries and is not limited to those experiencing active armed conflict. Jordan, Lebanon, Iran, Libya, and Syria all demonstrate varying degrees of upward movement during this period.

This timing coincides with the COVID-19 pandemic.

Although this analysis cannot establish causation, the pattern suggests that disruptions associated with the pandemic may have temporarily reversed decades of progress in maternal health. Reduced healthcare access, delayed care-seeking, workforce shortages, and strained hospital systems likely affected maternal health outcomes across the region.

What makes this pattern particularly striking is that it appears across countries with very different political and economic circumstances, suggesting the presence of a broader regional or global shock rather than a country-specific phenomenon.

### Lebanon as an Intermediate Case

Lebanon occupies a particularly interesting position within the dataset.

Its maternal mortality trajectory remained substantially lower than those observed in Syria and Yemen, yet it experienced noticeable fluctuations during periods of political and economic instability. The country's trajectory serves as a reminder that health outcomes are shaped not only by warfare but also by economic collapse, governance crises, infrastructure failures, and prolonged institutional strain.

### Conflict Is Not the Sole Explanation

The country-level analysis demonstrates substantial variation within both groups.

Not all conflict-affected countries follow the same trajectory, nor do all comparison countries. This suggests that maternal mortality is influenced by a complex combination of factors, including conflict exposure, healthcare capacity, governance, economic conditions, demographic pressures, international assistance, and broader public health infrastructure.

Conflict is therefore an important explanatory factor, but not a sufficient one.

---

## The Absence of Palestine

One of the most notable observations during data collection was the absence of Palestine from the dataset used in this analysis.

Given Palestine's central role in discussions of conflict, displacement, humanitarian health, and regional politics, this omission warrants consideration.

Several explanations are possible. International datasets do not always classify Palestine in the same manner as sovereign states, and reporting practices may differ across organizations. In addition, the collection of maternal mortality data depends on administrative, demographic, and surveillance systems that may be affected by political fragmentation, movement restrictions, resource limitations, and ongoing conflict.

The absence of Palestine illustrates a broader challenge within global health research: populations experiencing some of the most significant humanitarian burdens are often among the most difficult to measure.

As a result, data availability should not be mistaken for political neutrality. The countries represented in international datasets are shaped not only by epidemiological realities but also by administrative and geopolitical ones.

Future analyses could explore maternal health outcomes in Palestine using alternative sources, including WHO regional reports, Palestinian Ministry of Health publications, and humanitarian health datasets.

---

## Limitations

Several limitations should be considered when interpreting these findings.

* Maternal mortality estimates are modeled rather than directly observed counts.
* Group classifications simplify complex political realities.
* Countries differ substantially in population size, healthcare capacity, and socioeconomic conditions.
* Group averages may obscure important country-level variation.
* The analysis is descriptive and cannot establish causal relationships.
* Missing data, including the absence of Palestine, limit the completeness of regional comparisons.
* For several countries included in this analysis, data collection occurred during periods of armed conflict, political instability, displacement, or health system disruption. Under these conditions, the collection of accurate demographic and health data becomes considerably more difficult, and estimates may be subject to greater uncertainty than those produced in more stable settings.

---

## Conclusion

Between 2000 and 2023, maternal mortality declined across most countries included in this analysis. However, countries affected by prolonged conflict consistently experienced higher maternal mortality ratios than regional comparison countries.

The results also suggest that conflict alone does not explain maternal health outcomes. Economic crises, health system resilience, demographic pressures, and region-wide disruptions such as the COVID-19 pandemic appear to have shaped maternal mortality trajectories across the region.

Taken together, these findings underscore the extent to which maternal health is influenced by political and social conditions beyond the healthcare sector itself. Maternal mortality is not only a measure of health system performance; it is also a reflection of stability, governance, infrastructure, and the capacity of societies to protect vulnerable populations during periods of crisis.
