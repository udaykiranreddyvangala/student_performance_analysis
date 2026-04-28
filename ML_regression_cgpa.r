# ============================================================
# 🤖 SIMPLE ML MODEL SCRIPT — CGPA PREDICTOR
# ============================================================

# Load required libraries
library(dplyr)
library(stringr)

# ------------------------------------------------------------
# Step 1: Load data and helper function
# ------------------------------------------------------------
df <- read.csv("/Users/udaykaransingh/Desktop/cleaned_student_survey.csv", stringsAsFactors = FALSE) # nolint

# Helper function to convert "7.0-8.0" -> 7.5
to_midpoint <- function(x) {
  if (is.numeric(x)) return(x)
  nums <- str_extract_all(x, "\\d+\\.?\\d*")
  sapply(nums, function(n) {
    if (length(n) == 0) return(NA_real_)
    if (length(n) == 1) return(as.numeric(n[1]))
    mean(as.numeric(n[1:2]))
  })
}

# ------------------------------------------------------------
# Step 2: Preprocess the data
# ------------------------------------------------------------
# Apply midpoint conversion
df <- df %>%
  mutate(
    average_daily_study_time_hours = to_midpoint(average_daily_study_time_hours), # nolint
    attendance_percentage = to_midpoint(attendance_percentage),
    average_sleep_duration_per_night = to_midpoint(average_sleep_duration_per_night), # nolint
    average_screen_time_per_day_hours = to_midpoint(average_screen_time_per_day_hours), # nolint
    latest_cgpa = to_midpoint(latest_cgpa),
    stress_level = as.numeric(stress_level)
  )

# Convert key categorical columns to factors so the model can use them
cat_cols <- c("gender", "preferred_study_method", "frequency_of_exercise",
              "main_source_of_stress", "branch", "year_of_study")
df[cat_cols] <- lapply(df[cat_cols], as.factor)

# Remove any rows with NA in our target variable
df <- df %>%
  filter(!is.na(latest_cgpa))

cat("Data preprocessed. Building model on all", nrow(df), "rows.\n")

# ------------------------------------------------------------
# Step 3: Train the Model on 100% of the Data
# ------------------------------------------------------------
# We predict 'latest_cgpa' using all other relevant variables.
# The '.' in 'latest_cgpa ~ .' is a shortcut for "use all other columns as features" # nolint
# We manually remove 'age' since 'year_of_study' is better.
cat("\nTraining model...\n")

cgpa_model <- lm(latest_cgpa ~ . - age, data = df, na.action = na.exclude)

# ------------------------------------------------------------
# Step 4: Show the Model Summary
# ------------------------------------------------------------
cat("\n--- Model Summary ---\n")
# The summary now shows how all your data fits together.
# - 'Estimate' shows the impact of each variable.
# - 'Pr(>|t|)' (p-value) tells you if the impact is statistically significant.
# - 'Multiple R-squared' tells you how much of the CGPA variance the model explains. # nolint
print(summary(cgpa_model))