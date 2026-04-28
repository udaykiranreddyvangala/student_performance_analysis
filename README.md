# Student Lifestyle & Performance Insights

## Overview

This project explores how student lifestyle habits, psychological stressors, and coping mechanisms impact academic performance. Using a cleaned student survey dataset, the analysis applies **Data Mining**, **Exploratory Data Analysis (EDA)**, statistical modeling, and visualization techniques to identify the strongest predictors of **CGPA** and **stress levels**. :contentReference[oaicite:0]{index=0}

The project aims to answer:

- What factors most strongly influence student CGPA?
- Which habits are linked with higher stress?
- Which coping methods are most effective?
- How do stress and academic performance vary across branches and study years?

---

## Dataset

File Used: `cleaned_student_survey.csv`

The dataset includes:

- **Academic Variables:** CGPA, study time, attendance
- **Lifestyle Variables:** Sleep hours, screen time, exercise frequency
- **Psychological Variables:** Stress levels
- **Demographics:** Gender, branch, age, year of study
- **Coping Methods:** Music, gaming, meditation, yoga, social support, etc. :contentReference[oaicite:1]{index=1}

---

## Project Workflow

### 1. Data Preprocessing

- Removed inconsistent and missing values
- Standardized column names
- Encoded categorical variables (gender, branch, year)
- Binary encoded coping strategies
- Normalized numerical variables such as sleep hours, screen time, and CGPA :contentReference[oaicite:2]{index=2}

### 2. Exploratory Data Analysis

- Correlation heatmaps
- qGraph network relationships
- Scatter plots
- Bar charts
- Box plots
- 3D visualizations

### 3. Statistical Modeling

- Regression trend estimation
- Predictor analysis for CGPA and stress

### 4. Comparative Analysis

- Gender-wise comparison
- Branch-wise comparison
- Year-wise comparison

---

## Key Insights

## Academic Performance Predictors

Strongest positive predictors of CGPA:

- Higher daily study time
- Better attendance percentage
- Regular exercise (indirect effect)

## Stress Predictors

Strongest contributors to stress:

- Lower sleep duration
- Higher screen time
- Poor coping mechanisms

## Stress vs CGPA

- Higher stress levels are associated with lower CGPA
- Similar pattern across genders

## Branch-wise Trends

- CSE / IT students reported:
  - Higher stress levels
  - Higher CGPA

This suggests a competitive academic environment.

## Coping Strategy Effectiveness

Most effective stress reducers:

- Meditation
- Yoga
- Listening to music
- Talking with friends/family

Least effective:

- Gaming
- No coping strategy :contentReference[oaicite:3]{index=3}

---

## Visualizations Included

- Correlation Heatmap
- CGPA vs Study Time
- Stress vs Sleep Hours
- Screen Time vs CGPA
- Gender-wise Comparisons
- Branch-wise Stress Levels
- Year-wise Performance
- 3D Plot: Sleep × Screen Time × Stress
- Regression Trend Charts

---

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- Statistical Modeling
- Data Mining Techniques

---

## Results Summary

This project demonstrates that:

- Better sleep and healthier routines reduce stress
- High screen time negatively affects academic performance
- Mindfulness and social support outperform passive coping strategies
- Lifestyle and academic factors together strongly predict student success :contentReference[oaicite:4]{index=4}

---

## Future Improvements

- Build ML model to predict CGPA
- Stress classification system
- Power BI dashboard
- Personalized student wellness recommendations

---

## Author

**Vangala Uday Kiran Reddy**  
Dr. B.R. Ambedkar National Institute of Technology Jalandhar
