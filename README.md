# STM Analysis of Affordability and Neighborhood Stress

## Overview
This project uses Structural Topic Modeling (STM) to analyze open-ended survey responses about affordability and neighborhood conditions. 

Instead of forcing responses into predefined categories, the goal is to understand how people describe their experiences in their own words—and how different challenges show up together.

## Data
The analysis uses a synthetic dataset designed to reflect patterns in real survey responses while protecting confidentiality. The workflow mirrors a real research project, but no sensitive data is included.

## Approach
- Clean and preprocess open-ended text responses
- Fit STM models across multiple values of K (3–7)
- Evaluate model fit using diagnostic metrics (held-out likelihood, residuals, semantic coherence)
- Select K based on both model performance and interpretability
- Label topics using FREX and lift

## Key Findings
- The topics are not fully distinct categories—there is substantial overlap across them
- Many responses reference multiple challenges at once (e.g., housing, food, transportation)
- Housing and food-related burdens are both the most common and the most widely embedded across responses
- Other themes, like access to jobs and services, appear less often as dominant topics but still show up as contributing factors

## Why this matters
This analysis highlights a limitation of topic modeling in this context: people don’t experience issues in isolation. Instead, responses reflect overlapping, multi-dimensional challenges, which means topics are better interpreted as different *ways of experiencing* the same underlying conditions.

## Tools
R (tidyverse, stm, ggplot2)

## Notes
This project is adapted from a real-world research workflow. All data used here is synthetic.
