# STM Analysis of Affordability and Neighborhood Stress

A text analysis project exploring how people describe overlapping affordability challenges in open-ended survey responses.

## Overview

This project uses Structural Topic Modeling (STM) to analyze synthetic survey responses about affordability, housing, food access, neighborhood conditions, and access to services.

Rather than forcing responses into predefined categories, the goal is to understand how people describe their experiences in their own words—and how multiple challenges appear together within the same response.

## Data

The dataset used here is **synthetic**. It was created to mirror the structure and patterns of a real survey workflow while protecting confidentiality.

## Methods

The analysis includes:

- text preprocessing and standardization
- STM model selection using diagnostic metrics across K = 3–7
- topic interpretation using representative responses, FREX, and lift
- comparison of dominant topics, topic strength, and threshold-based topic presence
- analysis of cosine similarity between each of the 5 topics

## Key Findings

- The topics are **not fully distinct categories**; many responses reference multiple challenges at once.
- **Housing and food access burdens** are both the most common dominant topic and the most widely embedded theme across responses. It also shares the most cosine similarity to other topics, across topics
- Topics related to **jobs and services** appear less often as the main focus, but still show up as important contributing factors within broader narratives of hardship.


## Example Results

### Dominant Topic Distribution

<img width="3600" height="1800" alt="dominant_topics" src="https://github.com/user-attachments/assets/59bd20dd-befe-436e-8f49-d151a9a3c43a" />
“Overlapping Housing and Food Access Burdens” was the most common dominant topic, followed by “Daily Life Impacts and Changes Over Time.” This suggests that respondents were more likely to emphasize the most immediate and tangible effects of hardship than broader upstream conditions. In other words, direct experiences of affordability strain are more salient in open-ended responses than the structural barriers and conditions that help shape those outcomes.

### Share of Responses with Substantial Topic Presence (≥ 25%)

<img width="3600" height="1800" alt="frequent_topics" src="https://github.com/user-attachments/assets/ca96e554-425f-4387-823a-deae70a19ae8" />
Looking beyond dominant topics, multiple themes frequently co-occur within the same response. Housing and food-related challenges appear in nearly half of all responses as a substantial component, reinforcing the idea that these concerns are deeply embedded in how respondents describe their experiences. 


### Cosine Similarity 

<img width="3600" height="1800" alt="frequent_topics" src="Sentiment analysis project/Visualizations/cosine_sim.png" />
Here we see the greatest similarity between concerns about: 1. daily life / change over time and concerns about access to food and housing; 2. leadership and landlord responsiveness and access to food and housing; 3. access to jobs and services and access to food and housing; 4. access to food and housing and local infrastructure/public safety; 5. local leadership and landlord responsiveness and daily issues/change over time 

Overall, topic 4 (concerns about access to food and housing) was more similar to other topics than those other topics were to each other; in other words, concern about food and housing share the most directionality with other concerns, while the other four topics share less similarity to each other; This aligns well with the earlier finding that nearly half of responses consisted of at least 25% concerns about food and housing, making them prominent even within documents for which they are not the dominant topic. Thus, concerns about food and housing are the most prominant and salient to respondents in this sample, sharing a great deal of overlap with every other topic, being the most common dominant topic, and frequently coming up across documents, even when it is not the most dominant topic.  

One exception to this is the link between concerns about leadership and concerns about change over time and daily life, which had high similarity scores (.45). At the same time, leadership shared the least similarity with concerns about infrastructure and jobs and services; These topics were the most dissimilar of any topics in the sample. This finding aligns with the earlier hypothesis that downstream effects of policy, leadership and infrastructure (eg. noticeable changes in food and housing prices or increasing burdens in daily life) are the most salient to respondents, as opposed to more abstract concerns about local leadership and landlords, jobs and services, or physical infrastructure, which are relatively decoupled from other concerns.

##########################

**Overall**: Individuals tend to describe their experiences in terms of immediate and tangible burdens such as housing costs, food access, and daily strain. Food and Housing burdens in particular permeated across topics, indicating that effective outreach should couch language in those terms; given the similarity between this topic and others, this strategy may be effective even for reaching respondents whose response fell under a different "dominant topic." 
This implies that effective outreach should anchor messaging in these lived experiences, translating upstream interventions into language that resonates with how people actually describe their challenges.


## Tools

- R
- tidyverse
- stm
- ggplot2

## Notes

This project is adapted from a real-world research workflow. All data used here is synthetic.
