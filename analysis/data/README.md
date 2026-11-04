# Data policy

This folder is tracked by Git **on purpose**: experiment data that the thesis results depend on should be versioned so the analysis can be reproduced.

| Folder | Content | In Git? |
|---|---|---|
| `analysis/data/` | Pseudonymised experiment exports (generation runs, evaluations, metrics) | Yes |
| `analysis/data/private/` | Anything personal or sensitive: participant data, consent forms, raw logs with names or emails, unpseudonymised exports | **No** (git-ignored) |

Before adding a file here, check:

1. Does it contain personal data (names, emails, free text written by participants)? → `private/`, or pseudonymise first.
2. Does it contain copyrighted source documents in full? → don't commit; store references or hashes instead.
3. Is it large (more than ~50 MB)? → decide case by case (compress, sample, or keep outside Git and document where it is).

For each dataset, add a short entry below: file, source (Ogun commit + export date + experiment id), description.

See also `planning/ethics-and-data-plan.md`.

## Datasets

_None yet._
