# PLAN.md — Animal Friends Rescue Game Implementation Plan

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

Based on `agents.md` specification. Execute steps sequentially; verify each step before moving to the next.

> **Status legend:** `[x]` done · `[~]` partial · `[ ]` pending
> **Current position:** Step 3 through 5 substantially done; ripple animation, wrong-click feedback and device QA remaining

---

## Overview

- **Title:** صغار الحيوانات (Animal Friends Rescue)
- **Genre:** 2D Educational / Interactive Point-and-Click Rescue Game
- **Target Audience:** Young children (~6 years old)
- **Language:** Arabic (RTL via `Directionality` in `main.dart`)
- **Tech Stack:** Flutter (Dart) · `flutter_svg` · `shared_preferences` · `audioplayers`
- **Core Loop:** Explore farm → listen to animal clues → interact with animal-held buttons → rescue 5 baby animals across 5 stages
- **Art Style:** Flat vector 2D, soft rounded edges (`border-radius: 24px` to `9999px`), soft shadows, no harsh outlines
- **Color Palette:** Warm Cream `#FDF8EE`, Soft Sage Green `#C8E6C9`, Gentle Mint `#80CBC4`, Warm Apricot `#FFD59E`, Soft Peach `#FFCCBC`, Barn Red `#E57373`, Soft Charcoal `#4A4A4A`

---

## Step 1: Project Setup & Theme Foundation — ✅ DONE

- [x] Flutter project set up with RTL layout (`Directionality` → `TextDirection.rtl`)
- [x] Bundled rounded Arabic font `BalooBhaijaan2`
- [x] Pastel color palette tokens in `theme/app_colors.dart`
- [x] Farm background SVGs (`MainScreen.svg`, `MapBG.svg`, `BG.svg`)
- [x] Persistent state via `SharedPreferences` (`GameStateNotifier`)

**Deliverable:** `main.dart` + theme + assets with RTL layout, font, colors and backgrounds. ✅

---

## Step 2: Custom SVG Characters & Reusable UI Components — ✅ DONE

- [x] Character SVGs in `assets/svg/characters/` (bunny, chick, lamb, duckling, calf, kitten, pony)
- [x] `CharacterHeldButton` widget (icon-only, breathing + `:active`-style press animation, min touch target)
- [x] `StarCounter` HUD pill widget
- [x] `Responsive` helper (`utils/responsive.dart`) for screen-size-aware sizing

- [ ] Arabic localization from `locales/ar.json` (not yet consumed; strings hardcoded in Dart)

**Deliverable:** Reusable button/HUD components + responsive helper done; localization pending. ✅

---

## Step 3: Screen 1 (Main Screen) & Screen 2 (Stage Select / Map) — ✅ DONE

- [x] **HOME Screen** (`HomeScreen`): Bunny + Play button → navigates to `MAP`
- [x] **MAP Screen** (`MapScreen`): `MapBG.svg` background, no title, SVG back button (RTL right, responsive) → `HOME`
- [x] Screen routing via named routes (`/home`, `/map`, `/gameplay`)
- [x] **Stage cards on map:** 5 responsive pastel cards (stage number `١`–`٥`, star badge when completed)
  - Stage 1: Baby Lamb (الخروف الصغير)
  - Stage 2: Baby Chick (الكتكوت الصغير)
  - Stage 3: Baby Duckling (البطة الصغيرة)
  - Stage 4: Baby Calf (العجل الصغير)
  - Stage 5: Baby Pony (المهر الصغير)
- [x] Stage card tap → `selectStage()` → `GAMEPLAY`
- [x] Map layering fixed: background is the first `Stack` child; cards/buttons render on top

**Deliverable:** HOME + MAP navigation and responsive stage cards done. ✅

---

## Step 4: Screen 3 (Gameplay Mechanics & Audio/Visual Cues) — 🟡 PARTIAL

- [x] **GAMEPLAY Screen** (`GameplayScreen`):
  - Top header: `"اسمع النداء"` (stage instruction)
  - Hiding spot per stage (character SVG)
  - Baby Bunny guide peeking from bottom corner
  - **Interactive Controls:**
    - Sound Button (Apricot Yellow): Held by Baby Chick — plays animal sound (`audioplayers`)
    - Rescue Button (Mint Green): Held by Target Baby Animal — completes stage, celebration, awards star
- [ ] Visual ripple/concentric sound-wave animation from hiding spot
- [ ] Visual fallback when device audio is muted

**Deliverable:** Gameplay + sound/rescue done; ripple animation pending. 🟡

---

## Step 5: Stage Variety & Celebration Flow — 🟡 PARTIAL

- [x] Configure all 5 stages with unique animal, sound, hiding spot (`models/stage.dart`)
- [x] **Rescue Celebration Overlay:** animal, message, Map / Next buttons
- [x] Star progression + completed stages persisted via `SharedPreferences`
- [ ] Gentle wrong-click feedback (wiggle + soft encouraging sound)

**Deliverable:** Stages + celebration + star persistence done; wrong-click feedback pending. 🟡

---

## Step 6: Polish & Child-Safety QA — 🟡 PARTIAL

- [x] Large touch targets (min `80px x 80px`)
- [x] Responsive scaling across phone, tablet and desktop browser (`Responsive` helper)
- [x] Arabic RTL rendering throughout
- [ ] Prevent accidental double-clicks (guard flags in place per action)
- [ ] Stress-free feedback: no timers, no fail states, no harsh buzzers (verify)
- [ ] Verify all 5 stages complete and star counter updates on device
- [ ] Final cross-device testing

**Deliverable:** Mostly polished; final device QA pending. 🟡

---

## Progress Tracking

See `progress.md` for the detailed task checklist, current file structure, key implementation details, and session log.
