# GEOG0186 worksheet feedback workflow

Use this workflow to create short, student-facing feedback for one GEOG0186 worksheet at a time.

1. Identify the worksheet, its current published instructions and answer sheet, the associated teaching tutorials and videos, and the corresponding task brief and solutions. Use the GEOG0186 website and the local `tasks/` and `tasks/Documentation/` folders. Confirm the matching source versions rather than assuming the filenames follow one naming pattern.
2. Map each requirement to evidence a student can check. Verify expected results against source data, figures or runnable code where possible. Reconcile differences between the task brief, worksheet and solutions. Flag unresolved differences for the instructor before presenting them as requirements. Preserve exact variable names, labels, units and signs where they affect the result.
3. Write concise cohort feedback in British English. Organise it by task and explain what students should demonstrate, how to check their output, and where to revisit the relevant tutorial and videos. Distinguish submission requirements from troubleshooting tips. Describe errors as checks unless student work has actually been reviewed. Keep examples small and avoid reproducing a full solution unless requested.
4. Save one Word document per worksheet in `tasks/Documentation/`. Use a clear name such as `Feedback - Worksheet 2.docx`. Check the links, code formatting and rendered pages before presenting the document for review.
5. Wait for instructor review before proceeding to the next worksheet. Keep this feedback workflow separate from website rendering and Git operations unless the instructor requests those actions.

## Worksheet 1 reference

The Worksheet 1 guide uses the published workflow task, Weeks 1 and 2, `tasks/Task_One.docx` and `tasks/Documentation/Solutions - Worksheet 1.docx`. The photograph annotation for `GOPRO0098` shows longitude `-0.2356`; the sample solution code omits the minus sign.

## Worksheet 2 reference

Use the published [Worksheet 2](https://uclpg-msc-sgds.github.io/GEOG0186/06-data_visualisation.html#worksheet-two-descriptive-analysis), the Weeks 3 to 5 tutorials, the answer sheet and CSV bundled in `tasks/Worksheet 2 and Dataset.zip`, and `tasks/Documentation/Solutions - Worksheet 2.docx`. The supplied `datasets/All Data/Task 3 Solution Script.r` analyses housing insecurity and is not a source for the Barcelona unemployment results.

Recalculate the counts, summaries and boxplot values from the distributed CSV before giving numeric feedback. Use consistent rounding. The verified overall mean is 9.32% and the district sample SDs are 1.52 and 2.62 percentage points for Horta-Guinardó and Nou Barris, respectively. Distinguish Q1–Q3 from the IQR width, and describe cross-sectional variation across neighbourhoods without inferring change over time.

## Worksheet 3 reference

Use the published [Worksheet 3](https://uclpg-msc-sgds.github.io/GEOG0186/08-probability_distribution.html#worksheet-three-sourcing-data), the Weeks 6 and 7 tutorials and `datasets/All Data/Task 3 Solution Script.r`. Use the Worksheet 2 solutions document as a guide to the level of feedback.

Run the script with `Rscript --vanilla` in a fresh process in Positron’s integrated terminal. Use a temporary working folder because the script clears its R workspace and writes a CSV and plot. Capture the console output, record the downloaded version and export the plot from R. Inspect the CSV to confirm the observation unit, category labels and denominator.

For FRoHII 2025 v1.0.1, the download contains 33,770 LSOA rows. The default label table excludes 1,947 rows with missing labels. High and Very high represent 2,700 of 31,823 classified LSOAs (8.48%). The normal-model upper tail from 6 is approximately 6.52% using the worksheet’s mean and standard deviation. Check that the figure shades the right tail and distinguish the resulting model probability from the observed share.
