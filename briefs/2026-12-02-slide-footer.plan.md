# Plan: a footer on the slide

The planner's answer to `briefs/2026-12-02-slide-footer.md` (branch `edit/2026-12-02-slide-footer`, brief 8e24ff6). Proposes D-004.

## First, on approval

Save this plan, exactly as approved, as `briefs/2026-12-02-slide-footer.plan.md` (you asked for this). Then write code.

## Context

Attendees lose track of which lecture this is, which part, whose and from when. The watcher already says it in `.live-line`, but full screen hides that line, and full screen is what goes on the wall. This plan draws the line as a footer inside the slide's frame, sized in `cqw`, so it reads the same full screen and in a window. Nothing is stored. Decks, the tree, the parser and recordings stay as they are.

## Answers to "To find out"

1. **Where it is drawn.** Inside `.slide`, as `[:footer {:class "foot"} (<deck/line/> line) [:span n " / " count]]`, after the section. `<slide/>` becomes `[section &opt class line]` and draws the footer only when `line` is given. Existing callers and the tests at `test/environment.janet:59-61` are unchanged.
   - **Centring.** `.slide > section` has `height: 100%`, so a footer after it would be clipped. The fix: `.slide` becomes a flex column, and `section` gets `flex: 1; min-height: 0` instead of `height: 100%`. The section then centres in the height the footer leaves. A slide without a footer looks exactly as it does now.
   - **Room.** The footer is about 1.3cqw of text plus 1.5cqw of bottom padding. Where there is a footer, `.slide:has(> footer) > section` drops its bottom padding from 4.5cqw to 1.5cqw. A dense slide therefore loses almost no room (net about 0.3cqw).
   - **`.live-line` goes.** The slide number moves to the footer's right end. The deck line sits on the left, muted, in the slide's own colours.
2. **Full screen.** Since `.live-line` is gone, its selector leaves the `body.watching:fullscreen` rule. Nothing else there changes. "Nothing but the slide" stays true, because the footer is part of the slide.
3. **Which pages.**
   - These carry the footer: the watcher's live slide, and the presenter's stage slide. The two click halves lie over the stage slide's footer and still work.
   - These don't: the "Next" preview, the orphans' previews, and the title card of a deck that is staged but not presented.
   - **The attending tab:** recommended yes. Its slide is the recorded deck's slide. `sections/of` already keeps each recorded section's `:title`, `:author` and `:date`, so the footer comes from the recording itself. That is also the brief's "recorded deck" test.
4. **The intro.** The decks under `presentations/` were checked. A later section usually opens on a content slide ("# What can a computer read?", "# Yesterday", "# Object", "# Telos · τέλος"), not on an intro. There are two exceptions:
   - `Formal-Techniques-of-Data-Modeling.md` section 2 opens with the course's title card, "# Formal Techniques of Data Modelling / ## Data Types…".
   - `CULS-Backend-2025.md` sections 2–5 each open on "## Future Backend Development".

   So only the deck's first slide drops the footer, and those section openers keep it, until the keeper says otherwise. For a recording, "first" means the original slide 0, read from `[:recorded :at i]`. It does not mean the recording's own slide 0, which is only the first slide the students happened to see.
5. **What is missing.** The schema requires a deck's `:title` (`schema.janet:39`), and a recording takes the live title. `<deck/line/>` drops what is absent. So a footer always has at least the title, and none is ever empty.
6. **The ledger.** Proposed **D-004**, dated 2026-12-02, "A presented slide carries a footer: author, deck, section, date", with grounds `briefs/2026-12-02-slide-footer.md`. It goes into `ledger.md` as `accepted` only when you accept it. Its "Where" is `environment.janet`.

## The change, file by file

- **`environment.janet`**
  - `<slide/>`: an optional third argument `line`. When it is given, append the footer: `(<deck/line/> line)`, and `(inc (line :slide)) " / " (line :count)`.
  - New `line/at [deck n]`: the footer's line for slide `n` of `deck`, or nil for the deck's first slide. It returns `{:title :section :author :date :slide :count}` and builds it the way `live/of` does (the section's own values over the deck's). For a recording, `:slide` and `:count` are the original ones, from `:recorded :at` and `:recorded :count`.
- **`watcher.janet` `<live/>`**
  - `(<slide/> (live :content) nil (if (pos? (live :slide)) live))`. The live slide already carries all six keys from `live/of`.
  - Drop the `.live-line` div. The title card stays as it is.
- **`presenter.janet`**
  - `<on-stage/>`: `(<slide/> (slide/at deck n) nil (line/at deck n))`. The side panel, with its position, part and deck line, stays: the lecturer's slide 0 has no footer.
  - `<attending/>`: `(<slide/> (slide/at deck n) nil (line/at deck n))`.
  - Preview calls are untouched.
- **`public/slides.css`**
  - `.slide` becomes a flex column. `.slide > section` gets `flex: 1; min-height: 0` in place of `height: 100%`.
  - Add `.slide > .foot`: flex, space-between, `padding: 0 6cqw 1.5cqw`, `font-size: 1.3cqw`, muted, `tabular-nums`. Add the `:has(> .foot)` padding rule.
  - Delete `.live-line`, and remove it from the full-screen rule.
- **`README.md` "Presenting"**: one paragraph. From its second slide on, every presented slide carries at its foot the deck, its section, its author and date, and its number. That holds on the wall in full screen and in the lecturer's stage. The footer is drawn, never written into a deck or a recording.
- **`CHANGELOG.md` 0.1.0**: "- A presented slide carries a footer, full screen too: deck, section, author, date and number; the deck's first slide goes without."
- **Not touched**: `tree.janet`, `parser.janet`, `recorder.janet`, the relay, and the decks.

## Tests

- **`test/environment.janet` `:slides`**
  - `<slide/>` given a line ends in `[:footer {:class "foot"} [:span {:class "deck-line"} "T · A · D"] [:span 2 " / " 2]]`.
  - `line/at deck 0` is nil, and `line/at deck 1` is a line.
  - In a deck in parts, a section's own author and date win over the deck's.
  - A section called as its deck is said once.
  - A deck with no author or date gives a footer of its title alone.
  - A recording whose `:recorded :at` is `[3 7]` gives the footer of its recorded section, numbered `8 / <count>`. With `:at [0 …]`, its slide 0 has none.
- **`test/watcher.janet`**
  - Presenting slide 1 of 3 shows no `<footer`.
  - `:next` gives `<footer class="foot">` with `The Intro · Josef · 2026-02-23` and `2 / 3`.
  - The staged title card has no `<footer`.
  - The existing `1 / 3` assertion moves to the second slide, because the number now lives in the footer.
- **`test/presenter.janet`**
  - On stage at slide 0, the stream has no `<footer`.
  - After `go next`, it has exactly one, on the stage slide: the preview has none.
  - The attending tab's recorded slide (the existing `elsewhere--course` setup) carries its recorded section's footer.
- **`test/recorder.janet`**: unchanged, and it passes. A recorded slide still holds only what `slide/clean` keeps.

## Verification

1. Check first that no dev demiurge of yours is running on this `dev` (ports 7880 and 4843).
2. Run the suite as `README.md` "Tests" says: `$env:JANET_PATH="dev"; $env:CONF="test/conf.test.jdn"; janet demiurge.janet test`. Everything passes.
3. On your go only, look at it by eye in a dev thicket: the watcher in a window and in full screen, a dense slide (a TI table, for example) to check it isn't clipped, and the stage.
4. Push nothing, and do nothing on the box.

## Commits (on `edit/2026-12-02-slide-footer`, only when you say so)

Each commit carries `Brief: briefs/2026-12-02-slide-footer.md`, `Drafted-by: Claude Opus 5.5 (claude-opus-5-5)`, and `Refs: D-004` once you accept it.

1. "Plan the footer on the slide": this plan, as `briefs/2026-12-02-slide-footer.plan.md`.
2. "Draw a footer on every presented slide but the deck's first": the code, the CSS, the tests, and `ledger.md` (D-004).
3. "Say in the README and changelog that a presented slide carries a footer".
