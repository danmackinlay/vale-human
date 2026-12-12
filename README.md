# vale-human

A [Vale](https://vale.sh) style for technical prose written by a person, not a marketing department.
It flags sales language, verbal tics common in AI-assisted drafts, teaser headings, and a few habits that hide what a sentence means.

## Use

Add the package to your project’s `.vale.ini` and sync it:

```ini
StylesPath = styles
MinAlertLevel = suggestion
Packages = https://github.com/danmackinlay/vale-human/releases/latest/download/human.zip

[*.{md,qmd}]
BasedOnStyles = human
```

```sh
vale sync
vale your-file.md
```

`vale sync` needs the network; ordinary `vale` runs read the local copy in `styles/human/` and work offline.
Commit `styles/human/` if you want a fresh clone to lint offline before its first sync.

For Quarto, add `qmd = md` under `[formats]`, and `TokenIgnores = (\{[.#][^{}\n]*\})` so attributes such as `{.callout-tip collapse="true"}` aren’t linted as prose.

Turn off a rule you don’t want with, for example, `human.StraightQuotes = NO` under the file glob.

## Rules

| Rule | Level | Flags |
|---|---|---|
| `ColonHeading` | warning | a colon in a heading |
| `Exactly` | warning | `exactly` or `precisely` more than twice in a document |
| `ExactlyWhen` | warning | `X exactly when Y` |
| `Handed` | error | `handed`, `hand it to` |
| `MetaphorAttractor` | warning | attractor metaphors (`seam`, `knob`, `lever` and similar) |
| `ModeLead` | warning | mode labels and lead-ins that announce instead of doing |
| `MovesWith` | warning | `moves with / against / like / by`, a motion verb that hides the map |
| `NarrateInterest` | warning | narrating one’s own interest |
| `ReadAs` | warning | `read X as Y`, `read through`, `read geometrically` |
| `RunsOn` | warning | `X runs on Y` for `depends on` |
| `Sincerity` | warning | sincerity claims (`honestly`, `genuinely`) |
| `Slop` | warning | words that sell instead of describe |
| `SlopMaybe` | suggestion | words that are slop unless used technically |
| `StraightQuotes` | error | straight quotes in prose (for sources typed with curly quotes) |
| `TeaserHeading` | warning | headings that open with What, Why, How, Which or When |

## Release

`make release TAG=v0.2.0` zips `human/` into `human.zip` and publishes it as a GitHub release with `gh`.
The `latest/download` URL above always serves the newest release.
