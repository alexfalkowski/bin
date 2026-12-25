# README standard

Start as a first-time visitor. Read the opening, scan the headings and follow the first example. Can you answer these questions without exploring the source tree?

1. What does this project do?
2. Why would I use it?
3. Does it fit my needs, environment and constraints?
4. What must I install or configure, and how do I start?
5. How will I recognize a successful result?
6. Where can I learn more or get help if something goes wrong?

Use these questions to check the reader's experience. Keep the repository's headings, order and grouping when they work. Preserve relevant emoji headings where they aid navigation. Omit empty sections and avoid imposing a template.

## Show one successful path

Choose the main supported use. Include the necessary tools, dependencies, assets and configuration, then give a small example the reader can try. Explain important defaults, compatibility limits and operational risks before they affect the reader.

| Project | First use | Useful next link |
| --- | --- | --- |
| Library | Install and import the package, make a public call and show the result | Package reference and executable examples |
| Client | Identify the service, configure authentication and send a request with a recognizable response | Service contract, error handling, timeouts, retries, pagination or limits |
| Server | Start locally with representative configuration and verify a request or health check over a supported transport | API, deployment, operations or migration guide |
| Command-line tool | Run a typical command with sample input and show its output, exit status or file change | Command help or troubleshooting guide |
| Shared tooling | Bootstrap from the consuming project, show the include or integration point and verify the resulting command | Command catalog, templates or extension points |

For example, after showing how to include this repository's `help.mak`, tell the reader to run `make help` from the consuming project root. They should see the commands described in the included Makefiles.

## Keep the path easy to find

Move deeper material to its authoritative owner and link directly to it. Keep essential setup sequences and non-obvious prerequisites in view. Avoid inventories of files, Make targets, CI jobs, routine development commands, configuration keys or generated APIs. Explain a directory only when its location matters to the task.

Where supported, reserve GitHub Markdown alerts such as `[!WARNING]` for consequences a reader might miss while skimming. Put the warning and the safe action together before the relevant step.
