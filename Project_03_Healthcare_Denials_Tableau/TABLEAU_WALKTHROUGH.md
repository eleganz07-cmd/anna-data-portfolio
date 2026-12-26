# Tableau Public — click-by-click

1. Open Tableau Public in Chrome and sign in. Create a new web visualization; upload **data/healthcare_claims.csv**. Check all fields are separate and received_date is a date. Do not add real patient claims.
2. On Sheet 1, create a calculated field named **Denial Rate** with:
   
   `IF SUM([Adjudicated Flag]) > 0 THEN SUM([Denied Flag]) / SUM([Adjudicated Flag]) END`

   Use the field names Tableau displays (it may retain underscores instead of spaces). Format the calculation as a percentage.
3. Drag Received Month to Columns (discrete text in YYYY-MM order). Drag Denial Rate to Rows. Marks → Line. Rename sheet **Denial rate by intake month**. This is an intake cohort rate, not a count of denials occurring that month.
4. New Sheet → drag Denial Reason to Rows and Denied Flag to Columns (SUM, not count). Drag Status to Filters, select Denied. Marks → Bar; sort descending and show labels. Rename **Denial reasons**.
5. New Sheet → Payer Type to Rows; Denial Rate to Columns; Marks → Bar. Rename **Denial rate by payer**. Format as %.
6. New Dashboard → drag the three sheets onto the canvas. Add Payer Type and Service Type filters to an unfiltered sheet, then on the filter card menu choose Apply to Worksheets → All Using This Data Source (if available); test both filters. Ensure no open claims enter the rate denominator.
7. Add title “Healthcare Denial Management | Synthetic Claims”. Save / Publish as soon as possible. Open it in view mode, click Share, copy the direct link. Add it to the README on GitHub and LinkedIn Featured.

**Check:** Unfiltered total denied/adjudicated should match the README. Use our preview as a design reference, not as a Tableau screenshot.
