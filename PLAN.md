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

---

Based on `agents.md` specification. Execute steps sequentially; verify each step before moving to the next.

> **Status legend:** `[x]` done · `[~]` partial · `[ ]` pending
> **Current position:** Step 3 (HOME + MAP screens done; stage cards + gameplay next)

---

## Overview

- **Title:** صغار الحيوانات (Animal Friends Rescue)
- **Genre:** 2D Educational / Interactive Point-and-Click Rescue Game
- **Target Audience:** Young children (~6 years old)
- **Language:** Arabic (RTL, `dir="rtl"`, `lang="ar"`)
- **Core Loop:** Explore farm → listen to animal clues → interact with animal-held buttons → rescue 5 baby animals across 5 stages
- **Art Style:** Flat vector 2D, soft rounded edges (`border-radius: 24px` to `9999px`), soft shadows, no harsh outlines
- **Color Palette:** Warm Cream `#FDF8EE`, Soft Sage Green `#C8E6C9`, Gentle Mint `#80CBC4`, Warm Apricot `#FFD59E`, Soft Peach `#FFCCBC`, Barn Red `#E57373`, Soft Charcoal `#4A4A4A`

---

## Step 1: Project Setup & Theme Foundation — ✅ DONE

- [x] Set up RTL Arabic HTML layout (`dir="rtl"`, `lang="ar"`)
- [x] Load rounded Arabic font via Google Fonts (Cairo / Tajawal / Baloo Bhaijaan 2)
- [x] Define CSS custom properties for the pastel color palette
- [x] Farm background via `MainScreen.svg` (sky, clouds, hills, barn, fence)
- [x] Reorganized files: `style.css` → `css/style.css`, `app.js` → `js/app.js`

**Deliverable:** `index.html` + `css/style.css` with RTL layout, font, colors, and farm background. ✅

---

## Step 2: Custom SVG Characters & Reusable UI Components — 🟡 PARTIAL

- [~] Character SVGs exist in `assets/svg/characters/` (bunny, chick, lamb, duckling, calf, kitten, pony) — not yet wired into screens
- [x] **Character-Held Button** pattern (`.bunny-holder` + `.bunny-button`, icon-only, spring `:active`, breathing animation)
- [x] Back button SVG-only pattern (`.back-button-holder` + `.back-button-icon`, breathing, large)
- [x] Top **HUD** CSS (Star Counter pill) ready
- [ ] Arabic localization from `locales/ar.json` (not yet consumed by JS)

**Deliverable:** Reusable button/HUD components done; character SVG wiring + localization pending. 🟡

---

## Step 3: Screen 1 (Main Screen) & Screen 2 (Stage Select / Map) — 🟡 PARTIAL

- [x] **HOME Screen** (`#screen-home`): Bunny + Play button → navigates to `MAP`
- [x] **MAP Screen** (`#screen-map`, Page 2): `MapBG.svg` background, no title, SVG back button (RTL right, breathing) → `HOME`
- [x] Screen transitions (`showScreen()`) + `localStorage` state persistence (`currentScreen`)
- [ ] **Stage cards on map:** 5 pastel cards (stage number `١`–`٥`, animal face, star badge)
  - Stage 1: Baby Lamb (الخروف الصغير)
  - Stage 2: Baby Chick (الكتكوت الصغير)
  - Stage 3: Baby Duckling (البطة الصغيرة)
  - Stage 4: Baby Calf / Kitten (العجل / القط الصغير)
  - Stage 5: Baby Pony / Bunny (المهر / الأرنب الصغير)
- [ ] Stage card click → `GAMEPLAY` for that stage

**Deliverable:** HOME + MAP navigation done; stage cards + gameplay routing pending. 🟡

---

## Step 4: Screen 3 (Gameplay Mechanics & Audio/Visual Cues) — ⬜ PENDING

- [ ] **GAMEPLAY Screen** (`GAMEPLAY`):
  - Top header: `"اسمع النداء"` (stage instruction)
  - Hiding spot per stage (bush/haystack/pond-reeds/barn-door/fence)
  - Visual sound cue: animated concentric sound waves/ripples from hiding spot
  - Baby Bunny guide peeking from bottom corner
  - **Interactive Controls (lower-mid area):**
    - Sound Button (Apricot Yellow): Held by Baby Chick — plays animal sound (baa/cheep/quack/moo/neigh) + ripples
    - Rescue Button (Mint Green): Held by Target Baby Animal — rescues, celebration, awards star, advances
- [ ] Web Audio / sound playback for animal sounds
- [ ] Visual ripple/fallback when device audio is muted

**Deliverable:** Fully functional gameplay screen with audio cues and rescue mechanics.

---

## Step 5: Stage Variety & Celebration Flow — ⬜ PENDING

- [ ] Configure all 5 stages with unique animal, sound, hiding spot
- [ ] **Rescue Celebration Overlay:** happy jump, pastel confetti/hearts, star chime, smooth transition
- [ ] Star progression tracking in `localStorage`
- [ ] Complete all 5 stages progress unlock logic

**Deliverable:** All 5 stages functional with celebration flow and star tracking.

---

## Step 6: Polish & Child-Safety QA — ⬜ PENDING

- [ ] Large touch targets (`min 80px x 80px`)
- [ ] Prevent accidental double-clicks / text selection (`user-select: none`)
- [ ] Responsive scaling on tablets (iPad landscape) and desktop
- [ ] Stress-free feedback: no timers, no fail states, no harsh buzzers
- [ ] Wrong clicks: gentle wiggle / soft encouraging sound
- [ ] Right clicks: joyful animations, sparkles, star rewards
- [ ] Arabic RTL rendering throughout
- [ ] Verify all 5 stages complete and star counter updates
- [ ] Final cross-browser testing

**Deliverable:** Fully polished, child-safe web game ready for deployment.

---

## Progress Tracking

See `progress.md` for the detailed task checklist, current file structure, key implementation details, and session log.