# Plain language and accessibility

Read the page as someone new to the technology, using English as a second language, working under pressure or reading with dyslexia or another cognitive or learning disability. Can they pick up the task after an interruption without remembering details from another page?

## Write for the task

- **Relevance** — Lead with the outcome and who needs it. Keep conditions, exceptions and risks that affect a decision. Include implementation details only when they help the reader act.
- **Findability** — Use a logical heading hierarchy and descriptive links that make sense out of context. “Restore a backup” helps someone scanning a list of links. “Here” gives them no clue. Make navigation work without color, position or icons.
- **Understandability** — Use familiar, literal words and the same terms across the interface, docs and examples. Define unfamiliar terms and expand unfamiliar abbreviations on first use. Keep precise technical names, units and distinctions such as required, optional and recommended. Prefer active voice when it clarifies who acts. Unpack double negatives and nested conditions.
- **Usability** — Put prerequisites first and warnings before risky actions. Explain choices at the step where they arise. Show realistic input, what success looks like and what to do if the result differs. Keep essential context near the action so readers can resume without retracing their steps.

For example, “Retry with a clean workspace” leaves an operator guessing what to discard. For the shared `make cov-stage` command, explain when to reuse a workspace.

> If you stage the same partition again, you can reuse the workspace when the coverage files are identical. If the files have changed, stage the partition in a fresh workspace.

## Edit for natural English

Judge the writing without guessing who or what wrote it. Watch for common problems in AI-generated drafts. Cut filler, repeated points, artificial introductions and conclusions, forced comparisons and formulaic contrasts. Replace invented terms, abstract labels and jargon with the concrete action or object.

Let meaning set sentence and paragraph boundaries. Keep related thoughts together, avoid choppy fragments and use whitespace to separate ideas. Avoid writing to a target reading age, readability score or sentence length.

In Markdown, write each paragraph on one source line, including paragraphs in list items. Let the editor or renderer wrap the text to fit the reader's screen. Never insert line breaks just to fit a column limit. Preserve meaningful breaks between paragraphs, list items and table rows, and keep the formatting required by code examples and diagrams.

Use headings, lists, emphasis, callouts and emojis sparingly. Keep established conventions that help readers navigate. A heading should still make sense when read aloud without its icon.

## Choose a useful format

Explain simple ideas in prose. Use numbered steps for ordered actions, code examples for practical use and tables with clear headers for comparisons or structured reference. Keep a sequence readable from start to finish.

Recommend a diagram when it would clarify relationships, interactions, state transitions or a complex workflow better than a long explanation. Follow local conventions. Prefer Mermaid where supported or simple ASCII for a small plain-text diagram. Label connections and keep only the detail needed for the reader's question. Skip decoration and reuse existing diagrams where possible.

Give every meaningful diagram a text equivalent, including ASCII diagrams. Identify its purpose briefly, using alt text where supported. Describe the essential relationships, sequence, branches and outcomes nearby or link directly to a detailed description or data table. Reuse surrounding text if it already conveys the meaning. Check that a reader can reach the same conclusion without seeing the diagram.

## Sources

Use [ISO 24495-1:2023](https://www.iso.org/standard/78907.html) and [ISO House Style](https://www.iso.org/ISO-house-style.html) for plain language, and W3C's [Cognitive Accessibility Guidance](https://www.w3.org/WAI/WCAG2/supplemental/) and [Complex Images tutorial](https://www.w3.org/WAI/tutorials/images/complex/) for accessible content. Apply the guidance in context. Do not reproduce standards or claim formal compliance.
