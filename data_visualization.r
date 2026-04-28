# ============================================================
# 📊 Student Survey Analysis & Visualization Script
# ============================================================

# ------------------------------------------------------------
# Load required libraries
# ------------------------------------------------------------
library(ggplot2)
library(dplyr)
library(corrplot)
library(GGally)
library(stringr)
library(tidyr)
library(plotly)
library(qgraph)

# ------------------------------------------------------------
# Load dataset
# ------------------------------------------------------------
data <- read.csv("/Users/udaykaransingh/Desktop/cleaned_student_survey.csv",
                 stringsAsFactors = FALSE)

# Make a working copy
df <- data

# ------------------------------------------------------------
# Helper function: Convert string ranges like "7.0-8.0" → 7.5
# ------------------------------------------------------------
to_midpoint <- function(x) {
  if (is.numeric(x)) return(x)
  x <- trimws(x)
  x[x == ""] <- NA
  nums <- str_extract_all(x, "\\d+\\.?\\d*")
  sapply(nums, function(n) {
    if (length(n) == 0) return(NA_real_)
    if (length(n) == 1) return(as.numeric(n[1]))
    mean(as.numeric(n[1:2]))
  })
}

# ------------------------------------------------------------
# Convert categorical range columns to numeric midpoints
# ------------------------------------------------------------
df <- df %>%
  mutate(
    average_daily_study_time_hours = to_midpoint(average_daily_study_time_hours), # nolint
    attendance_percentage = to_midpoint(attendance_percentage),
    average_sleep_duration_per_night = to_midpoint(average_sleep_duration_per_night), # nolint
    average_screen_time_per_day_hours = to_midpoint(average_screen_time_per_day_hours), # nolint
    latest_cgpa = to_midpoint(latest_cgpa),
    stress_level = as.numeric(stress_level)
  )

# Check numeric column classes
sapply(df[, c("average_daily_study_time_hours",
              "attendance_percentage",
              "average_sleep_duration_per_night",
              "average_screen_time_per_day_hours",
              "latest_cgpa",
              "stress_level")], class)

# ------------------------------------------------------------
# Fix encoding issues and convert factors
# ------------------------------------------------------------
df$frequency_of_exercise <- str_replace_all(df$frequency_of_exercise, "â€“", "-") # nolint
df$frequency_of_exercise <- as.factor(df$frequency_of_exercise)

# Inspect structure and summary of key numeric variables
str(df)
summary(df[, c("average_daily_study_time_hours",
               "attendance_percentage",
               "average_sleep_duration_per_night",
               "average_screen_time_per_day_hours",
               "latest_cgpa",
               "stress_level")])

# ------------------------------------------------------------
# Simple data quality check
# ------------------------------------------------------------
cat("Rows & Columns:", dim(data), "\n")

# ------------------------------------------------------------
# 1️⃣ Correlation heatmap (numeric variables)
# ------------------------------------------------------------
num_cols <- df %>% select(where(is.numeric))
corr <- cor(num_cols, use = "complete.obs")
corrplot(corr, method = "color", tl.cex = 0.8)

# ------------------------------------------------------------
# 2️⃣ Stress vs CGPA (colored by gender)
# ------------------------------------------------------------
ggplot(df, aes(x = stress_level, y = latest_cgpa)) +
  geom_point(aes(color = gender), alpha = 0.7) +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal() +
  labs(title = "Stress Level vs CGPA",
       x = "Stress Level (1–10)",
       y = "CGPA")

# ------------------------------------------------------------
# 3️⃣ Sleep vs Stress
# ------------------------------------------------------------
ggplot(df, aes(x = average_sleep_duration_per_night, y = stress_level)) +
  geom_point(color = "darkblue", alpha = 0.7) +
  geom_smooth(method = "loess", se = FALSE, color = "red") +
  theme_minimal() +
  labs(title = "Sleep Duration vs Stress Level",
       x = "Average Sleep (hours)",
       y = "Stress Level")

# ------------------------------------------------------------
# 4️⃣ Screen Time vs CGPA (colored by gender)
# ------------------------------------------------------------
ggplot(df, aes(x = average_screen_time_per_day_hours,
               y = latest_cgpa,
               color = gender)) +
  geom_point() +
  geom_smooth(method = "lm", se = FALSE) +
  theme_minimal() +
  labs(title = "Screen Time vs CGPA",
       x = "Screen Time (hrs/day)",
       y = "CGPA")

# ------------------------------------------------------------
# 5️⃣ Bar Plot: Main Source of Stress by Gender
# ------------------------------------------------------------
ggplot(df, aes(x = main_source_of_stress, fill = gender)) +
  geom_bar(position = "dodge") +
  theme_minimal() +
  labs(title = "Main Source of Stress by Gender",
       x = "Source of Stress",
       y = "Count")

# ------------------------------------------------------------
# 6️⃣ Exercise Frequency vs CGPA & Stress
# ------------------------------------------------------------
ggplot(df, aes(x = frequency_of_exercise, y = latest_cgpa, fill = frequency_of_exercise)) + # nolint
  geom_boxplot() +
  theme_minimal() +
  coord_flip() +
  labs(title = "CGPA by Exercise Frequency",
       x = "Exercise Frequency",
       y = "CGPA")

ggplot(df, aes(x = frequency_of_exercise, y = stress_level, fill = frequency_of_exercise)) + # nolint
  geom_boxplot() +
  theme_minimal() +
  coord_flip() +
  labs(title = "Stress Level by Exercise Frequency",
       x = "Exercise Frequency",
       y = "Stress Level")

# ------------------------------------------------------------
# 7️⃣ Study Time vs CGPA (colored by Stress Level)
# ------------------------------------------------------------
ggplot(df, aes(x = average_daily_study_time_hours,
               y = latest_cgpa,
               color = stress_level)) +
  geom_point(size = 3, alpha = 0.8) +
  scale_color_gradient(low = "green", high = "red") +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  theme_minimal() +
  labs(title = "Study Time vs CGPA (Colored by Stress Level)",
       x = "Average Daily Study Time (hours)",
       y = "CGPA")

# ------------------------------------------------------------
# 8️⃣ 3D Scatter: Sleep vs Screen Time vs Stress Level
# ------------------------------------------------------------
plot_ly(
  df,
  x = ~average_sleep_duration_per_night,
  y = ~average_screen_time_per_day_hours,
  z = ~stress_level,
  color = ~stress_level,
  colors = colorRamp(c("green", "yellow", "red")),
  type = "scatter3d",
  mode = "markers"
) %>%
  layout(title = "Sleep vs Screen Time vs Stress Level")

# ------------------------------------------------------------
# 9️⃣ Average Stress by Coping Method
# ------------------------------------------------------------
coping_cols <- grep("^ways_of_coping_with_stress_", names(df), value = TRUE)

stress_by_coping <- sapply(coping_cols, function(col) {
  mean(df$stress_level[df[[col]] == 1], na.rm = TRUE)
})

bar_df <- data.frame(
  Method = gsub("ways_of_coping_with_stress_", "", names(stress_by_coping)),
  Avg_Stress = stress_by_coping
)

ggplot(bar_df, aes(x = reorder(Method, Avg_Stress),
                   y = Avg_Stress,
                   fill = Avg_Stress)) +
  geom_col() +
  coord_flip() +
  theme_minimal() +
  labs(title = "Average Stress by Coping Method",
       x = "Coping Method",
       y = "Average Stress Level")

# ------------------------------------------------------------
# 🔟 Average Stress & CGPA by Branch
# ------------------------------------------------------------
df %>%
  group_by(branch) %>%
  summarise(
    Avg_Stress = mean(stress_level, na.rm = TRUE),
    Avg_CGPA = mean(latest_cgpa, na.rm = TRUE)
  ) %>%
  pivot_longer(cols = c(Avg_Stress, Avg_CGPA),
               names_to = "Metric",
               values_to = "Value") %>%
  ggplot(aes(x = reorder(branch, Value), y = Value, fill = Metric)) +
  geom_col(position = "dodge") +
  coord_flip() +
  theme_minimal() +
  labs(title = "Average Stress and CGPA by Branch",
       x = "Branch",
       y = "Value")

# ------------------------------------------------------------
# 1️⃣1️⃣ Stress Level by Year of Study
# ------------------------------------------------------------
ggplot(df, aes(x = factor(year_of_study),
               y = stress_level,
               fill = factor(year_of_study))) +
  geom_boxplot() +
  theme_minimal() +
  labs(title = "Stress Level by Year of Study",
       x = "Year",
       y = "Stress Level")

# ------------------------------------------------------------
# 1️⃣2️⃣ Correlation Network Graph (qgraph)
# ------------------------------------------------------------
corr <- cor(select(df, where(is.numeric)), use = "complete.obs")
qgraph(corr, layout = "spring", minimum = 0.2, cut = 0.3)
