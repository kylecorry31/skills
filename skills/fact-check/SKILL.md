---
name: fact-check
description: Fact check content using authoritative sources.
disable-model-invocation: true
argument-hint: "<file, section, or text> [files to use as authoritative sources]"
---

Fact-check the claims in the given text against authoritative sources, and present the results so the user can verify them. Do not change the text.

Put working files in the session's scratch directory if the harness provides one, otherwise the OS temp directory (`<tmp>` below). Use the same `<slug>-<timestamp>` for all three files.

1. Save the text to check, verbatim (only the requested section, if one was named), to `<tmp>/fact-check-source-<slug>-<timestamp>.txt`.
2. Identify each verifiable factual claim as an exact substring of that text. The report highlights claims by exact match, so a paraphrased claim will not appear.
3. Check each claim against the user's sources, or authoritative online sources if none were given. Use multiple independent sources where they exist, and say when only one was found.
4. Write the results to `<tmp>/fact-check-result-<slug>-<timestamp>.json`:

   ```json
   {
     "claims": [
       {
         "claim": "<exact substring of the source text>",
         "fact_check_result": "Accurate | Inaccurate | Partially Accurate | Unverifiable",
         "fact_check_reason": "<optional, 1-4 sentences; omit when the quotes are enough>",
         "evidence": [
           { "source": "<URL, or a name if there is none>", "quote": "<short verbatim excerpt>" }
         ]
       }
     ]
   }
   ```

   Keep quotes verbatim: the report links each URL source with its quote as a text fragment, so the browser opens at the excerpt.
5. Generate the report with the script in this skill's directory, then open it in the user's default browser:

   ```
   python3 <this skill's directory>/scripts/generate_report.py <result.json> <source.txt> --output <tmp>/fact-check-report-<slug>-<timestamp>.html
   ```
