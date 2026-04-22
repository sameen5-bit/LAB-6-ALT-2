# User Acceptance Testing Matrix

| ID | Objective | Steps | Expected Result | Actual Result | Pass |
|---|---|---|---|---|---|
| 1 | Verify healthy BMI output | Select 5 feet, select 9 inches, enter 165 lbs, press Calculate | BMI shows 24.42 and Healthy Weight Range | BMI showed 24.42 and Healthy Weight Range | ✓ |
| 2 | Verify underweight output | Select 5 feet, select 8 inches, enter 100 lbs, press Calculate | BMI shows 15.24 and Underweight | BMI showed 15.24 and Underweight | ✓ |
| 3 | Verify overweight output | Select 5 feet, select 6 inches, enter 180 lbs, press Calculate | BMI shows 29.11 and Overweight | BMI showed 29.11 and Overweight | ✓ |
| 4 | Verify severely overweight output | Select 5 feet, select 3 inches, enter 200 lbs, press Calculate | BMI shows 35.50 and Severely Overweight | BMI showed 35.50 and Severely Overweight | ✓ |
| 5 | Verify feet warning | Leave feet blank, choose inches, enter weight, press Calculate | Warning says enter feet and no BMI is shown | Warning said enter feet and no BMI was shown | ✓ |
| 6 | Verify inches warning | Select feet, leave inches blank, enter weight, press Calculate | Warning says enter inches and no BMI is shown | Warning said enter inches and no BMI was shown | ✓ |
| 7 | Verify weight warning | Select feet and inches, leave weight blank, press Calculate | Warning says enter weight and no BMI is shown | Warning said enter weight and no BMI was shown | ✓ |
