# ============================================================
# STUDENT LIFESTYLE, STUDY HABITS & ACADEMIC PERFORMANCE SURVEY
# DATA CLEANING & PREPROCESSING SCRIPT — MATCHED TO CSV STRUCTURE
# ============================================================

# Load required libraries
library(dplyr)
library(tidyr)
library(stringr)
library(caret)
library(fastDummies)

# ------------------------------------------------------------
# Step 1 — Load dataset
# ------------------------------------------------------------
data <- read.csv("/Users/udaykaransingh/Desktop/dma_project_dataset.csv",
                 stringsAsFactors = FALSE)

cat("Initial Rows & Columns: ", dim(data), "\n")
head(data)

# ------------------------------------------------------------
# Step 2 — Drop unnecessary or personal columns
# ------------------------------------------------------------
drop_cols <- c("Timestamp", "Name", "Score")
data <- data[, !(names(data) %in% drop_cols)]

# ------------------------------------------------------------
# Step 3 — Clean column names
# ------------------------------------------------------------
names(data) <- names(data) %>%
  tolower() %>%
  str_replace_all("[^a-z0-9]+", "_") %>%  # Replace special chars with underscore # nolint
  str_replace_all("_+$", "")               # Remove trailing underscores

# Fix long names to meaningful ones
data <- data %>%
  rename(
    average_daily_study_time_hours = average_daily_study_time_hours,
    attendance_percentage = attendance_percentage,
    average_sleep_duration_per_night = average_sleep_duration_per_night,
    frequency_of_exercise = frequency_of_exercise,
    average_screen_time_per_day_hours = average_screen_time_per_day_in_hours,
    stress_level = stress_level_linear_scale_1_no_stress_10_extremely_stressed,
    ways_of_coping_with_stress = ways_of_coping_with_stress,
    main_source_of_stress = main_source_of_stress,
    branch = branch,
    year_of_study = year_of_study,
    latest_cgpa = latest_cgpa
  )

cat("Cleaned column names:\n")
print(names(data))

# ------------------------------------------------------------
# Step 4 — Clean and standardize 'branch' names
# ------------------------------------------------------------
if ("branch" %in% names(data)) {
  data$branch <- tolower(trimws(data$branch))

  data$branch <- dplyr::case_when(
    data$branch %in% c("cse", "cs", "computer science", "computer science engineering") ~ "Computer Science Engineering", # nolint
    data$branch %in% c("dse", "ds", "data science", "data science engineering", "data science and engineering") ~ "Data Science and Engineering", # nolint
    data$branch %in% c("ece", "electronics", "electronics and communication", "electronics and communication engineering") ~ "Electronics and Communication Engineering", # nolint
    data$branch %in% c("eee", "ee", "electrical", "electrical engineering", "electrical and electronics") ~ "Electrical and Electronics Engineering", # nolint
    data$branch %in% c("me", "mech", "mechanical", "mechanical engineering") ~ "Mechanical Engineering", # nolint
    data$branch %in% c("civil", "ce", "civil engineering") ~ "Civil Engineering", # nolint
    data$branch %in% c("chemical", "chemical engineering") ~ "Chemical Engineering", # nolint
    data$branch %in% c("it", "information technology") ~ "Information Technology", # nolint
    data$branch %in% c("ipe", "industrial and production engineering") ~ "Industrial and Production Engineering", # nolint
    TRUE ~ stringr::str_to_title(data$branch)
  )
}

# ------------------------------------------------------------
# Step 5 — Convert data types
# ------------------------------------------------------------
num_cols <- c("age", "stress_level")

for (col in num_cols) {
  if (col %in% names(data)) {
    data[[col]] <- as.numeric(data[[col]])
  }
}

cat_cols <- setdiff(names(data), num_cols)
for (col in cat_cols) {
  data[[col]] <- as.factor(data[[col]])
}

# ------------------------------------------------------------
# Step 6 — Standardize text values
# ------------------------------------------------------------
data <- data %>%
  mutate(across(where(is.factor), ~ str_trim(tolower(as.character(.)))))

# ------------------------------------------------------------
# Step 7 — Expand checkbox (multi-select) responses
# ------------------------------------------------------------
checkbox_cols <- c("ways_of_coping_with_stress")

data <- fastDummies::dummy_cols(
  data,
  select_columns = checkbox_cols,
  split = ", ",
  remove_selected_columns = TRUE
)

# ------------------------------------------------------------
# Step 8 — Remove duplicates and save
# ------------------------------------------------------------
data <- distinct(data)
write.csv(data, "cleaned_student_survey.csv", row.names = FALSE)

cat("✅ Data cleaning complete — Saved as 'cleaned_student_survey.csv'\n")
