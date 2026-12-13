# 1. Introduction
## 1.1 Problem statement and research motivation
Equine colic can require urgent medical or surgical management. Survival varies with the underlying condition and treatment circumstances. Proudman et al. (2002a) documented postoperative mortality and complications, illustrating the importance of understanding outcomes. This project investigates whether recorded survival differs between horses that received surgery and those that did not. Comparing these groups provides a descriptive measure of the association between treatment and outcome, rather than establishing the effectiveness of surgery.

## 1.2 The dataset
Dataset 145 is the Horse Survival Dataset distributed through Kaggle (yasserh, n.d.). The supplied CSV contains 299 records and 28 variables. The analysis uses surgery and outcome. Outcomes recorded as died or euthanized are combined into non-survival; lived indicates survival. All 299 records have valid values for these two variables.

## 1.3 Research question
Is there a statistically significant difference in survival proportions between horses receiving surgical treatment and horses not receiving surgical treatment?

## 1.4 Hypotheses
H0: The population survival proportions are equal in the two treatment groups (p1 = p2).
H1: The population survival proportions differ (p1 ≠ p2).
A two-sided test at the 5% significance level is used because either group could have the higher survival proportion.

Dataset: https://www.kaggle.com/datasets/yasserh/horse-survival-dataset
