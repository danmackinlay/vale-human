# vale-human

A [Vale](https://vale.sh) style for technical prose written by a person, not a marketing department.
It flags sales language, verbal tics common in AI-assisted drafts, teaser headings, and a few habits that hide what a sentence means.

## Install in a new repository

1. Install Vale 3.18 or later (`brew install vale`; other platforms: <https://vale.sh/docs/install>).
   Earlier versions mishandle `$$` display maths and skip the rest of the file.
2. Create `.vale.ini` at the repository root:

   ```ini
   StylesPath = styles
   MinAlertLevel = suggestion
   # Skip quotations: the rules’ own blockquote exclusion covers only a quote’s first paragraph.
   SkippedScopes = script, style, pre, figure, blockquote
   Packages = https://github.com/danmackinlay/vale-human/releases/latest/download/human.zip

   [formats]
   qmd = md

   [*.{md,qmd}]
   BasedOnStyles = human
   # Quarto and Pandoc attributes such as {.callout-tip collapse="true"} are syntax, not prose.
   TokenIgnores = (\{[.#][^{}\n]*\})
   ```

   Drop the `[formats]` block if you don’t use Quarto.
   The `SkippedScopes` line adds `blockquote` to Vale’s default list, so quoted text is never linted.
   Without it, Vale (up to 3.31 at least) lints the second and later paragraphs or list items of a quotation.
3. Fetch the style with `vale sync`, which writes `styles/human/`.
4. Decide whether to commit `styles/human/`.
   Committed, a fresh clone lints offline at once; run `vale sync` and commit again to take a new release.
   Ignored (add `styles/human/` to `.gitignore`), each clone and CI job runs `vale sync` first, which needs the network.
5. Lint with `vale <file>`, or `vale .` for the whole tree.
   One rule is an error (`Handed`), so `vale` exits non-zero when it fires; use `vale --no-exit` in a hook that should only warn.

Ordinary `vale` runs read the local copy and work offline; only `vale sync` needs the network.

## Adjust

Under the file glob in `.vale.ini`:

- turn a rule off: `human.MetaphorAttractor = NO`;
- change a rule’s level: `human.Handed = warning`;
- combine with a style of your own: `BasedOnStyles = human, mystyle`, with `mystyle/` in `styles/`.

Suppress a rule for a passage with `<!-- vale human.ReadAs = NO -->` … `<!-- vale human.ReadAs = YES -->`.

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
| `TeaserHeading` | warning | headings that open with What, Why, How, Which or When |

## Release

`make release TAG=v0.2.0` zips `human/` into `human.zip` and publishes it as a GitHub release with `gh`.
The `latest/download` URL above always serves the newest release.
