Student Lifestyle & Performance Insights

1. Introduction:

Student well-being and academic performance are strongly influenced by lifestyle habits, psychological factors, and coping mechanisms. Understanding these relationships helps educational institutions design better support systems for students.
This project analyzes a cleaned student survey dataset containing academic indicators, stress levels, lifestyle habits, and coping strategies. Using exploratory data analysis (EDA), correlation modelling, and visualization techniques, we study how these variables interact and identify the strongest predictors of academic performance and stress.

The goal is to derive meaningful insights such as:
•	What factors most strongly influence student CGPA?
•	Which habits correlate with high or low stress?
•	Which coping methods are most effective?
•	How academic performance and stress vary across branches and study years.

2. Methodology

2.1 Dataset Overview

The dataset (cleaned_student_survey.csv) includes:
•	Academic variables: CGPA, study time, attendance
•	Lifestyle variables: sleep hours, screen time, exercise frequency
•	Psychological variables: stress levels
•	Demographics: gender, branch, age, year of study
•	Coping mechanisms: encoded as binary indicators (music, gaming, meditation, social support, etc.)

2.2 Preprocessing Steps

•	Removed inconsistent/missing values.
•	Converted categorical variables (gender, branch, year) into labeled factors.
•	Binary-encoded coping methods (0 = no, 1 = yes).
•	Normalized numeric variables where necessary (sleep, screen time, CGPA).
•	Standardized column names for uniformity.


2.3 Analysis Workflow

1.	Correlation Analysis: Heatmap + qGraph network to identify major variable clusters.
2.	Visualization: 12 key plots including scatterplots, bar charts, boxplots, and 3D visualizations.
3.	Statistical Modelling: Regression-based trend estimation for academic and stress predictors.
4.	Comparative Analysis: Gender-wise, branch-wise, and year-wise comparisons.
5.	Coping Effectiveness Assessment: Stress distribution across coping strategies.

3. Results

3.1 Correlation Insights
•	CGPA strongly correlates with:
o	Higher daily study time
o	Higher attendance percentage
•	Stress strongly correlates with:
o	Lower sleep duration
o	Higher screen time
•	Coping strategies individually show weak correlations, indicating their effects are qualitative rather than numerical.

3.2 Stress vs CGPA
A downward regression slope indicates:
•	Higher stress levels → Lower CGPA
•	No major gender difference in this relationship.

3.3 Screen Time vs CGPA
•	Higher screen time associates with a decrease in CGPA.
•	Trend inconsistent across genders, majorly holds for female.

3.4 Source of Stress
•	Academics is the dominant stress cause for both genders.
•	Financial/social stressors are significantly lower.

3.5 3D Stress Interaction (Sleep × Screen Time × Stress)
•	High stress clusters where:
o	Sleep is low
o	Screen time is high
•	Indicates lifestyle habits jointly influence stress.
3.6 Coping Method Effectiveness
Lowest average stress:
•	Meditation
•	Yoga
•	Listening to music
•	Speaking with friends/family
Highest stress:
•	Gaming
•	No coping method
Mindfulness + social support are the most effective coping strategies.

3.7 Branch-wise Comparison
•	CSE/IT students have:
o	Higher stress
o	Higher CGPA
•	Suggests higher competitiveness and workload.

3.12 Modelling Summary
Best predictors of Stress:
•	Sleep hours (−ve)
•	Screen time (+ve)
•	Coping style
Best predictors of CGPA:
•	Study time (+ve)
•	Attendance (+ve)
•	Exercise frequency (indirect effect)

4. Conclusion

This project shows clear and interpretable relationships between academic performance, stress, and lifestyle habits among students:
•	Stress is significantly reduced by adequate sleep, reduced screen time, and regular exercise.
•	Coping strategies matter — mindfulness and social support outperform gaming or doing nothing.
•	Combined lifestyle and academic variables provide strong predictive power for both stress and CGPA.
•	Academics is the dominant stress cause for both genders.


## Author

**Vangala Uday Kiran Reddy**  
Dr. B.R. Ambedkar National Institute of Technology Jalandhar
