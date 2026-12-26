---
name: ledger-publish
description: Transfer an existing scoped gap ledger to GitHub, one issue per confirmed entry. Use only when the user explicitly requests publication of a named ledger.
---

# Ledger Publish

`$ledger-publish in path/to/LEDGER.md` (Codex) or `/ledger-publish in path/to/LEDGER.md` (Claude Code) requests issue creation and removal of verified entries from that file. A question, discovery run or request to implement an entry grants no publication authority. Never run discovery or implement fixes here.

## Select The Ledger

1. Require one existing repository-relative ledger path. Ask for it if missing. Reject paths outside the working repository, symlinks and non-regular files. Never search the workspace for ledgers.
2. Match the basename to exactly one `ledger_filename` in the shared skills' `../*/ledger.yaml` contracts. Use the parent directory as the ledger scope. Verify the path through [Ledger Contract Resolution](../references/gap-workflow.md#ledger-contract-resolution) and follow [Scoped Ledgers](../references/gap-workflow.md#scoped-ledgers) for local updates. Read the owning implement/fix skill's ledger format.
3. Read the whole file before writing. Identify each `## PREFIX-N: Title` section using the contract's `id_prefix`. End at the next heading of equal or higher level outside code fences. Keep nested headings, tables and diagrams. Stop on duplicate IDs, mixed prefixes or uncertain boundaries.
4. Check each entry against the owner's format, including its type and repository-relative scope. Transfer only confirmed findings. Preserve supported older entries without rewriting them. Keep rejected, ambiguous or sensitive entries and all separate notes and follow-ups local. Never disclose secrets, private reports or vulnerability details in issues. If nothing qualifies, report why and leave the file alone.

## Transfer Entries

Follow [GitHub ledger access](../references/gap-workflow/github.md). State the destination, visibility, selected IDs and local cleanup before writing. Use one publisher per ledger. If another publisher is active, stop.

Check open and closed issues once per run. Exclude pull requests. Compare both titles and bodies when selecting candidates. Keep body matches even if the title changed. Allow only line-ending differences when comparing bodies. Stop if the lookup fails or the results are incomplete.

```bash
gh api --hostname "$host" --paginate "repos/$repo/issues?state=all&per_page=100" \
  --jq '.[] | select(.pull_request == null) | {number,title,state,body}'
```

Process entries in file order.

1. Use the complete heading text without `## ` as the title, including the original ID. Use the entry's Markdown below it verbatim as the body. Omit the file heading and inter-entry blank lines. Never add labels, metadata or an aggregate issue.
2. Fetch individual candidate issues to compare the full title, scope and complete body. A local ID can recur in another scope or a later ledger. Reuse an exact open match only if it is the sole plausible match. For closed matches, changed versions of the same finding or multiple plausible matches, leave the entry local and report the conflict. An identical body under a different title is a conflict.
3. Only when no match exists, prepare **one issue per entry**. Immediately before creating each issue, re-read the entire ledger. Stop on any change since the initial read except the verified entries you removed earlier in this run. Run `gh issue create --repo "$host/$repo" --title "$title" --body-file -` with only this entry's body on standard input. Keep the returned issue URL. Never edit or reopen an existing issue.
4. For both new and reused issues, fetch the individual issue again. Verify the destination, number, open state, exact title and complete body against the source, allowing only line-ending differences. Re-read the file and check it still matches the expected contents after any earlier transfers. Only then remove that verified section. Preserve all other text and IDs. Delete the file only when every entry has transferred and only the ledger heading and whitespace remain.
5. On an error, concurrent edit or uncertain write, stop and retain all unverified entries. Reconcile any returned URL and repeat the duplicate check before resuming. Never blindly retry creation or undo earlier transfers.

## Handoff

Report each transferred ID with its issue link, whether created or reused, and the owning implement/fix invocation using `#N`. Report the retained path and remaining IDs with reasons, or confirm the empty ledger was removed. Distinguish a created issue awaiting verification or cleanup from a completed transfer.
