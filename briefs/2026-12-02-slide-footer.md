# Brief: A footer on the slide

## Telos

Attendees lose the thread: they look away, come in late, or see the wall from the back of the room, and nothing on it says what lecture this is, which part of it, whose, or from when.
The students' page already says it, in `.live-line` under the slide (`<deck/line/>`: title · section · author · date, and the slide's number), but full screen hides that line on purpose ("Full screen is for the wall: nothing but the slide", `public/slides.css`), and the wall is exactly where the attendees look.
Judge "done" by that: every presented slide, on the watcher, in full screen and out of it, carries at its foot the lecturer's name, the deck's title, the section's title and the date, in the slide's own proportions, so it reads the same on the wall as in a window; nothing of it is written into the decks or the recordings; all shown by tests.

## What to read first

1. `AGENTS.md`, `TELOS.md` and `ledger.md` here, and through them tots' rules at `governance-4`. `HANDOVER.md`: its newest sections.
2. `environment.janet`: `<slide/>`, `section/at`, `<deck/line/>`.
3. `tree.janet` `live/of`: the live slide already carries `:title`, `:section`, `:author` and `:date`, a section's own falling back to the deck's.
4. `watcher.janet` `<live/>`; `presenter.janet` `<on-stage/>` and `<attending/>` (around its `<slide/>` calls); `recorder.janet` `slide/clean` and `sections/of`.
5. `public/slides.css`: `.slide`, `.slide > section`, `.live-line`, `.deck-line`, the `body.watching:fullscreen` rules.
6. `parser.janet` (the frontmatter: `author`, `date`, `title`), `README.md` "Decks", `presentations/Present-Star.md`.
7. `test/environment.janet` (the `<deck/line/>` asserts), `test/tree.janet`, `test/presenter.janet`; `CHANGELOG.md`.

## What is decided

- Nothing new is read or kept: the name is the section's `author`, the presentation's name is the deck's `title`, the section is the section's `title`, the date is the section's `date`, each falling back to the deck's as `live/of` does already. The tree, the parser and the decks' Markdown are not touched.
- The footer is drawn, not stored: it is not part of a slide's content, so the recorder records what it records now and a recording, presented later, gets its footer from its own sections.
- The one line `<deck/line/>` makes is the footer's text, with its rule that a section called as the deck is not said twice.
- The deck's first slide, its intro, has no footer: it says what the lecture is already (keeper, 2026-12-02).

## To find out before the plan

These are the analyst's proposals for the planner to check against the code and bring back, not decisions already accepted.

- **Where it is drawn.** The proposal: inside the `.slide` frame, as a `[:footer]` after the `[:section]`, so it is sized in `cqw` with the slide and goes full screen with it. `<slide/>` takes the live (or the part) as an optional argument and draws the footer only when given one. Bring back whether this keeps `.slide > section` centred within the remaining height, and what `.live-line` keeps: the proposal is that it keeps only the slide's number, or goes, the number moving into the footer's right end.
- **Full screen.** The rule "nothing but the slide" stays true: the footer is part of the slide. Confirm the `body.watching:fullscreen` rules need no change beyond `.live-line`.
- **Which pages.** The proposal: the watcher's live slide, and the presenter's stage slide, so the lecturer sees what the wall shows; not the "Next" preview, the orphans' previews, nor the title card of a deck staged but not presented (it shows the title already). The attending tab: bring back whether its slide should carry the footer of the lecture it records.
- **The intro.** The proposal: no footer when the slide is the deck's first (`:slide` 0), the only intro the keeper named. Bring back whether each later section's first slide is an intro too in the decks under `presentations/`, so the keeper can say whether they also go without one; until then they carry it.
- **What is missing.** A deck without `author` or `date` leaves them out, as `<deck/line/>` does; a deck with none of them still has its title. Confirm no empty footer is ever drawn.
- **The ledger.** This changes what full screen shows, so it is the keeper's decision: propose D-004 ("A presented slide carries a footer: author, deck, section, date") with this brief as its grounds.

## The steps

1. Plan from the sources above: the answers to the questions, the changes file by file, `README.md` ("Presenting", the watcher's full screen) and `CHANGELOG.md` with them, and the tests that show each case (the live slide carries the footer with author, title, section and date; a section's own author and date win over the deck's; a section called as its deck is said once; a deck with no author or date has a footer of its title; the deck's first slide, the preview and the title card have none, and the second slide has one; a recorded deck's slide gets its footer from its recorded section). Show the plan to the keeper before writing code.
2. Carry it out on `edit/2026-12-02-slide-footer`. The whole suite passes, run as `README.md` "Tests" says, with `JANET_PATH` set to this repository's `dev`.
3. Report the result and any deviation. The analyst checks it against the Telos; the keeper merges.

## Rules

- Plan first and show the plan to the keeper before writing code.
- Change only Present Star's own files; not the tree's state, the parser, the relay or the recorder's records.
- Nothing on the box; no push unless the keeper asks.
- Commits carry `Brief: briefs/2026-12-02-slide-footer.md`, `Drafted-by:` with the model and version, and `Refs: D-004` once the keeper accepts it.
