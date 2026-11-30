# GEOG0186 grammar and date review

1. Open the GEOG0186 folder in Positron and open `GEOG0186.Rproj` from that folder. Bring Positron to the foreground. Check Git status and preserve any existing work.
2. Review the numbered Quarto files individually in order from `00` through `10`. Correct minor grammar, spelling and punctuation in British English. Preserve the author’s voice, code, results, links and teaching content.
3. Check date references in lessons `09` and `10` against the relevant evidence. Distinguish the teaching timetable, submission deadlines, data collection periods and historical example years. Use the module owner or an authoritative course source to confirm deadlines. Ask before changing ambiguous dates, dataset years that affect results, assessment instructions or anything that materially changes meaning.
4. Review the diff, then run `quarto render` from the project folder to generate the HTML site in `docs/`. Investigate render errors and check the numbered pages, navigation, figures and dependencies.
5. Open the local Quarto preview in Positron’s Viewer. Ask the module owner to inspect it and wait for explicit approval before committing or pushing.
6. After approval, commit the intended source and rendered output, push to `https://github.com/UCLPG-MSC-SGDS/GEOG0186.git`, and verify the remote revision.


## Annual air-quality checks

- Keep fixed years in examples that teach why hard-coding is fragile. Check that the live examples use the intended data year consistently across imports, headings, plot labels and inline text.
- Check the actual period returned by the data source. Distinguish the dates in the imported table from the dates with observations for the pollutant. Check the date range used by monthly ticks and plot labels.
- Verify inline means, coefficients, p-values and adjusted R² against the rendered output. Review prose about trend, effect direction and statistical significance separately because updated numbers alone do not update those conclusions. Match the order of any reported mean difference to the order used in the test.
- Check how the lesson handles missing observations, sparse data at the start of a year and gaps between dates. Ask before changing the analysis, adding decision rules or changing the worksheet instructions.
- Review the staged files before pushing. Quarto may rewrite a downloaded CSV or render this guide as a website page. Keep incidental outputs out of the commit unless they are needed for the approved update.
