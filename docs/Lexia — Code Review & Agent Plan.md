# Lexia — Plan

@Eleonora · started Oct 23, 2026 · cleaned up Nov 8, 2026 (the finished tasks are one line each; their full
records are in git history and in the PRs)

Every term below is defined in `GLOSSARY.md`, and every decision with a trade-off is in `docs/adr/`.
On-screen wording follows the glossary.

## Status (Dec 9, 2026)

- **Released:** Lexia 0.5.0 (Nov 5, tag `v0.5.0`) and **Lexia 0.6.0** (Nov 8, tag `v0.6.0`:
  `Lexia-0.6.0-setup.exe` and `Lexia-0.6.0-portable.zip`, kept in `release\0.6.0\`). **Lexia 0.6.1** (Nov 8, tag `v0.6.1`,
  made from `v0.6.0`, files in `release\0.6.1\`): the same code with a corrected package `README.txt` (the
  0.6.0 one still described the console prototype). **Lexia 0.6.2** (Nov 8, tag `v0.6.2`, made from `v0.6.1`, files
  in `release\0.6.2\`): the same code with the new Discord invite (`https://discord.gg/vPsjF5NzPG`; the old one was
  broken). Main has the same invite.
- **Released: Lexia 0.7.0** (Nov 19, tag `v0.7.0`: `Lexia-0.7.0-setup.exe` and `Lexia-0.7.0-portable.zip`, kept in
  `release\0.7.0\`; the final 0.7, owner Nov 19; `release/0.7` merged into `main` by PR #24). CI failed at its fetch
  step, because `github.com/microsoft/onnxruntime` answers 404 since about Nov 17 (an outage outside Lexia); the local
  clear run passed. Done in 0.7: R50, ONNX Runtime telemetry off (ADR-0005); B10, new Voices instead of B8's Cori and Mike of `cf910fb`, and the Download sheet's catalogue at
  commit `cf910fb`; B13 (owner, Nov 17), the shipped Voices are the old Cori Medium of Bryce Beattie (the default;
  `rhasspy/piper-voices` commit `5041a7a`) and Norman, and ljspeech stops shipping (an update keeps it as the user's
  own Voice); B14 (owner, Nov 19), Norman stops shipping too (he mispronounces too much; an update keeps him as the
  user's own Voice), so the old Cori is the only shipped Voice; B11, a Voice the user adds from a file may be X-low, Low, Medium or High,
  and the Voice lists show "Cori (Medium)" with the file name as the tooltip; B9, an update keeps a Voice that Lexia
  no longer ships (owner, Nov 10): it becomes one of the user's own Voices; A6, row fragments and tight centred
  stacks in the Layout; L, the English recogniser fine-tuned to read pixel game fonts (owner Nov 10; L0-L3, L5, L6
  done: round 2 epoch 5 ships as `ocr_models/rec_en.onnx`). Open in L: L4 (new pixel-font Fixtures) and L7 (owner).
  B12 (owner, Nov 17): the Download sheet offers a short list that the owner picked and that is compiled into Lexia:
  Kristin, John and LJ Speech (all Medium, public domain, `rhasspy/piper-voices` at `cf910fb`). Lexia no longer
  fetches the catalogue. The owner will add more Voices to the list later (B12.4, the labels, waits until a Voice
  needs one). Cori (the old one) is the only shipped Voice, final (B14, owner Nov 19: Norman stops shipping). **G3** (owner, Nov 18): the Overlay and the
  read-along bar are drawn in Lexia's accent colour of the current light or dark mode; a Picked area has a soft
  see-through accent fill and no frame; the Block under the mouse, a press and the Drag have a see-through accent
  frame and no fill; the bar touches the line box (no gap). The colour settings (`overlay.hoverColor`,
  `overlay.pickedColor`) are removed; an old file keeps them, unread.
- **Now:** towards **Lexia 0.8** (owner, Nov 19: future changes go into 0.8). `vcpkg.json` says 0.8.0. The work goes
  on the version branch `release/0.8` (one version branch per version, merged into `main` at its release; CLAUDE.md,
  "How work runs"). Open from 0.7: L4 (new pixel-font Fixtures). CI fetches ONNX Runtime again (Dec 9); R51 makes
  espeak-ng build with MSVC 14.52.
- **Open, the owner's:** the by-hand checks (below), D7 (the tutorial video), A5 (games, browser, video).
- **Later:** G4, a Read-along bar that is easier to see (waits for the owner's mockups), E1, E2, E6, the
  Language UI, E7, language packs, B15, a Windows voice or NVDA, and N, new ways to read (Pointer reading, Saved
  areas, Cinematic mode) (Lexia 0.8; E7, B15 and N: owner, Dec 9); J, Linux on Ubuntu (Wayland and X11), X, a game
  controller, and E8, more Languages (Lexia 0.9; owner, Dec 9); H5, signing (Lexia 1.0).
- **GitHub issues (Dec 9):** the specs of 0.8: #26 (the parent, "Lexia 0.8") and its sub-issues #27 N0, #28 the
  Language UI, #29 B15, #30 N2, #31 N3, #32 N1, #33 E7, #34 G4 (label `ready-for-agent`; N0 blocks N1, N2 and N3,
  the Language UI blocks E7, G4 waits for the owner's mockups). The file-level steps stay in this plan.
- **History reset (Nov 5):** `Xencaye/Lexia` restarted from one commit. PR and issue numbers from before the reset
  (the old #1–#42) and the tag `v0.5.0` are in the private repo `Xencaye/Lexia-archive`. PR numbers from #1 up in this
  plan are in the new repo.

## How we work

The steps of a task (the roles of the overseer and the builders, the clear run, the docs review, the report) are in
`CLAUDE.md`, section "How work runs", and its Rules. This plan keeps only what is done and what is open.

## The owner's open checks

These are the by-hand checks of merged work. Each item is short; tick it here when it is done.

- [ ] **R36–R45 (review fixes, Nov 11).** Run as admin on: start Lexia again from a normal shortcut (no second tray
  icon; the running one opens its window); Setup with an elevated Lexia running offers to close it. Download or add
  a Voice for a Language that had none and hear it at once. Quit while the catalogue loads with the network blocked
  (Lexia ends in about a second). Pause a key card, let an Announcement play, stop the card, then pick text (it is
  read). Read-along under "He met Mr. smith. Then left." and "Wait... what? Yes!". settings.json with a `//`
  comment: change the Read key in the window, then edit the file (the key stays). Quit from the tray with the
  Settings window open and Narrator on (no hang). The speed slider drags smoothly.

- [ ] **L7 The game-font recogniser.** In Undertale: the instruction screen, the menu, dialogue and battle text read
  right aloud. A browser page and a video with subtitles read as well as before. In Unravel's menu, a lamp may be read
  as "3" (known). Agree the 22 font families added for round 2 (`docs/notes/training-fonts.md`, "round 2").

- [ ] **K7 Settings window.** Every page and sheet against `wireframe/html-reference/` (layout) and the mockups
  `wireframe/<page>.png` / `<page>_dark.png` (colours); keys and mouse; dark mode; 150 % / 200 % and a move between
  monitors. Key capture: F-keys, Alt and Ctrl combinations, F10, PrintScreen; Lexia's keys work again after a capture.
  **Narrator** (Win+Ctrl+Enter): the window opens at its title; Tab through the home page and hear each name and role;
  the power button says "Lexia On / Off" with its state, Space or Enter changes it; the six links read as links, the
  current page as selected; the Master volume and the Voice sliders say name and number, the arrow keys change them;
  the Voice choice says its value and opens with Alt+Down or Enter; the Delete voice dialog is read by its title and
  the page under it cannot be reached until Esc; on the Settings page each key says its action and key, a press starts
  the capture and the hint is read at once; the switches read as "switch" with on or off; a disabled Start minimised
  says it is unavailable; Narrator's actions work on every button; the download sheet's rows are read and the list
  scrolls to the focused one (if a switch is read badly, try CheckBox in `ControlTypeOf`). **Install:**
  the setup file on a PC without the WebView2 Runtime (the window opens); an update over 0.5 (the old `ui\` folder and
  `WebView2Loader.dll` are gone, `%LOCALAPPDATA%\Lexia\WebView2` is removed at the first start and logged;
  settings.json, Voices and Presets stay); the uninstaller (the program, the Run value; it asks about
  `%LOCALAPPDATA%\Lexia`). Setup closes a running Lexia when asked (also an elevated one); the Run as administrator task.
- [ ] **G1 Read-along bar.** With read-along on: the bar sits under the word you hear; at a hyphen at a Line end; on
  numbers; after Pause, Skip and Stop; with two Picks queued.
- [ ] **R48 Word marks with the Voices.** With read-along on, pick a text with two or more sentences and a number ("In
  2024 the old mill was sold for 3.5 million pounds."), with Cori and with a Voice you download or add from
  a file: does the mark move word by word, also in the second sentence, and not skip "old"? The first time a Voice
  speaks there is a short wait (the log says how long: "Made the aligned copy"); `%LOCALAPPDATA%\Lexia\aligned` then
  holds two files per Voice (about 60 MB for a Medium Voice) and the next start is as fast as before. Delete a Voice on
  the Voices page: its files in `aligned` go too. "Wait... then go.": "then" has no mark of its own (known). The
  uninstaller's offer to remove `%LOCALAPPDATA%\Lexia` removes the copies with it.
- [ ] **G2 Read-along layer.** With read-along on, in a browser and in Undertale, leave the Overlay while it speaks:
  the bar goes on under the heard word; mouse and keys still reach the game or page; the bar goes when the Reading
  ends, on Stop (Control bar, Speech key triple tap), Off and Quit; it is not in the next Shot; Pause keeps the bar on
  its word. With read-along off nothing stays, and no bar shows on the Overlay.
- [ ] **G3 Overlay and bar in the accent colour.** In light and in dark mode (Settings window, Dark mode; also
  Windows' own mode with the theme on "system"): press the Read key. A Block under the mouse has a thin see-through
  frame in the accent colour (you can read the text through it); press the button on it: the frame stays until you
  move far enough to make a Drag; a Drag shows the same frame round the area. After the Pick, the area is
  un-dimmed with a soft accent tint and no frame; a Block you hover that is already Picked keeps its tint. With
  read-along on, the bar under the heard word is the accent colour and touches the bottom of the line, in the Overlay
  and in the layer after you leave it, with the same colour. Check in a browser and in Undertale, at 100 % and
  150 %. Is the frame (2 px, about 60 %) and the tint (about 22 %) easy to see on a busy picture? Tell me if
  the numbers should change (`overlay_highlight.h`). An old settings.json with `overlay.hoverColor` loads without
  a note and keeps the keys.
- [ ] **K9 Settings page.** The page against your mockup (light and dark); hover and Tab over each switch and read the
  card; the read button on a switch's card; turn read-along off while the layer shows: the layer goes; Narrator reads
  a switch as a switch.
- [ ] **K10 Window buttons.** Drag the window by the empty area; minimise and close with the mouse, Tab + Enter,
  Alt+Space and Alt+F4; the shadow and the corners; 100 / 150 / 200 % and a move between monitors; Narrator reads both
  buttons.
- [ ] **K11 Read / stop button.** Click the speaker on a card: speech starts with the card's title, then its
  description, and the icon changes; click again: it stops; once more: it starts again from the title; a card that finishes shows the speaker again; another card shows
  the speaker and a click replaces the reading; a Pick queued behind a card goes on when the card is stopped; Narrator
  reads "Stop reading ..."; no shaking while it shows stop; 150 % and dark.
- [ ] **K12 Logo.** The exe icon in Explorer (large and small), the tray icon On and Off (16 and 32 px, on a dark and a
  light taskbar), the Setup icon and window, the Start menu entry; the glossary reads right to you.
- [ ] **K13 Palette.** Every page light and dark, the sheets (no mockup: they use the same tokens), the Control bar in
  a Session, the tray icons. The dark pairs below the contrast minimum (`palette_test.cpp`, reported, not changed):
  text on the accent 4.17 (key chip, needs 4.5), the enable button's text 2.83, the disable button's text 4.40, an icon
  button's hover 2.41, Help / size on the bar 1.73, accent on a bar tile 2.41, the bar tile edge 1.73; light: the idle
  window icons 1.35. Decide if any must change.
- [ ] **D9 Start options.** A fresh start (no settings.json) is Off and opens the window; turn On, Quit, start again:
  still On; run at startup with start minimised on and off, then sign out and in.
- [ ] **D10 Key card aloud.** Select each key, press play, with Lexia Off and On.
- [ ] **D4 / C5 in games.** In Undertale, the Control bar does not minimise the game (note whether bar clicks also
  reach the game); F6 and F7 reach the game when Lexia is silent.
- [ ] **A5 Grouping.** Undertale, a browser and a video with subtitles.
- [ ] **A6 Row fragments and centred stacks.** In Undertale and Deltarune dialogue (pixel fonts) and on a comic page
  (all-caps bubbles), click a line or a bubble: Lexia reads the whole line or bubble, in order, not one word. Menus
  (title screen, settings, save slots) still read one entry per click. A mixed-case centred prompt is still one
  Block per line (known limit).
- [ ] **H4 Installer pages.** Look at each page of Setup, light and dark.
- [ ] **B14 Norman stops shipping.** (a) A fresh install (Setup) and the portable zip offer only Cori: the Voice choice
  shows "Cori (Medium)" alone, the Voices page lists only Cori, and the Download sheet shows Kristin, John and LJ Speech
  (no Norman); `voices\` in the program folder holds `en_GB-cori-medium` only. (b) Update a 0.7 build that shipped
  Norman (with Norman active, Speed changed and a Preset saved): Norman is on the Voices page as one of your own
  Voices (Delete works), a settings.json that chose Norman still speaks with him and keeps its Speed, and the Preset
  loads into him; on a new install without that choice Cori is still the default. Delete him, Quit and start Lexia
  again: he stays deleted.
- [ ] **B13 The old Cori is the default.** On a new install (no settings.json) the Voice choice shows "Cori (Medium)"
  and Pick text speaks with it; "library", "anonymized" and "account" sound right (also at Speed, Pitch and Volume
  changed). Cori is the only Voice in the choice (B14). LJ Speech is not in the choice. Update a 0.7 build that had
  `en_US-ljspeech-medium` active, with its Speed changed: after the update LJ Speech is on the Voices page as your own
  Voice (Delete works), is still the active Voice, still speaks and keeps its Speed; delete it, Quit and start Lexia
  again: it stays deleted and Cori speaks. On a PC that has a Cori of `cf910fb` in `%LOCALAPPDATA%\Lexia\voices`
  (downloaded earlier), check which Cori speaks (the program folder's one, the old one, must win).
- [ ] **B12 The download list.** Open Voices, then the Download icon: the three rows (Kristin, John, LJ Speech, each
  about 61 MB) show at once, with no wait and no "Getting the list of voices" (turn the network off to check). LJ Speech
  shows "Installed" if it is one of your own Voices already. Download Kristin: the progress bar moves, Cancel works, and
  when it ends Kristin is in the Voice choice and speaks. Download John too. With the network off, Download shows the
  network message in the row, and "Try again" works when the network is back. The sheet shows no other Voice.
- [ ] **B10 Voices ljspeech and Norman.** Superseded: B13 replaced ljspeech by Cori as the default, B14 stopped shipping
  Norman (see the B14 check); the Download sheet is B12. Nothing to check here.
- [ ] **B11 Any quality, short names.** Add a High Voice from a file (for example `en_US-ljspeech-high`, 114 MB) and
  a Low one: both are added, listed as "LJ Speech (High)" and "… (Low)", and speak. The Voice choice shows "Cori
  (Medium)" and "LJ Speech (High)" (the one you added); hover the choice and each open row: the tooltip is the file name. The Download
  sheet shows short names with the file name on hover; the Delete sheet names the short name.
- [ ] **B9 Update keeps old Voices.** Update a 0.7 build with `en_US-ljspeech-medium` active, its Speed changed and a
  Preset saved (since B13 ljspeech is a Voice that Lexia no longer ships): LJ Speech is on the Voices page as your own
  Voice (Delete works), still speaks, keeps its Speed, and the Preset loads into it. Then delete it, Quit and start
  Lexia again: it stays deleted. Also update a 0.7 test build that had the Cori of `cf910fb` active: the old Cori
  (B13) has the same name and now speaks under it.

## Open tasks

### D7 Help video (owner)

A silent tutorial with captions in the Interface language, shipped in the package. The owner makes the video; the
Help page shows its place until then.

### G4 A Read-along bar that is easier to see (Lexia 0.8; waits for the owner's mockups)

Owner, Nov 19: the Read-along bar must be easier to see. The owner designs the new look and gives mockups; the code
starts when they come. Now (G3) the bar is a thin bar in the accent colour under the part of the Line that the Heard
word takes up, drawn by the Overlay and by the Read-along layer (`overlay_highlight.*`, `read_along_layer.*`).

- [ ] **G4.0 Mockups (owner).** The new bar in light and dark mode, on a light and on a dark background (a browser
  and Undertale), in `wireframe\`.
- [ ] **G4.1 The new bar (agent).** The Overlay and the Read-along layer draw the bar as the mockups show, with the
  same look in both. A new colour pair goes in `src/native_ui/palette.cpp` and `palette_test` (3:1). The Overlay
  never takes focus (ADR-0001). *Done when:* the clear run passes, and the owner's check (added with G4.1 to "The
  owner's open checks") passes.

### E7 Language packs (Lexia 0.8; after the Language UI, E1 and E2)

Owner, Dec 9: the user downloads a Language when they want it, from the Lexia repo. Now Bulgarian is in the Language
table (`kLanguages`, `src/language.cpp`) with `offered = false`, and the models load only from `models\` beside the
exe (`ResolveModelsDir`, `src/ocr.cpp`). The Voice download (`src/tts/download_list.*`, `voice_download.h`,
`DownloadSheet`) is the pattern to use again. A pack holds the recogniser model and the dictionary of one Language;
the Voice of a Language stays on the Voice download list.

- [ ] **E7.0 Where the packs live (agent, then owner).** The files of each pack are assets of a GitHub release of
  `Xencaye/Lexia` (for example the tag `lang-bg-1`). Lexia then distributes the models, so their licence notices go
  into `licenses/components/` and `docs/third-party.md`. The owner agrees before the first pack is published.
- [ ] **E7.1 The pack list (agent).** A list compiled into Lexia, as `DownloadList()`: for each pack the Language
  code and, for each file, the https URL (pinned to the release), the size and the SHA-256 (BCrypt of Windows, no new
  dependency).
- [ ] **E7.2 Download and remove (agent).** The files go to `%LOCALAPPDATA%\Lexia\languages\<code>\` through a
  `.part` file and a rename after the size and hash check. `ResolveModelsDir` looks in the exe `models\` first, then
  there. A Language is offered when its files are present (shipped or downloaded). Remove deletes only the folder of
  that pack, and only on the user's request.
- [ ] **E7.3 The Languages sheet (agent).** Beside the Language UI: each Language with Download or Remove and its
  progress, with the parts of the Voice `DownloadSheet`. Words in `strings/`.
- **Security.** Network only on the user's request (ADR-0005). The URLs are compiled in, https only and pinned to a
  release. Each file is checked by size and SHA-256 before the rename. The file names are plain (`IsSafeRelativePath`)
  and nothing is unzipped. An update never deletes a pack ("Updates keep the user's data"); the installer's
  `[InstallDelete]` never names the folder.
- *Done when:* a pack downloads, the Language is then offered and reads its Fixtures, Remove takes it away, `ctest`
  passes, and the owner's check is in "The owner's open checks".

### B15 Other speech engines: a Windows voice or NVDA (Lexia 0.8)

Owner, Dec 9: a switch lets the user read with the voice of Windows (as Narrator does) or with the voice of NVDA, not
with Lexia's Voice. Three engines: Lexia's Voice (the default), a Windows voice (all controls) and NVDA (text only,
fewer controls). Now `Speaker::Impl` (`src/speech.cpp`) calls `PiperVoice` directly, with no engine seam. The seam
to use is the `BlockSynthesizer` callback of `ReadingQueue` (`src/tts/reading_queue.h`): it gives `SpeechChunk`s
(samples and `PhonemeTiming`s) to `WaveOutSink`. The Read-along bar and the Announcements that pause a Reading at a
word need word timings from the engine.

- [ ] **B15.0 ADR-0010 (agent, then owner).** It amends ADR-0004 (Piper replaces SAPI): Lexia's Voice stays the
  default; a Windows voice and NVDA are choices. It says what each engine keeps and loses.
- [ ] **B15.1 The engine seam (agent).** A `SpeechEngine` interface in `src/tts/`; `PiperEngine` holds today's code
  with no change in behaviour. *Done when:* the `reading_queue` and `read_along_voice` tests pass unchanged.
- [ ] **B15.2 Windows voices (agent).** The OneCore voices (the voices that Narrator uses) through WinRT
  `Windows.Media.SpeechSynthesis.SpeechSynthesizer`: the samples from its stream and the word boundaries from its
  metadata, made into `SpeechChunk` word timings, so Pause, Skip, Stop, the Read-along bar and the Announcements
  keep working. Speed, Pitch and Volume go to the synthesizer's options. The default is the Windows default voice.
  First check the API in Microsoft's docs (C++/WinRT from the Windows SDK, the word-boundary metadata, the lowest
  Windows 10 version). Limit: Windows has no documented API for the voice that Narrator uses, so Lexia lists the
  installed voices and the user picks one.
- [ ] **B15.3 NVDA (agent).** The NVDA controller client (`nvdaController_speakText`, `nvdaController_cancelSpeech`,
  `nvdaController_testIfRunning`): Lexia sends each Block as text. With NVDA there is no Pause (the Control bar's
  Pause is not available), Skip and Stop cancel the speech, there is no Read-along bar, and the Announcements go to
  NVDA too. If NVDA does not run, Lexia's Voice reads and an Announcement says so. First check that the client's
  licence is GPL-3 compatible; add it to `licenses/components/` and `docs/third-party.md`.
- [ ] **B15.4 The control (agent).** settings.json `speech.engine` = `lexia`, `windows` or `nvda` (default `lexia`,
  so an old file reads as today) and `speech.windowsVoice`. A "Speech engine" choice on the Voices page; with NVDA
  the Voice controls are hidden and a note says that NVDA uses its own voice settings. Words in `strings/`. The Voices
  page has no free row (`pages/layout.h`), so the owner checks the new layout.
- **Security.** No network: the OneCore voices are on the PC, and an online voice is not offered (ADR-0005). The NVDA
  DLL loads from the exe folder by its full path (`LoadLibraryExW`, no search path). The WinRT apartment and the
  object lifetimes stay on the speech thread. Recognised text never goes to the log.
- *Done when:* each engine reads a Pick, the controls work as the entry says, the clear run passes, and the owner's
  check is in "The owner's open checks" (with NVDA running and not running).

### N — New ways to read (Lexia 0.8)

Owner, Dec 9: three new ways to read: the pointer reads with no click, saved places on the screen each have a key,
and a Cinematic mode reads all new text while a cut scene plays. Today each Reading starts with the Read key, the
Overlay and a Pick. N0 comes first: N1.2, N2 and N3 need it.

**Security (all of N).** No network. No low-level input hooks; keys only through `RegisterHotKey` (ADR-0001). No
window of Lexia takes focus (ADR-0001). Recognised text never goes to the log. The settings.json values (names,
rectangles, keys) are checked: a limit on the name length, the rectangle clamped to the monitor, an unknown key
ignored.

- [ ] **N0 Shared parts (agent).** A capture of one rectangle with no dimmed copy (a `Shot::Capture` variant in
  `src/capture.cpp`); fix R24 and R25 there. The Read-along layer stays out of each capture
  (`SetWindowDisplayAffinity` with `WDA_EXCLUDEFROMCAPTURE`) only while Live Pointer reading or Cinematic mode is on,
  so that a screen recorder sees Lexia otherwise (D7). The flag needs Windows 10 2004, so Setup's `MinVersion`
  becomes `10.0.19041` (owner, Dec 9). A second `JobQueue` for the reading with no Overlay, so that the
  `CancelPending()` of `RunOverlay` does not cancel it, and one app function that reads an area with it.
  *Done when:* the clear run passes and the tests cover the new capture and the queue.

#### N1 Pointer reading (in the Overlay, and Live)

The glossary's **Hover** is the Block that a Click would read now, so this needs its own name: **Pointer reading**.

- [ ] **N1.1 In the Overlay (agent).** When the pointer stays on the same Block for a short time (0.6 s, a constant),
  Lexia reads it as a Click does (`UpdateHover`, `FindBlockAt`, `FinishPick` in `src/overlay.cpp`). A new Block stops
  the Reading that the pointer started before. It is cheap: the Analysis already has all the Blocks.
- [ ] **N1.2 Live (agent).** With no Overlay: a timer reads `GetCursorPos`. When the pointer stays still, Lexia
  captures an area round it (N0), recognises it on the second queue, finds the Block at the pointer and reads it if
  the text is new. A Session of the Read key pauses it.
- [ ] **N1.3 The control (agent).** settings.json `pointerReading` = `off`, `overlay` or `live` (default `off`). The
  card of Live says that it uses much more of the computer than the Overlay mode.
- *Done when:* both modes read the Block under the pointer, the clear run passes, and the owner's check (a browser
  and Undertale; the CPU use of Live) is in "The owner's open checks".

#### N2 Saved areas

The glossary's avoid list has "read area", so the new term is **Saved area** (a glossary entry with N2.1).
Example: a key reads "Tickets 0, Cash 500" in a resource-management game.

- [ ] **N2.1 Save an area (agent).** In the Overlay, Shift and a Drag save the rectangle (and read it). It gets a
  name ("Area 1") and no key; an Announcement says that it is saved. The Settings window does not open: it takes
  focus, and a full-screen game minimises.
- [ ] **N2.2 The key (agent).** Each Saved area can have a key (`RegisterHotKey`, ids from 100). The key captures that
  rectangle only (N0), with no Overlay, recognises it as a Drag does (`isDrag = true`) and reads it. A new press
  replaces the last Reading of that area. The keys are held only while Lexia is On; the clash check of
  `src/key_edit.cpp` covers them.
- [ ] **N2.3 settings.json (agent).** `savedAreas`: for each area the name, the monitor's device name, the rectangle
  as fractions of the monitor (so that it stays right after a change of resolution) and the key. An old file has no
  areas.
- [ ] **N2.4 The Saved areas sheet (owner's mockup, then agent).** From the Settings page: rename, set or clear the
  key, delete. The keys list has room for about 4 more rows only (`pages/layout.h`), so it is a sheet.
- *Done when:* an area saved in the Overlay reads with its key in a game with no Overlay, the clear run passes, and
  the owner's check is in "The owner's open checks".

#### N3 Cinematic mode (the whole monitor)

Owner, Dec 9: during a cut scene there is no time to press the Read key, wait and click. Cinematic mode watches the
whole monitor only.

- [ ] **N3.1 The Cinematic key (agent).** A key action (no key by default) turns the mode on and off; an
  Announcement says which. Off, the Read key and the Off switch end it.
- [ ] **N3.2 Change detection (agent).** Every 250 ms a capture of the active monitor (N0), made small and grey.
  Lexia recognises the screen only after it changed and then stayed still for 2 frames. One recognition at a time;
  frames are skipped while it runs. The comparison is pure code in a new `cinematic.*` (no Win32, unit-tested), as
  `layout.*` is.
- [ ] **N3.3 Only new text (agent).** Lexia compares the Blocks with the text that it read in the last seconds
  (normalised) and reads only the new text, in Reading order. If the queue gets long, older text that is not spoken
  yet is dropped.
- Risk for the owner's check: the recognition of the whole monitor uses many cores, so a game can stutter. The mode
  may need fewer detector threads.
- *Done when:* the mode reads the new subtitles of a cut scene once each, the clear run passes, and the owner's check
  (Undertale) is in "The owner's open checks".

### B12 The download list (Lexia 0.7)

Owner, Nov 12: Lexia **ships** Medium Voices only, so that the installer stays small. The **download list** may offer
any quality (X-low, Low, Medium, High). Owner, Nov 17: the Download sheet offers only a short list that the owner
picked by ear: **Kristin, John and LJ Speech** (all `en_US`, Medium, public domain, `rhasspy/piper-voices` at commit
`cf910fb`). The list is compiled into Lexia (`src/tts/download_list.cpp`), so opening the sheet makes no request:
Lexia no longer fetches or parses the catalogue. Lexia does not distribute these Voices: the user downloads each one
from its source. The research and the samples are in `docs/notes/voice-download-list.md`. The owner will add more
Voices later; adding one is one row in `download_list.cpp` (steps in the note).

- [x] **B12.1 Pick (owner, Nov 17).** Kristin, John and LJ Speech. The shipped Voice is final (Cori; Norman stopped shipping in B14).
- [x] **B12.2 The list (agent).** `DownloadList()` in `src/tts/download_list.*`: for each Voice the name, Language, quality,
  the base URL (https, pinned to a commit of `rhasspy/piper-voices`) and for both files the path, size and MD5, with
  the SHA-256 in a comment. `FetchVoiceCatalogue`, `ParseVoiceCatalogue`, `FilterCatalogueForLexia`, the catalogue
  thread of `VoiceTab`, `VoiceEventSink::CatalogueFailed`, the "could not get the list" view and `--sheet offline`
  are removed. `lexia_cli --voices-catalogue` prints the list with no network.
- [x] **B12.3 Quality (agent).** `QualityRule` and `VoiceProblem::NotMedium` are removed: every check accepts Piper's
  qualities (a later entry may be Low or High). The shipped Voices stay Medium: the package step
  (`cmake/notices.cmake`) fails if a `ship: true` Voice in `voices/voices.json` is not `-medium` (tested in
  `tests/notices_test.cmake`).
- [ ] **B12.4 Labels (set aside).** A label of allowed use, the licence name and link, and the credit in each row
  (owner, Nov 17: no labels while every Voice on the list is public domain). Do this when the owner adds a Voice that
  needs one (a CC BY Voice needs its credit); then the label and the licence link come from the list in the repo
  through `LinkUrl`, never from the network.
- **Security.** No network when the sheet opens, and only on the user's request for a download (ADR-0005). The base URLs
  are compiled-in constants, https only (`DownloadVoice` refuses another base) and pinned to a commit. Each file is
  checked by size and MD5 before it is renamed, the paths are plain (`IsSafeRelativePath`, tested), and
  `CheckVoiceConfig` still checks the downloaded config. No catalogue JSON from the network is parsed now.
- *Done when:* the Download sheet offers the owner's three Voices at once, a Voice downloads and speaks, `ctest`
  passes, and the owner's by-hand check is in "The owner's open checks". (Done, except the by-hand check.)

### Open code-review findings (low priority; fix when the area is touched)

| # | Where | Finding | Fix |
| --- | --- | --- | --- |
| R24 | `capture.cpp` | `CreateCompatibleDC` and `BitBlt` results are not checked: a failed capture (secure desktop, locked session) gives a black Shot reported as success, so "Screen capture failed" never comes. | Check both, return false |
| R25 | `capture.cpp` | The DIB bits are read right after `BitBlt` without the `GdiFlush()` that the CreateDIBSection docs ask for. | `GdiFlush()` after `BitBlt` |
| R33 | `main.cpp` | `SetProcessDpiAwarenessContext` is imported statically, so the `SetProcessDPIAware` fallback never runs (the exe does not load before Windows 10 1703). | Remove the fallback; the manifest declares PerMonitorV2 |

R1–R23, R26–R32 and R34–R51 are fixed (Phase 0, A, C, D, E; R36–R45 from the whole-codebase review of Nov 11,
fixed on `feat/L` at the owner's request, this once; later review fixes go on their version's branch):

| # | Where | Finding | Fix |
| --- | --- | --- | --- |
| R36 | `instance.cpp` | A non-elevated launch could not open an elevated Lexia's mutex (access denied) and took itself for the first Lexia; the installer's check failed the same way. | DACL of the user and SYSTEM with a Medium label; access denied = another Lexia runs (`ClassifyMutexCreate`, tested) |
| R37 | `voice_tab.cpp`, `speech.*` | After a Voice was added or downloaded, the Speaker kept its loaded Voices, also a remembered "no Voice", until a restart. | `Speaker::VoicesChanged` after an add or download |
| R38 | `voice_tab.cpp`, `net/` | The catalogue fetch could not be cancelled, so Quit (and the Run as admin relaunch) could wait a minute on a bad network. | `FetchCancel` closes the request handle; `~VoiceTab` cancels both fetches. Residual: after `Cancel()` the fetch can make one more call with the closed handle value, which fails (very unlikely: a reused value makes the other download fail its MD5 check) |
| R39 | `reading_queue.cpp` | `StopReading` during an Announcement cut it off and left the queue paused for the next Reading. | A playing Announcement is never cut off; the held pause ends with its Reading (4 tests) |
| R40 | `voice_tab.cpp` | Every state push read both Voice folders and every Voice JSON on the UI thread (twice per slider step). | Cached list, read again after a change |
| R41 | `app.cpp`, `settings.*` | A settings.json reload put back hotkeys, the Control bar and the Interface language whose save had failed. | `MergeReloadedSettings` for every field (6 tests) |
| R42 | `read_along.cpp` | The read-along sentence split did not match espeak-ng ("Mr. smith", "e.g. a", "Wait... what?"). Checked against the real Piper: "Mr. Smith went home." was already right. | `EndsSentence` as espeak-ng (8 tests) |
| R43 | `settings_window.cpp` | The destructor skipped `WM_DESTROY`, so the UI Automation provider was not detached in order. | `DestroyWindow` with the user data set, `destroying_` guard |
| R44 | `CLAUDE.md` | The module map put `key_chord.*` in `native_ui/` and had no `key_edit.*`. | Own row |
| R45 | `app.cpp` | One Home On / Off click pushed the state twice. | One push |
| R46 | `piper_voice.cpp`, `speech_chunk.*` | libpiper never clears its list of phoneme code points between sentences, so from the second sentence of a Block the chunk's `phonemes` began with the earlier sentences' groups. `PhonemeTimings` then took this sentence's alignments for them: every word cut after the first sentence was at the wrong place (found by the new `read_along_voice` test on a patched Voice). | `OwnPhonemes` keeps the last `num_phoneme_ids` entries (3 tests) |
| R47 | `read_along.cpp` | With more spoken words than text words ("2024" said as five words, "3.5" as three) the walk by the middle of each spoken word drifted and skipped the short words after the number ("old", "on", "the"). | `GroupSpokenWords`: every text word gets at least one spoken word, the cut points nearest the phoneme / letter shares (3 tests) |
| R48 | `voices/`, `piper_voice.cpp`, `onnx_alignment.*` | The Voice files of the 0.7 test builds (ljspeech, Norman, Cori and Mike; only Cori ships now) come from rhasspy/piper-voices and have no alignment output (the `w_ceil` tensor that piper's `patch_voice_with_alignment.py` exposes), so libpiper gave no phoneme timings. Then the Reading queue cut no words: no read-along mark, and an Announcement waited for the end of the sentence, not the word. Found by `ctest read_along_voice`. Also known, not fixed: libpiper leaves out the space after an ellipsis, so "Wait... then go." is two spoken words and "then" has no mark. | Done (owner chose "patch at load"): `PiperVoice::Load` loads a copy of a model without the output, patched by `AddAlignmentOutput` (one graph output appended; the weights unchanged), from `%LOCALAPPDATA%\Lexia\aligned` (`<name>.<size>-<time>.onnx` and its `.json`; made at the first load, written through a `.part` file and a rename, old keys removed, never through a link). If the copy cannot be made or loaded, the original is used and speech works without marks. `RemoveVoice` deletes the copies. The input is bounds checked (`onnx_alignment_test.cpp`, 16 tests). |
| R49 | `tests/uia_tree_main.cpp` | ctest `uia_tree` failed now and then (once in a full run while the owner used the desktop; once hung under CPU load). The client waited with fixed sleeps (50–300 ms) for work on the window thread and for UIA events, and the events check could start before UIA said a client listens, so the first look was lost; `OnUi` posted a thread message, which Windows drops in a modal loop (a COM wait in a UIA call), so the client waited forever; the restore used `SW_RESTORE`, which takes the foreground. | `WaitUntil` (each check waits for its condition, at most 5 s); the events check waits for `UiaClientsAreListening`; `OnUi` posts to a message-only window and has a 30 s deadline (a FAIL, not a hang); `SW_SHOWNOACTIVATE`; unbuffered output (253 -> 272 checks) |
| R50 | `ort_runtime.*`, `main.cpp`, `cli_main.cpp`, `piper_voice.cpp` | The official ONNX Runtime package for Windows (1.20.1) is built with telemetry on: it writes ETW (TraceLogging) events, which the Windows diagnostic service can send to Microsoft. Lexia did not turn it off, against ADR-0005 ("no telemetry"). Found from a Hacker News thread, Nov 19. | New `ort_runtime.*`: `SharedOrtEnv` calls `Ort::Env::DisableTelemetryEvents()` once, when it makes the process's one environment (a failure is an error in the log, a success one info line). `StartOnnxRuntime()` (never throws) runs it at the start of `lexia.exe` and `lexia_cli` and at the top of `PiperVoice::Load`, so it is off before any OCR or Voice session, also in a process with no `OcrEngine`; the switch is process-wide, so it also covers the environment of `piper.dll`. Check again when Lexia moves to ONNX Runtime 1.29 or later (a new telemetry client is reported there). |
| R51 | `cmake/patch_libpiper.cmake`, new `cmake/patch_espeak.cmake`, `CMakeLists.txt` | A fresh build failed with MSVC 14.52 (cl 19.52; the CI runner since Dec, and the owner's Visual Studio): espeak-ng's compat headers (`endian.h`, `unistd.h`, `getopt.h` at the pinned commit `212928b`) use `#if __has_include_next(...)`, which cl 19.52 rejects in C files (C7780, C1017). cl 19.51 built them. Found by CI on PR #25, Dec 9 (the ONNX Runtime download works again). | `patch_libpiper.cmake` gives libpiper's nested `espeak_ng_external` a patch step that runs `patch_espeak.cmake`: it puts `#define __has_include_next(x) 0` (if not defined) in front of each shim (Windows has no header to include_next). Both patches are independent and idempotent, and fail loudly if piper1-gpl or espeak-ng changed. The scripts' SHA-256 are on the patch command, so an old build tree runs the step again. A build tree made with an older, removed toolset still names its compiler: delete `build\lp`, `lp_src`, `lp_install` and `libpiper_external-prefix` once. Delete both patches when the pinned espeak-ng builds with cl 19.52 as it is. |

Unverified, for the owner: GDI `BitBlt` returning
black for exclusive-fullscreen or HDR games; the detector using every core while a game runs (stutter?).

### E — Bulgarian (Lexia 0.8; on hold, ADR-0007)

Lexia offers English only. E3–E5 are done and stay in the code; Bulgarian is in the Language table but not offered.

- [ ] **E1 Cyrillic fixtures.** 10+ Bulgarian screenshots with expected text.
- [ ] **E2 OCR quality.** Score `rec_cyrillic.onnx`; note confusions.
- [ ] **E6 The owner's Bulgarian Voice (owner).** The owner records their own voice and trains a Bulgarian Medium
  Piper Voice (decided Nov 5). Train from the clean Piper base
  (`rhasspy/piper-checkpoints/_base_model`, CC BY 4.0), not from a lessac-derived checkpoint. *Done when:* the Voice is
  in `voices/voices.json` with `ship: true`, has `licenses/components/voice-<name>.txt` (`docs/third-party.md`), and
  `lexia_cli --say "..." --lang bg --wav out.wav` speaks with it.
- [ ] **Language UI.** The Language selector, the Language key in the Settings window, a Control bar Language button,
  the Interface language choice (Settings and installer).

### E8 More Languages (Lexia 0.9)

Owner, Dec 9: more Languages in 0.9: **Latin-script European Languages** (for example German, French, Spanish,
Italian, Portuguese, Dutch, Polish) and **other Cyrillic Languages** (Russian, Ukrainian, Serbian). Each one comes as
a language pack (E7) and needs the Language UI. The owner picks the list of Languages in E8.0.

- [ ] **E8.0 The list (owner).** Which Languages, in which order.
- [ ] **E8.1 The recognisers (agent).** The Cyrillic recogniser of Bulgarian (`rec_cyrillic.onnx`) for Russian,
  Ukrainian and Serbian; PaddleOCR's Latin recogniser for the Latin-script Languages. First check that each
  dictionary has the letters of each Language, the licence (Apache-2.0 expected) and the source at a pinned commit.
  English keeps its own fine-tuned recogniser (`rec_en.onnx`).
- [ ] **E8.2 The Language table (agent).** A row in `kLanguages` (`src/language.cpp`) for each Language: code, names,
  script, model, dictionary, Alphabet. Serbian is written in Cyrillic and in Latin: its row says how the Lookalike fix
  and the Alphabet lock treat it.
- [ ] **E8.3 Fixtures (agent, then owner).** 5 or more screenshots with expected text for each Language (as E1);
  `score_layout.ps1` covers them. A Language is offered only when its score is good enough.
- [ ] **E8.4 Voices (agent, then owner).** One Piper Voice for each Language on the download list, with a licence
  that allows any use (the categories of `docs/notes/voice-download-list.md`); a label (B12.4) where a Voice needs its
  credit.
- **Security.** As E7: packs and Voices only on the user's request, from compiled-in https URLs, checked by size and
  hash.
- *Done when:* each Language of the list downloads, reads its Fixtures and speaks with its Voice, the clear run
  passes, and the owner's check is in "The owner's open checks".

### H5 — Free signing through SignPath Foundation (Lexia 1.0)

SignPath Foundation signs open-source projects for free (the publisher shown is "SignPath Foundation"). Signing runs
only from a GitHub Actions release workflow, and each release needs the owner's approval in SignPath. SignPath asks
that the project can be found with a simple Google search, so the owner works on that first. If the approval has not
come by the 1.0 release, 1.0 ships unsigned; nothing here blocks a release.

- [ ] **H5.0 Be found (owner).** A project page, the GitHub repo and releases linked from places people read.
- [ ] **H5.1 Apply (owner).** Multi-factor authentication on GitHub (later SignPath) for every member; apply at
  signpath.org with the repo URL. Done when SignPath gives an organisation id, a project slug and a release policy.
- [ ] **H5.2 Eligibility (agent, then owner).** Every shipped part against `licenses/components/` (all OSI or
  public domain / CC BY data); ask SignPath whether public-domain and CC BY data files (the Voice, icons, pictures) are
  acceptable. Also: the uninstaller, no hidden system changes, privacy (ADR-0005).
- [ ] **H5.3 Code signing policy (agent).** A "Code signing policy" section in a `README.md` at the repo root (there is
  none yet; the package has `package/README.txt`) (the attribution line, the
  roles, the privacy statement), linked from the release notes.
- [ ] **H5.4 Release workflow (agent).** `.github/workflows/release.yml` on a `v*` tag on `main` (and
  `workflow_dispatch` for a test run): `windows-latest`, **no caches** (SignPath's origin check), `fetch_deps.ps1`,
  configure with `-DLEXIA_INSTALLER=ON -DLEXIA_WARNINGS_AS_ERRORS=ON`, build, `ctest`, `score_layout.ps1`; actions pinned
  to a SHA; `permissions: contents: read, actions: read`; the token only in the secret `SIGNPATH_API_TOKEN`.
- [ ] **H5.5 Two signing requests (agent).** Sign `lexia.exe` first and put it back into `build\package\Lexia\`; then
  build the installer and the zip from that folder and sign the setup file; attach both to a draft GitHub release.
  The artifact configuration (`.signpath/artifact-configuration.xml`) takes the version from `vcpkg.json`.
- [ ] **H5.6 What is signed.** Only `lexia.exe` and the setup file; `piper.dll` (upstream code) is not signed under
  SignPath. `-DLEXIA_SIGN` (H3) stays for a certificate of the owner's own.
- [ ] **H5.7 Docs (agent).** `docs/signing.md` (the workflow, the approval, the secret, `signtool verify /pa /v`),
  CLAUDE.md (release steps). *Done when:* a `v1.0.0` tag gives a draft release whose setup file is signed by SignPath
  Foundation and installs and uninstalls on a clean PC.

### J — Linux on Ubuntu, Wayland and X11 (Lexia 0.9)

Decided Nov 5: Lexia also runs on Ubuntu (the current LTS, x64). Owner, Dec 9: Linux moves from 1.0 to **0.9**, on
**Wayland and X11** both (Wayland is Ubuntu's default session; many games run through XWayland or in an X11 session).
Windows stays first. The core is portable (OCR,
layout, Piper, the Reading queue, settings, strings, the widget tree of `src/native_ui/`); the shell is Win32 (keys,
capture, Overlay, Control bar, tray, audio sink, the Direct2D Settings window, start-up, single instance, elevation).
The rules stay: the Overlay never takes focus (ADR-0001), network only on request (ADR-0005), GPL-3-compatible only.
The 0.8 work comes too: the reading of N (Pointer reading, Saved areas, Cinematic mode) uses J3's capture; B15 is
Windows only (on Linux, Lexia's Voice reads).

- [ ] **J0 How Wayland and X11 work (ADR).** The owner chose both (Dec 9). Wayland gives no global keys, screen
  reading or no-focus window without the desktop's help; X11 (and XWayland games) allows all three. The ADR says, for
  GNOME on Ubuntu (and KDE if it is cheap), how Lexia gets each one on Wayland: the GlobalShortcuts and ScreenCast
  (or Screenshot) portals, the permission prompts the user sees, and an Overlay that does not take focus. Check each
  portal and its lowest desktop version on the owner's Ubuntu PC first; what Wayland cannot do gets a clear message.
  *Done when:* the ADR records it, tested on the owner's Ubuntu PC in both sessions.
- [ ] **J1 Platform seam.** The Win32 parts behind small interfaces, the Windows code unchanged; no behaviour change
  (tests and fixture score the same).
- [ ] **J2 Linux build and CI.** CMake + vcpkg with GCC or Clang; `lexia_core`, `lexia_tests`, `lexia_cli` first; a
  CI job on `ubuntu-latest`. *Done when:* `ctest` and `score_layout` pass on Linux.
- [ ] **J3 Keys and capture,** as J0 decides (X11: `XGrabKey`, `XGetImage` / XShm; Wayland: portals, or a clear message).
  Lexia finds the session at start (`XDG_SESSION_TYPE`) and uses the X11 or the Wayland path.
- [ ] **J4 Overlay and Control bar** that do not take focus from a full-screen game (owner's check: Steam / Proton).
- [ ] **J5 Audio, tray and Settings window.** PipeWire or PulseAudio; StatusNotifierItem / AppIndicator; the widget
  tree with a Cairo/Pango canvas and AT-SPI, or a new window.
- [ ] **J6 Start-up and settings.** XDG folders, a `~/.config/autostart` entry, one instance; no Run as admin.
- [ ] **J7 Package.** A `.deb` (maybe Flatpak or AppImage, decided in J0) with the models, Voices and notices.
- [ ] **J8 Your check.** A browser, a video with subtitles and a game on your Ubuntu PC, in a Wayland and in an X11
  session.

### X — Game controller (Lexia 0.9)

Owner, Dec 9: a game controller does the keys of Lexia and picks in the Overlay, so no mouse or keyboard is needed.
Today the input is keys only (`RegisterHotKey`, `src/hotkeys.h`; no low-level hooks, ADR-0001).

- [ ] **X0 How Lexia reads the controller (ADR, agent, then owner).** On Windows, XInput (`XInputGetState` on a
  timer: no hook, no focus needed; check that it reads while a game has the focus). Other controllers (PlayStation,
  Switch) through Steam Input, or later through Raw Input; the ADR says which. Risk: the game also gets each button
  and the stick, also while the Overlay shows, so a combination must be one that games seldom use.
- [ ] **X1 Button combinations (agent).** Each key action (Read, Pause, Speech, the Saved areas, Cinematic) can have a
  combination: hold a modifier button (View by default) and press a button. settings.json `controller`: on or off
  (off by default) and the combinations. The Settings page sets them as it sets keys; the clash check covers them.
- [ ] **X2 Picking in the Overlay (agent).** The stick moves a pointer that the Overlay draws (the real mouse pointer
  does not move); A is a Click, holding A and moving is a Drag, B leaves the Overlay. The Hover frame follows the
  pointer as it follows the mouse. The Control bar buttons can be reached with the D-pad.
- [ ] **X3 Words and help (agent).** The Help page and the key cards name the buttons. Words in `strings/`.
- [ ] **X4 Linux (agent, after J3).** The same through evdev (or SDL's game controller part, if its licence and size
  fit); the user may need to be in the `input` group: the ADR says how Lexia tells them.
- **Security.** No low-level hooks. No window takes focus. Only button state is read; nothing is sent to the
  controller. A new dependency (SDL) only after the licence check (`docs/third-party.md`).
- *Done when:* the Read key, a Click and a Drag work with an Xbox controller and no mouse, the clear run passes, and
  the owner's check (Undertale, and a game that uses the View button) is in "The owner's open checks".

### L — The English recogniser reads pixel game fonts (Lexia 0.7; the model ships, L4 and L7 open)

Owner, Nov 10: L goes into 0.7; training runs on the owner's RTX 3080; the trained model is committed to this repo;
the training data is not committed, only the list of fonts it was made from (`docs/notes/training-fonts.md`).

**Why.** On the Undertale instruction screen (`tests/fixtures/undertale_05`, distance 0.150) the reading order is
right but the recogniser reads "[Z or ENTER] - Confirm" as "t2 or EHTER]", "Cancel" as "Cance1", "Fullscreen" as
"Ful1screen" and "you" as "yoU". Image changes before recognition (invert, blur, padding) fixed some words and broke
others, so they were dropped. The fix is in the model: fine-tune `models/rec_en.onnx` on lines drawn in pixel fonts,
mixed with normal text so that other text does not get worse.

**What stays the same** (so `src/ocr.cpp`, `ctc.*`, the Alphabet mask and the Lookalike fix need no change):

- The architecture: `en_PP-OCRv3_rec` (SVTR_LCNet, about 8.6 M parameters; the training has a CTC and a SAR head, the
  export keeps only CTC). Training starts from PaddleOCR's published *training* checkpoint of that model.
- The input: one tensor `[1, 3, 48, W]` (W dynamic, a multiple of 4, at most 4096), BGR as OpenCV gives it,
  `x / 127.5 - 1`. Lexia resizes a crop to height 48 with `INTER_CUBIC` (up) or `INTER_AREA` (down): the training
  images go through **the same resize** (a small Python copy of `Recognize`'s steps), else the model learns pixels
  Lexia never gives it.
- The output: one tensor `[1, T, 97]` of softmax scores (blank + the 95 lines of `dict_en.txt` + space). `dict_en.txt`
  stays byte for byte the same (same characters, same order), so the classes keep their indices. The config keeps
  `use_space_char: True` and `max_text_length` 25 or more (a longer value only changes training).

**Tasks.**

- [x] **L0 Fonts and their licences (agent; owner to agree).** 70 font families are used: 25 pixel / bitmap and 45
  normal (22 added on Nov 11 for round 2, after the owner asked for more font sets), listed with author, source and
  licence in `docs/notes/training-fonts.md` and pinned by SHA-256 in `training/rec_en/sources.lock.json`.
  `fetch_sources.py` uses a font only if the licence file *in its download* contains the expected licence (OFL, CC0,
  BSD-2, Apache-2.0, Ubuntu Font Licence); all passed. The owner still agrees the 22 round 2 families (in the open
  checks). Undertale's own font
  ("8bitoperator JVE"; also the fan font "Determination Mono") is not used: its licence is unclear or non-commercial.
  Pixel Operator (CC0, same author, the earlier "8-bit Operator") is close to it and is used instead. Fonts only on
  itch.io (monogram, m5x7, m6x11, Pixeloid) and Kenney's are not used for now: no download a script can pin.
  **Allowed:** SIL OFL 1.1, CC0, public domain, CC BY (credit given), MIT / Apache / BSD-style, WTFPL, the Ubuntu
  Font Licence. **Not allowed:** a non-commercial (NC) or no-derivatives (ND) clause, "personal use only", "no AI or
  machine learning", no stated licence, or fonts taken out of a game's own files. *Done when:* the owner agrees the
  list.
- [x] **L1 Training data generator (agent).** `training/rec_en/` (Python, pinned `requirements.txt`; not built by
  CMake, not packaged). **Nothing generated is committed:** the work folder is `%USERPROFILE%\LexiaTrain` (outside
  the repo and OneDrive): the venv, PaddleOCR, the checkpoint, the fonts and books (`fetch_sources.py`), the lines
  (`gen_lines.py`, PaddleOCR `SimpleDataSet` format). The repo holds the scripts, the config, `sources.json` /
  `sources.lock.json` and the seed, so the same data can be made again.
  - **Text:** six public-domain Project Gutenberg books, game-style strings from templates (key prompts such as
  `[X or SHIFT] - Menu`, `LV 3  HP 12 / 20`, `v1.08`, menus, all-caps lines) and look-alike traps (`l1I|`, `O0`,
  `S5`, `Z2`). Only characters of `dict_en.txt`; at most 40 per line. No label equals a line of a Fixture's `expected.txt` (`gen_lines.py` refuses them, since
  Nov 11; the shipped model was trained before that check, on templates shaped after the Undertale screen, so its
  `undertale_05` gain is likely higher than on unseen games). "_" is kept in labels since Nov 11 (before, `clean()`
  turned it into a space: the shipped model never saw "_" and reads it as "...").
  - **Pixel fonts (40 %):** drawn at the font's own pixel size (found from the outline grid) without anti-aliasing,
  outline or shadow sometimes, scaled up by a whole or any factor with nearest neighbour (sometimes linear), as a
  game on a big screen. **Normal fonts (60 %):** anti-aliased, 11–44 px, sometimes blurred or JPEG-damaged.
  Caps-only fonts (Silkscreen, Bangers, Cinzel, small-caps cuts) get an upper-case label.
  - Each image is cut with the detector's loose margins, then resized to height 48 **exactly as `Recognize` does**.
  400 000 training lines and 2 × 2000 check lines (pixel / normal, other seeds) in about 25 minutes.
  - Not done: the real Fixture crops as a check set (`lexia_cli --dump-crops`); `try_model.ps1` scores the
  Fixtures directly instead.
- [x] **L2 Fine-tune (`training/rec_en/README.md`; run by the agent on the owner's PC, Nov 10-11).** PaddleOCR v2.9.1 (Apache-2.0) `tools/train.py`
  with `lexia_rec_en.yml`: from the pretrained `en_PP-OCRv3_rec` training checkpoint (pinned SHA-256), Adam with
  learning rate 0.0002 (1/5 of the original), cosine, 1 warm-up epoch, 10 epochs, batch 64, width 480, mixed
  precision (AMP O1). About 220 lines/s, so about 5 hours on the owner's RTX 3080 (6.4 GB used); `warm_files.py` reads
  every image once first (cold file opens on Windows made the first epoch 4x slower). Set-up (native
  Windows 11): Python 3.12, `paddlepaddle-gpu` 2.6.2 from PyPI (built for CUDA 11.8) with NVIDIA's CUDA 11.8 / cuDNN
  8.9 pip packages in the venv (no CUDA install; `common.ps1` puts their DLLs on PATH); `num_workers` 4,
  `use_shared_memory: false`; PaddleOCR's RecAug removed (it made the loader 4x slower than the GPU), and
  RecConAug too (it joins two lines' labels with no space, see round 1). PaddlePaddle 3
  was not used: its Windows package server answered 502 on Nov 10. A 3-minute trial (3000 lines, 3 epochs) already
  read "[Z or ENTER] - Confirm", "Cancel", "Fullscreen" and "lose" right on `undertale_05`, but 7 Fixtures got worse
  (small capitals read as lower case: the caps-only fonts above, fixed after the trial; spaces lost).
  **Round 1 (Nov 10-11, 10 epochs, best epoch 8):** on the check lines the CER fell from 8.80 % to 0.33 % (pixel) and
  from 1.61 % to 0.09 % (normal), and `undertale_05` read every word right (distance 0.150 -> 0.116), but 6 Fixtures
  got worse (lovebyte_01-03, undertale_01, unraveled_03, wha_01): spaces lost ("Version0.9.18": `RecConAug` joins
  two lines' labels with no space), letters read into icons and textures ("wwww", "w*": the model never saw a crop
  with no text), letters added in wide-spaced monospace ("Early A Access") and comic lettering filmed off a screen
  (wha_01), "III" read as "II". Not shipped. **Round 2:** `RecConAug` removed; `gen_lines.py` adds crops with
  no text labelled " " (4 %; Lexia drops a line with no letter or digit), letter and word spacing, thick comic
  outlines, a filmed-screen look, cloud and shape backgrounds, Roman numerals, version lines and user names; 22 more
  font families (`docs/notes/training-fonts.md`).
  **Round 2 result (Nov 11, best epoch 9):** CER 0.32 % pixel, 0.34 % normal; Fixture average distance 0.131 -> 0.121,
  Block-count error 1.29 -> 1.00; 9 Fixtures better, 2 worse: `undertale_02` (filmed, tilted pixel text: "did.*
  nunber") and `unraveled_04` (a blurred lamp read as "3"); also "_" read as "..." and comic speed lines read as
  "I". Not shipped. **Round 3:** filmed look on 10 % of pixel lines (was 3 %), a tilted line kept whole in its crop,
  blurred lights in the no-text crops, comic hatching behind text, more user names with "_".
  **Round 3 result (Nov 11, best epoch 10):** `undertale_02` right again, but average distance 0.138 and 3 Fixtures
  worse (the pixel hatching of an icon read as "WW" in lovebyte_01/02). **Epochs on the Fixtures:** every epoch 2-10
  of rounds 1-3 was scored; the best on the synthetic check lines is not the best on real screens. Best: **round 2,
  epoch 5** (average distance 0.131 -> 0.110, Block-count error 1.29 -> 1.00, CER 0.87 % pixel / 0.47 % normal,
  `undertale_05` all words right); only `unraveled_04` is worse (0.018 -> 0.045, beyond the 0.02 tolerance): a blurred
  lamp that every fine-tuned epoch reads as "3". **The owner chose to ship it (Nov 11).** The shipped model's data
  is made by the scripts at `5eae7a3` (the commit in the model's metadata); round 3 is in the history (`4e8678f`).
  The code review of Nov 11 then fixed the generator for the next training ("_", the Fixture-line check, the
  width rounding as `std::lround`, long lines shortened word by word) and the scripts (`score_epochs.ps1` sees a
  failed score and never reuses another run's export, `export.ps1 -Run`, the training commit from the run folder,
  `setup.ps1` / `fetch_sources.py` skip finished steps and keep a download cache).
  `score_epochs.ps1` scores each epoch on the Fixtures; `export.ps1 -Checkpoint iter_epoch_5` made the model.
- [x] **L3 Export to ONNX (agent).** `export.ps1`: `tools/export_model.py` (CTC head only), `paddle2onnx` 1.3.1
  with opset 14 (paddle2onnx raises it from 11 for `hard_swish`; ONNX Runtime 1.20.1 runs it), then
  `check_onnx.py`: one input `[N, 3, 48, W]`, one output `[N, T, 97]`, each time step adds up to 1; the CER on the
  normal check lines at most 0.5 points worse than the old model, on the pixel check lines better. The names change
  (`x` stays, the output is `save_infer_model/scale_0.tmp_0`); Lexia reads them from the session (`IoNames`).
  `try_model.ps1` runs `score_layout.ps1` with the new model in `models\` and puts the old one back.
- [ ] **L4 Fixtures (agent, owner gives screenshots).** New Fixtures with pixel fonts, each `screen.png` + `expected.txt`:
  the Undertale instruction screen cut to the instruction box only (`undertale_06`), the Undertale menu and battle text,
  Deltarune, and 3–5 other pixel-font games the owner plays. Add them to `tests/fixtures/baseline.json` with the old
  model's score *before* the model changes, so the gain shows.
- [x] **L5 The check (agent).** With the new model in `models\`: `ctest` and `.\scripts\score_layout.ps1` pass (no
  Fixture worse than the tolerance, the Block count not worse anywhere). `undertale_05` and the new pixel Fixtures read
  `[Z or ENTER]`, `Cancel`, `Fullscreen`, `you` right. On the check set: the character error rate on normal fonts does
  not rise by more than 0.5 points; on pixel fonts it falls. Report every Fixture before and after in the PR; then
  `score_layout.ps1 -SaveBaseline` with the reason.
  **Result (Nov 11):** `ctest` passes (914 tests). Every Fixture before -> after (distance, Block-count error):
  lovebyte_01 0.045 (0) -> 0.034 (0), lovebyte_02 0.018 (1) -> 0.036 (1), lovebyte_03 0.271 (5) -> 0.252 (2),
  oblivion_01 0.301 (2) -> 0.024 (1), twd_02 0.214 (4) -> 0.209 (4), undertale_05 0.150 (4) -> 0.115 (4),
  unraveled_04 0.018 (1) -> 0.045 (0), wha_01 0.078 (0) -> 0.020 (0); the other 9 unchanged. One exception, accepted
  by the owner: `unraveled_04` is worse than the tolerance (a blurred lamp read as "3"). `lovebyte_02` is also worse
  (0.018 -> 0.036), inside the tolerance ("Version 0.9.18" read as "Version n Q.9.18", where a line crosses the text,
  and an icon read as "e"). `undertale_05` reads
  `[Z or ENTER]`, `Cancel`, `Fullscreen`, `you lose` right. Check lines: CER 12.76 % -> 0.87 % (pixel), 3.61 % ->
  0.47 % (normal). New baseline saved: the model changed (average distance 0.131 -> 0.110). L6 checks: a clean clone
  of the branch with `fetch_deps.ps1 -SkipVoices` puts the model in `models\` with the pinned hash; the package's
  `THIRD-PARTY-NOTICES.txt` names the modified `rec_en.onnx` and the training fonts; `export.ps1 -Checkpoint
  iter_epoch_5 -Commit 5eae7a3` makes the committed file byte for byte. The full build ran in the working tree. The new pixel Fixtures
  wait for L4.
- [x] **L6 Ship it (agent).** The model is committed to this repo as `ocr_models/rec_en.onnx` (about 9 MB, a plain git
  file: below GitHub's limits, no Git LFS), with `ocr_models/README.md` (where it comes from, the training commit, the
  font list, the scores). `models/` stays git-ignored and made by `scripts/fetch_deps.ps1`: the script copies
  `ocr_models/rec_en.onnx` into `models\` (checked against a SHA-256 written in the script, as now) instead of
  downloading the deepghs `rec_en.onnx`; `dict_en.txt` stays the deepghs download. A retrained model replaces the file
  in a new commit (each version adds about 9 MB to the history, so retrain only for a real gain). `licenses/components/paddleocr-models.txt`
  says that `rec_en.onnx` is fine-tuned by the Lexia project from `en_PP-OCRv3_rec` (Apache-2.0; the changed file
  carries a "modified" notice, as Apache-2.0 asks) and names the training fonts with their licences and credits (a
  new `licenses/components/rec-en-training-fonts.txt` if the list is long; fonts are not shipped, so no `@covers`).
  `docs/third-party.md` gets the same in its table. The training scripts, the config and the data seed are in
  `training/rec_en/` so anyone can make the model again (GPL-3 spirit). *Done when:* a clean clone with
  `fetch_deps.ps1` builds, `ctest` and `score_layout.ps1` pass, and the package notices name the new model.
- [ ] **L7 Your check (owner).** In Undertale: the instruction screen, the menu, dialogue and battle text read right
  aloud; a browser page and a video with subtitles read as well as before.

**Security.** The app does not change: no network (ADR-0005), the model is still a file from `fetch_deps.ps1` checked
by SHA-256 before Lexia loads it. The training side: every download (fonts, the PaddleOCR checkpoint, Python packages)
pinned by URL and hash or version; the PaddleOCR checkpoint (`.pdparams`, a pickle format) only from PaddleOCR's own
URL; font files are untrusted input to FreeType / Pillow, so they are parsed only in the training venv (on the owner's PC), each in its own folder, scripts run with `python -I`; nothing from the user's screen is used, only the Fixtures
in the repo. (A `lexia_cli --dump-crops` was planned for L1 and not made; if it comes, it writes only to the folder it
is given and never logs recognised text.)

**Alternatives, not chosen now.** A word fix after recognition (a dictionary that turns "Cance1" into "Cancel") is
cheaper but guesses, and breaks names and codes. A newer recogniser (PP-OCRv4 / v5 English) may read pixel fonts better
without training, but has other input and output sizes and dictionaries, so `ocr.cpp` and the Alphabet mask change; it
can be scored with `lexia_cli` first if L does not reach its goal.

## Done (one line each)

- **Phase 0** (P0.1–P0.8): repo audit (R17+), git and `fetch_deps.ps1`, build hygiene (`/utf-8 /W4`), `lexia_core`
  split, doctest `lexia_tests`, `lexia_cli` and the Fixture score, the logger, CI.
- **A — Layout:** A1 baseline (`docs/notes/layout-baseline.md`), A2 failure classes (`docs/notes/layout-failures.md`),
  A3 fixes for L1, L3, L4 (Dist 0.1998 → 0.1412, BlkErr 4.22 → 2.39; L2 deferred), A4 `layout` knobs in settings.json,
  A6 (0.7) row fragments and tight centred stacks: `MergeRowFragments` joins the pieces of one row, all-caps centred
  tight stacks go on into the next Line, stacked Lines are ordered top first (Dist 0.1356 → 0.1310, BlkErr 1.76 → 1.29).
- **B — Speech:** B1 Piper in-process (ADR-0004), B2 Reading queue, B3 Announcements, B4 Voice controls (Speed, Pitch,
  Volume; Presets as files since D8), B5 Voice library, B6 Voice licences (`docs/notes/voice-licences.md`), B8 (0.7)
  the Voices Cori and Mike (replaced by B10); B10 (0.7) the shipped Voices `en_US-ljspeech-medium` and
  `en_US-norman-medium`, public domain and trained from scratch (the owner chose them by ear: the new Cori and Mike
  and the clean Joe and Jenny of `cf910fb` mispronounce common words), and the Download sheet's catalogue moved from
  `5041a7a` to `cf910fb`, the commit of `voices.json` (`docs/third-party.md`); B13 (0.7, owner Nov 17) the shipped
  Voices are the old `en_GB-cori-medium` of Bryce Beattie, the default (the copy of `rhasspy/piper-voices` at
  `5041a7a`, chosen by a per-Voice `source` in `voices/voices.json`, which `scripts/fetch_deps.ps1` uses and checks by
  SHA-256; public domain, trained from scratch on LibriVox recordings of Cori Samuel), and `en_US-norman-medium`;
  ljspeech stops shipping, and `AdoptRetiredVoices` (B9) keeps it as the user's own Voice, so an update loses
  nothing; B14 (0.7, owner Nov 19) `en_US-norman-medium` stops shipping too (it mispronounces too much): its entry and
  `licenses/components/voice-en_US-norman-medium.txt` are gone, the old Cori is the only shipped Voice, and the Download
  sheet never listed him; an update keeps his files and `AdoptRetiredVoices` makes him one of the user's own Voices (no
  code change); B12 (0.7, owner Nov 17) the Download sheet offers a short list compiled into Lexia (Kristin, John, LJ Speech
  of `cf910fb`, `src/tts/download_list.*`) and fetches no catalogue; B9 (0.7) an update keeps a Voice that Lexia no
  longer ships: Setup no longer empties `{app}\voices`, and `AdoptRetiredVoices` (`tts/voice_library.*`, called by
  `App::Init`) copies it into the user's Voices folder once (the names handled are kept in settings.json `adoptedVoices`, so deleting the Voice sticks; the rule "Updates keep the user's data").
  B11 (0.7, owner Nov 11) the user's own Voices in any of Piper's qualities (`tts/voice_library.*`: every check accepts the
  four qualities, or none stated; an odd quality word is `UnknownQuality`; since B12 `QualityRule` and `NotMedium` are gone),
  and the Voice names on screen (`voice_names.*`: "LJ Speech (Medium)", "Jenny (Dioco) (Medium)"; the file name is
  the tooltip of the Voice choice, its rows and the Download sheet's rows).
- **C — App core:** C1 `App`, C2 OCR worker, C3 safe Language switch, C4 live settings reload, C5 keys (F8, F7, F6; no
  quit key).
- **D — Tray, Settings window, Control bar:** D0 / D1 (HTML pages in WebView2, replaced by K), D2 tray, D3–D6 window and
  pages, D4 Control bar, D8 the paper design (ADR-0008 Run as admin), D9 start options, D10 the key card read aloud.
- **E3–E5:** the Alphabet lock, the Lookalike fix, a Voice per script Stretch.
- **F:** closed (became B1, ADR-0003, ADR-0004).
- **G — Read-along (0.6):** G1 the Read-along bar on the Overlay (PR #2), G2 the Read-along layer (PR #3); since K9
  one switch, "enable read-along" (`readAlong`, Off by default), controls both. Tests added after 0.6: edge cases of
  the pure core, the heard word and the layer window; `read_along_voice` (real Voices, see R46 to R48); and the rules
  of the layer as pure functions, `ReadAlongLayerWanted` and `EndsReadAlongLayer`, which `App` asks. G3 (0.7, owner
  Nov 18): the Overlay and the read-along bar in the accent colour, see-through marks (`overlay_highlight.*`), the bar
  with no gap, and the colour settings removed.
- **H:** H1 version from `vcpkg.json`, H2 licences and notices, H3 optional signing (`docs/signing.md`), H4 Inno Setup
  installer.
- **I1:** the string table (`strings/`).
- **K — Native Settings window (0.6, ADR-0009):** K0 reference shots, K1 toolkit, K2 window and simple pages, K3 Voices
  page, K4 Settings page and key capture, K5 UI Automation, K6 WebView2 and `ui/` removed, K8 the owner's first changes
  (PR #1); K9 new Settings page and switch cards (PR #5, texts PR #7), K10 own minimise and close buttons (PR #6), K11
  read / stop button (PR #8), K12 logo and the name "read-along" (PR #9), K13 final palette and SVG engravings (PR #10).

## Milestones

1. **M1 Agents can verify alone** — done.
2. **M2 Grouping you trust** — A done; A5 (your check) open.
3. **M3 Right voice per language** — English done (ADR-0007); Bulgarian waits for 0.8.
4. **M4 Lexia 0.5** — released Nov 5, 2026.
5. **M5 Lexia 0.6: Read-along and the native Settings window** — released Nov 8, 2026; your checks open.
6. **M6 Lexia 0.7** — released Nov 19, 2026 (tag `v0.7.0`; your checks open). Future changes after 0.6 (owner, Nov 8); R50 done (ONNX Runtime telemetry off); B10 done (new Voices instead of Cori and Mike of `cf910fb`);
   B13 done (the old Cori Medium is the default); B14 done (Norman stops shipping: the old Cori is the only shipped
   Voice, final); B11 done
   (any quality from a file, short Voice names); B9 done
   (an update keeps a Voice that Lexia no longer ships); A6 done (Layout: row fragments and tight centred stacks); L:
   the fine-tuned English recogniser ships (L0-L3, L5, L6 done; L4, the pixel-font Fixtures, and the owner's L7 open);
   B12 done (the download list: Kristin, John and LJ Speech; the owner extends it later; the owner's check open);
   G3 done (the Overlay and the read-along bar in the accent colour; the owner's check open).
7. **M7 Lexia 0.8: Languages and more ways to read** — E1, E2, E6, the Language UI, E7 (language packs); G4 (a
   Read-along bar that is easier to see); B15 (a Windows voice or NVDA); N0–N3 (Pointer reading, Saved areas,
   Cinematic mode).
8. **M8 Lexia 0.9: Linux, controllers and more Languages** — J (Ubuntu, Wayland and X11); X (a game controller);
   E8 (Latin-script European and other Cyrillic Languages).
9. **M9 Lexia 1.0: Signing** — H5 if SignPath accepts Lexia.

## Decisions

- **Free and open source, GPL-3.0-or-later** (ADR-0003). Free, no paid version.
- **Piper replaces SAPI** for all speech (ADR-0004). Lexia ships Medium Voices only, so that the installer stays
  small (owner, Nov 12). Lexia can use each of Piper's qualities: the user may add their own Voices in any quality
  (B11), and the download list may offer any quality (B12: the list is short and compiled in, Medium only for now).
- **The download list is the owner's pick** (Nov 12, Nov 17): a short list compiled into Lexia (`src/tts/download_list.cpp`:
  Kristin, John and LJ Speech), not the full catalogue; opening the sheet makes no request. A Voice gets a label of
  allowed use only if its licence needs one (none for now: all three are public domain). Lexia does not distribute
  these Voices (`docs/notes/voice-download-list.md`).
- **The default English Voice is the old Cori Medium** (owner, Nov 17, B13): Bryce Beattie's model, public domain,
  trained from scratch, at `rhasspy/piper-voices` commit `5041a7a`. The newer `en_GB-cori-medium` of `cf910fb` (base
  `hifi_tts_92`, CC BY 4.0) mispronounces common words and is not used. Norman, the second shipped Voice of the 0.7 test
  builds, stops shipping (owner, Nov 19, B14: he mispronounces too much), so Cori is the only shipped Voice. It is
  final (owner, Nov 19): the owner does not pick another shipped Voice.
- **The Overlay never takes focus; input from global hotkeys only** (ADR-0001). No low-level input hooks (anti-cheat).
- **PaddleOCR stays** (ADR-0002).
- **Network only when the user asks; the screen never leaves the PC** (ADR-0005).
- **English only for now** (ADR-0007, Oct 28): no Language UI until 0.8; Bulgarian stays in the code.
- **Run as admin** is a setting with a UAC relaunch (ADR-0008).
- **Native Settings window** in Direct2D with UI Automation (ADR-0009, Nov 7; supersedes ADR-0006, WebView2).
- **Inno Setup installer.** From 0.8 Lexia needs Windows 10 version 2004 (build 19041) or later (owner, Dec 9; N0).
- **New controls of 0.8** (owner, Dec 9): the builders place them with the existing widgets, and the owner checks the
  shots of `lexia_settingsshot` / `lexia_barshot` in the PR. Only G4 waits for the owner's mockups.
- **Updates keep the user's data** (owner, Nov 10): an update never deletes or resets settings, the user's Voices,
  Presets or the chosen Voice unless there is no other way; a Voice that a new version no longer ships stays usable
  as one of the user's own Voices (B9).
- **Linux on Ubuntu** (Nov 5), **in 0.9, on Wayland and X11** (owner, Dec 9); **a game controller and more
  Languages in 0.9** (owner, Dec 9); **the owner trains the Bulgarian Voice** (E6, Nov 5).
- **SignPath signing moved to 1.0** (Nov 7); 0.7, 0.8 and 0.9 ship unsigned.

## Open questions

- [ ] Target hardware for friends' PCs: any very old CPUs? Affects the ONNX Runtime build, the OCR speed budget and
  the Voice quality.
- [ ] **L (pixel fonts):** which other pixel-font games go into the Fixtures (L4)?
- [ ] **N1, N3:** the delay of Pointer reading (0.6 s) and the frame time of Cinematic mode (250 ms) are constants
  first. Do they become settings later?

## Sources

- [piper-voices voices.json — Hugging Face](https://huggingface.co/rhasspy/piper-voices/raw/main/voices.json)
