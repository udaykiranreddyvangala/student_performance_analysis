# 📊 Student Lifestyle & Performance Insights

---

## 📌 1. Introduction

Student well-being and academic performance are strongly influenced by lifestyle habits, psychological factors, and coping mechanisms. Understanding these relationships helps educational institutions design better support systems for students.

This project analyzes a cleaned dataset **`cleaned_student_survey.csv`** containing academic indicators, stress levels, lifestyle habits, and coping strategies. Using **Exploratory Data Analysis (EDA)**, correlation modelling, and visualization techniques, we study how these variables interact and identify the strongest predictors of academic performance and stress.

### 🎯 Key Objectives

* What factors most strongly influence student CGPA?
* Which habits correlate with high or low stress?
* Which coping methods are most effective?
* How academic performance and stress vary across branches and study years

---

## ⚙️ 2. Methodology

### 📂 2.1 Dataset Overview

The dataset includes:

* **Academic variables:** CGPA, study time, attendance
* **Lifestyle variables:** sleep hours, screen time, exercise frequency
* **Psychological variables:** stress levels
* **Demographics:** gender, branch, age, year of study
* **Coping mechanisms:** encoded as binary indicators (music, gaming, meditation, social support, etc.)

---

### 🧹 2.2 Preprocessing Steps

* Removed inconsistent/missing values
* Converted categorical variables (gender, branch, year) into labeled factors
* Binary-encoded coping methods (`0 = no`, `1 = yes`)
* Normalized numeric variables (sleep, screen time, CGPA)
* Standardized column names

---

### 🔄 2.3 Analysis Workflow

1. **Correlation Analysis**

   * Heatmap + qGraph network to identify variable clusters

2. **Visualization**

   * 12 key plots (scatterplots, bar charts, boxplots, 3D visualizations)

3. **Statistical Modelling**

   * Regression-based trend estimation

4. **Comparative Analysis**

   * Gender-wise, branch-wise, year-wise comparisons

5. **Coping Effectiveness Assessment**

   * Stress distribution across coping strategies

---

## 📈 3. Results

### 🔗 3.1 Correlation Insights

* **CGPA strongly correlates with:**

  * Higher daily study time
  * Higher attendance percentage

* **Stress strongly correlates with:**

  * Lower sleep duration
  * Higher screen time

* Coping strategies show **weak numerical correlation**, indicating qualitative impact

---

### 📉 3.2 Stress vs CGPA

* Downward regression trend:

  * Higher stress → Lower CGPA
* No major gender difference

---

### 📱 3.3 Screen Time vs CGPA

* Higher screen time → Decrease in CGPA
* Trend inconsistent across genders, stronger in females

---

### 😓 3.4 Source of Stress

* Academics = **dominant stress factor**
* Financial/social stress significantly lower

---

### 🧠 3.5 3D Stress Interaction

*(Sleep × Screen Time × Stress)*

High stress occurs when:

* Sleep is low
* Screen time is high

➡️ Lifestyle habits jointly influence stress

---

### 🧘 3.6 Coping Method Effectiveness

**Lowest Stress:**

* Meditation
* Yoga
* Listening to music
* Talking with friends/family

**Highest Stress:**

* Gaming
* No coping method

➡️ Mindfulness + social support are most effective

---

### 🎓 3.7 Branch-wise Comparison

* **CSE/IT students:**

  * Higher stress
  * Higher CGPA

➡️ Indicates higher competitiveness and workload

---

### 📊 3.12 Modelling Summary

**Best Predictors of Stress:**

* Sleep hours (−ve)
* Screen time (+ve)
* Coping style

**Best Predictors of CGPA:**

* Study time (+ve)
* Attendance (+ve)
* Exercise frequency (indirect effect)

---

## ✅ 4. Conclusion

* Stress is reduced by:

  * Adequate sleep
  * Reduced screen time
  * Regular exercise

* Coping strategies matter:

  * Mindfulness + social support > gaming or no coping

* Combined lifestyle + academic factors strongly predict:

  * Stress
  * CGPA

* Academics is the **dominant stress source** for both genders

---

## 🚀 Highlights

✔ Data-driven insights
✔ Clear behavioral patterns
✔ Actionable recommendations for student well-being
✔ Strong real-world relevance



## Author

**Vangala Uday Kiran Reddy**  
Dr. B.R. Ambedkar National Institute of Technology Jalandhar
