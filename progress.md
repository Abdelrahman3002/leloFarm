# progress.md — Animal Friends Rescue Game Progress Tracker

## PRIMARY USER — ALWAYS REMEMBER: This game is built for a 6-YEAR-OLD CHILD.

**Target Age:** ~6 years old
**Design Rules for Every Change:**
- Minimum 80px × 80px touch targets — small hands need big hit boxes
- Icon-only buttons — no text labels (6-year-olds may not read fluently)
- Zero timers, zero fail states, zero harsh buzzers — stress-free only
- Wrong clicks: gentle wiggle + soft encouraging sound
- Right clicks: joyful animations, sparkles, star rewards
- Soft rounded edges (24px–9999px), pastel palette, no harsh black outlines
- Generous whitespace, uncluttered screens
- Character-held UI: every button held by a cute baby animal character
- Friendly rounded Arabic font (Baloo Bhaijaan 2 / Tajawal / Cairo); RTL always
- Responsive to any screen size — every padding/position/size scales with the screen

---

> **Instructions:** Update this file after completing each step or task.
> Mark items with `[x]` when done, keep `[ ]` for pending.
> Update the "Last Updated" date and current status after every session.

---

## 🟢 Project Status: IN PROGRESS

**Last Updated:** 2026-12-05
**Current Phase:** Flutter port — HOME + MAP done, responsive layout wired, gameplay in progress

---

## 📁 Project Structure (current — Flutter)

```
WebGame/  (Flutter app)
├── lib/
│   ├── main.dart                    # App root, GameState, StorageService, GameStateNotifier
│   ├── models/
│   │   └── stage.dart               # Stage model + kStages (5 stages)
│   ├── screens/
│   │   ├── home_screen.dart         # HOME: bg + Bunny-held Play button
│   │   ├── map_screen.dart          # MAP: bg + back button + 5 stage cards (responsive)
│   │   └── gameplay_screen.dart     # GAMEPLAY: sound/rescue buttons, celebration
│   ├── theme/
│   │   ├── app_colors.dart          # Pastel palette tokens
│   │   └── app_text_styles.dart     # Rounded Arabic text styles
│   ├── utils/
│   │   └── responsive.dart          # Responsive.of(context) sizing helper (w/h/s/padding)
│   └── widgets/
│       └── character_held_button.dart  # CharacterHeldButton + StarCounter
├── assets/
│   ├── audio/{music,sfx,ui}/
│   ├── fonts/BalooBhaijaan2.ttf
│   └── svg/{background,characters,ui,celebration}/
├── locales/ar.json
├── pubspec.yaml
├── agents.md                        # Full design spec (STRICT child-friendly rules)
├── PLAN.md                          # Step-by-step implementation plan
└── progress.md                      # This file
```

---

## 📋 Master Checklist

### Step 1: Project Setup & Theme Foundation

- [x] Flutter project set up with RTL layout (`Directionality` → `TextDirection.rtl` in `main.dart`)
- [x] Bundled rounded Arabic font `BalooBhaijaan2` (`assets/fonts/`)
- [x] Pastel color palette in `theme/app_colors.dart`
- [x] Farm background SVGs (`MainScreen.svg`, `MapBG.svg`, `BG.svg`)
- [x] Persistent `GameState` via `SharedPreferences` (`GameStateNotifier`)

### Step 2: Custom SVG Characters & Reusable UI Components

- [x] Character SVGs available (bunny, chick, lamb, duckling, calf, pony, kitten)
- [x] `CharacterHeldButton` widget (icon-only, breathing + press animation, min touch target)
- [x] `StarCounter` HUD pill widget
- [x] `Responsive` helper (`utils/responsive.dart`) for screen-size-aware sizing

### Step 3: Screen 1 (Main Screen) & Screen 2 (Stage Select / Map)

- [x] `HomeScreen`: `MainScreen.svg` bg + Bunny-held Play button → MAP
- [x] `MapScreen`: `MapBG.svg` bg + back button (RTL right, responsive) → HOME
- [x] Screen routing via named routes (`/home`, `/map`, `/gameplay`)
- [x] 5 responsive stage cards (`١`–`٥`) with pastel colors + star badge when completed
- [x] Stage card tap → `selectStage()` → GAMEPLAY
- [x] Map layering fixed: background first in `Stack`, cards/buttons render on top

### Step 4: Screen 3 (Gameplay Mechanics & Audio/Visual Cues)

- [x] `GameplayScreen`: `"اسمع النداء"` header, hiding spot, Bunny guide
- [x] Sound Button (Apricot) — Chick-held, plays sound (`audioplayers`)
- [x] Rescue Button (Mint) — Animal-held, completes stage + celebration
- [ ] Visual ripple/concentric sound-wave animation on the hiding spot

### Step 5: Stage Variety & Celebration Flow

- [x] Configure all 5 stages (animal, sound, hiding spot) in `models/stage.dart`
- [x] Rescue Celebration overlay (animal, message, Map/Next buttons)
- [x] Star progression + completed stages persisted via `SharedPreferences`
- [ ] Gentle wrong-click feedback (wiggle + soft sound)

### Step 6: Polish & Child-Safety QA

- [x] 80px minimum touch targets on interactive buttons
- [x] Responsive scaling across all screens (`Responsive` helper: `w`/`h`/`s`/`padding`)
- [x] RTL rendering throughout
- [ ] Verify all 5 stages complete and star counter updates on device
- [ ] Final cross-device QA (phone portrait, tablet landscape, desktop web)

---

## ✅ Step-by-Step Progress Log

| Step | Status | Completed On | Notes |
| ---- | ------ | ------------ | ----- |
| Step 1 | ✅ Done | 2026-12-02 | Flutter project, RTL, font, palette, backgrounds, SharedPreferences state |
| Step 2 | ✅ Done | 2026-12-05 | CharacterHeldButton, StarCounter, Responsive helper |
| Step 3 | ✅ Done | 2026-12-05 | HOME + MAP, routing, responsive stage cards, map layering fix |
| Step 4 | 🟡 Partial | 2026-12-05 | Gameplay + sound/rescue done; ripple animation pending |
| Step 5 | 🟡 Partial | 2026-12-05 | Stages + celebration + star persistence done; wrong-click feedback pending |
| Step 6 | 🟡 Partial | 2026-12-05 | Responsive + RTL + touch targets done; device QA pending |

---

## 🔑 Key Implementation Details (for next session)

### Responsive sizing
- `lib/utils/responsive.dart` defines `Responsive.of(context)` built on `MediaQuery.sizeOf`.
- Reference design resolution: `1376 × 768` (matches background art).
- Helpers: `w(v)` (horizontal, `v × width/1376`), `h(v)` (vertical, `v × height/768`),
  `s(v)` (uniform, `v × shorter-axis scale` for fonts/icons/squares/radii),
  `padding(...)` / `symmetric(...)` / `all(...)` for `EdgeInsets`.
- **Rule:** never hardcode pixel values for padding, `Positioned` offsets, box sizes,
  font sizes, icon sizes, radii or shadows — always go through `Responsive`.

### Screen layout
- Every screen is a `Scaffold` → `Stack` where the full-screen SVG background is the
  **first** child (paints bottom) and the interactive widgets follow so they render on top.
- `MapScreen` uses `StatefulWidget` to load completed stages from `GameStateNotifier`.

### State
- `GameState` (`currentScreen`, `selectedStage`, `completedStages`, `stars`) persisted in
  `SharedPreferences` under key `animalFriendsRescue` via `StorageService` / `GameStateNotifier`.

### Button pattern
- `CharacterHeldButton`: `GestureDetector` + breathing `AnimationController` + press
  scale/rotation; enforces `minTouch` hit target; icon-only SVG.

### Assets
- Backgrounds: `MainScreen.svg`, `MapBG.svg`, `BG.svg`.
- Characters: baby-bunny/chick/lamb/duckling/calf/kitten/pony.
- UI: StartButton.svg, backButton.svg, soundButton.svg, rescue.svg, heart.svg, star.svg.
- Audio: click.mp3, soft-wrong.mp3, success.mp3.

### ⚠️ Known issues / TODO
- `assets/svg/ui/backButton.svg` may be empty (0 bytes) — fill with an icon if it renders blank.
- Hiding-spot sound ripple animation not yet implemented.
- `locales/ar.json` not yet consumed (strings hardcoded in Dart).

---

## 📝 Session Notes

- **2026-12-01:** Created `PLAN.md` and `progress.md`. Project migrated to a Flutter app.
- **2026-12-02:** Flutter foundation — `main.dart` state + routes, theme tokens, HOME + MAP screens, `CharacterHeldButton`/`StarCounter`, `SharedPreferences` persistence.
- **2026-12-05:** **Map screen positioning fixes** — corrected back button placement (RTL `right`/`top`), eliminated stage-card height jump when a stage is completed (always render the star, transparent when unearned).
- **2026-12-05:** **Responsive refactor** — added `lib/utils/responsive.dart` (`Responsive.of(context)` with `w`/`h`/`s`/`padding`). Replaced every hardcoded padding, `Positioned` offset, box size, font size, icon size, radius and shadow across `home_screen`, `map_screen`, `gameplay_screen` and `StarCounter`.
- **2026-12-05:** **Map layering fix** — restored map UI (back button + responsive stage cards) with the background as the first `Stack` child so cards and buttons render above the background. `flutter analyze` clean.
