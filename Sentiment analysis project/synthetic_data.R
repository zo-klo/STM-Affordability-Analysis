# generate_synthetic_data.R
# Generate synthetic survey data for public use
# Uses overlapping phrase banks rather than pre-labeled themes

library(tidyverse)
library(stringr)

set.seed(1234)


# 1Set sample size
n <- 500


#Generate respondent metadata

synthetic_data <- tibble(
  uid = 1:n,
  age = sample(
    18:85,
    size = n,
    replace = TRUE,
    prob = dnorm(18:85, mean = 40, sd = 15) #ages cluster around 40- change if wanted (mean = _)
  ),
  race = sample(
    c("White", "Black", "Hispanic", "Asian", "Multiracial/Other"),
    size = n,
    replace = TRUE,
    prob = c(0.30, 0.24, 0.24, 0.12, 0.10)
  ),
  sex = sample(
    c("Woman", "Man", "Nonbinary"),
    size = n,
    replace = TRUE,
    prob = c(0.50, 0.46, 0.04)
  ),
  income = sample(
    c("<25k", "25k-49k", "50k-74k", "75k-99k", "100k+"),
    size = n,
    replace = TRUE,
    prob = c(0.20, 0.28, 0.22, 0.15, 0.15)
  ),
  relig = sample(
    c("Christian", "Jewish", "Muslim", "Unaffiliated", "Other"),
    size = n,
    replace = TRUE,
    prob = c(0.38, 0.08, 0.06, 0.40, 0.08)
  ),
  res_type = sample(
    c("Rent", "Own", "Temporary/Shared"),
    size = n,
    replace = TRUE,
    prob = c(0.55, 0.30, 0.15)
  ),
  hh_child = sample(c(0, 1), size = n, replace = TRUE, prob = c(0.62, 0.38)),
  hh_child_young = sample(c(0, 1), size = n, replace = TRUE, prob = c(0.78, 0.22)),
  below_poverty_bi = sample(c(0, 1), size = n, replace = TRUE, prob = c(0.68, 0.32)),
  disab_no = sample(c(0, 1), size = n, replace = TRUE, prob = c(0.18, 0.82)),
  not_eng = sample(c(0, 1), size = n, replace = TRUE, prob = c(0.85, 0.15)),
  zip = sample(
    c("37402", "37403", "37404", "37405", "37406", "37407",
      "37408", "37409", "37411", "37412", "37415", "37421"),
    size = n,
    replace = TRUE
  )
)
# 3. Create phrase banks- overlapping language, not discrete themes

cost_phrases <- c(
  "prices keep rising",
  "everything costs more than it used to",
  "groceries are too expensive",
  "it is hard to keep up with bills",
  "my paycheck does not go as far",
  "basic necessities are harder to afford",
  "the cost of living feels overwhelming"
)

housing_phrases <- c(
  "rent keeps going up",
  "it is hard to find stable housing",
  "my apartment needs repairs",
  "housing feels overcrowded",
  "landlords are not addressing problems",
  "it is difficult to stay in the neighborhood",
  "affordable housing options are limited"
)

transit_phrases <- c(
  "public transit is unreliable",
  "it takes too long to get where i need to go",
  "bus service is inconsistent",
  "transportation problems make daily life harder",
  "it is difficult to reach jobs and services",
  "sidewalks and crossings need improvement"
)

safety_phrases <- c(
  "traffic feels dangerous",
  "drivers speed through the area",
  "i do not feel safe outside at night",
  "public spaces feel neglected",
  "reckless driving is a major concern",
  "the neighborhood does not always feel safe"
)

food_access_phrases <- c(
  "healthy food is hard to find nearby",
  "there are not enough affordable grocery options",
  "fresh produce is limited in nearby stores",
  "stores nearby do not have enough healthy options",
  "food shopping takes extra time and money",
  "it is hard to find quality groceries close to home"
)

health_stress_phrases <- c(
  "this creates stress for my household",
  "it affects my mental health",
  "it makes daily life harder",
  "it affects my family every week",
  "it adds pressure to everything else",
  "it is one of the biggest challenges i face"
)

community_phrases <- c(
  "the neighborhood needs more investment",
  "local leaders do not seem to pay enough attention",
  "services in the area feel limited",
  "families in this area need more support",
  "it feels like resources are unevenly distributed",
  "the community needs more consistent support"
)

# language variation / framing
starter_phrases <- c(
  "one issue i deal with is that",
  "a major problem in my area is that",
  "what affects me most is that",
  "something i worry about is that",
  "one of the biggest challenges for my household is that",
  "in my neighborhood"
)

connector_phrases <- c(
  "and",
  "also",
  "on top of that",
  "at the same time",
  "because of that",
  "which means"
)

closing_phrases <- c(
  "it has gotten worse over time",
  "it affects my day to day routine",
  "it makes planning for the future difficult",
  "it impacts my family more than people realize",
  "it feels like there are no easy solutions",
  "it has become a constant source of stress"
)


# Helper function to sample issue banks with some demographic tendencies

choose_issue_banks <- function(income, res_type, hh_child, below_poverty_bi, age) {
  banks <- c("cost", "health_stress")
  
  # More likely additions depending on characteristics
  if (income %in% c("<25k", "25k-49k") || below_poverty_bi == 1) {
    banks <- c(banks, "housing", "food_access")
  }
  
  if (res_type == "Temporary/Shared") {
    banks <- c(banks, "housing", "transit")
  }
  
  if (hh_child == 1) {
    banks <- c(banks, "food_access", "community")
  }
  
  if (age < 35) {
    banks <- c(banks, "housing", "transit")
  }
  
  if (age >= 45) {
    banks <- c(banks, "safety", "community")
  }
  
  
  # Always allow some general variety
  banks <- c(banks, "safety", "community", "transit")
  
  # Sample 2 or 3 unique banks (responses shoudl contain multiple themes to be realistic)
  sample(unique(banks), size = sample(2:3, 1), replace = FALSE)
}


# Helper to draw one phrase from a named bank

draw_phrase <- function(bank_name) {
  switch(
    bank_name,
    cost = sample(cost_phrases, 1),
    housing = sample(housing_phrases, 1),
    transit = sample(transit_phrases, 1),
    safety = sample(safety_phrases, 1),
    food_access = sample(food_access_phrases, 1),
    health_stress = sample(health_stress_phrases, 1),
    community = sample(community_phrases, 1)
  )
}


#Generate synthetic open-ended response
generate_response <- function(income, res_type, hh_child, below_poverty_bi, age, not_eng) {
  chosen_banks <- choose_issue_banks(
    income = income,
    res_type = res_type,
    hh_child = hh_child,
    below_poverty_bi = below_poverty_bi,
    age = age
  )
  
  issue_phrases <- map_chr(chosen_banks, draw_phrase)
  
  #Slightly simpler wording for some responses
  use_simple_style <- (not_eng == 1 && runif(1) < 0.50)
  
  if (use_simple_style) {
    response_parts <- c(
      sample(issue_phrases, size = 1),
      sample(issue_phrases[issue_phrases != issue_phrases[1]], size = 1),
      sample(health_stress_phrases, size = 1)
    )
    response_parts <- unique(response_parts)
    response <- paste(response_parts, collapse = ". ")
  } else {
    starter <- sample(starter_phrases, 1)
    connector <- sample(connector_phrases, 1)
    closing <- sample(closing_phrases, 1)
    
    response <- paste(
      starter,
      issue_phrases[1],
      connector,
      issue_phrases[2],
      if (length(issue_phrases) >= 3) paste(connector, issue_phrases[3]) else "",
      ".",
      sample(health_stress_phrases, 1),
      ".",
      closing
    )
  }
  
  response %>%
    str_replace_all("\\s+", " ") %>%
    str_trim()
}


#Apply response generation rowwise
synthetic_data <- synthetic_data %>%
  rowwise() %>%
  mutate(
    stressors = generate_response(
      income = income,
      res_type = res_type,
      hh_child = hh_child,
      below_poverty_bi = below_poverty_bi,
      age = age,
      not_eng = not_eng
    )
  ) %>%
  ungroup()


# Create a survey date

synthetic_data <- synthetic_data %>%
  mutate(
    survey_date = sample(
      seq.Date(as.Date("2025-09-01"), as.Date("2025-11-30"), by = "day"),
      size = n,
      replace = TRUE
    )
  ) %>%
  relocate(survey_date, .after = uid)


#Save outputs
#create new folder "data"
dir.create("data", showWarnings = FALSE)

#create csv
write_csv(synthetic_data, "data/synthetic_survey_responses.csv")


#Quick checks
glimpse(synthetic_data)
print(head(synthetic_data$stressors, 10))
print(count(synthetic_data, income))
print(count(synthetic_data, res_type))