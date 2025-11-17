# Analysis Report — Employee Attrition Analysis

This file summarizes sample findings you can expect from the dataset provided and suggests visualizations to include in your portfolio.

## Key questions
- Which departments have the highest attrition?
- Do employees with low salary/satisfaction leave more?
- Are new hires (short tenure) more likely to leave?
- Which job roles are at risk?

## Example Findings (based on synthetic data)
- Departments such as Sales and Marketing often show higher attrition.
- Employees with satisfaction level < 0.45 have a much higher chance of leaving.
- New employees (0-1 years) contribute disproportionately to attrition.
- Lower salary percentiles within a department correlate with higher attrition rates.

## Recommended Visualizations
- Bar chart: Attrition rate by department.
- Line chart: Attrition % vs years at company (tenure).
- Boxplots: Salary distribution by attrition (Yes/No).
- Scatter plot: Satisfaction vs monthly_hours colored by attrition.

## Presentation Tips
- Start with a short executive summary (3 bullets).
- Show data pipeline: raw -> cleaned -> joined.
- Display 3-4 clear visualizations with one sentence insight each.
- Conclude with 3 actionable recommendations for HR:
  1. Improve onboarding and early-career mentoring for hires in first year.
  2. Target low-satisfaction employees for engagement programs.
  3. Re-evaluate compensation for bottom salary percentiles in high-attrition teams.

## Next steps / Extensions
- Add survival analysis (time-to-event) using Python/R.
- Build a dashboard (Power BI / Tableau / Superset).
- Create a predictive model (logistic regression / tree-based) to score attrition risk.
