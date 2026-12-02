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

---

> **Instructions:** Update this file after completing each step or task.
> Mark items with `[x]` when done, keep `[ ]` for pending.
> Update the "Last Updated" date and current status after every session.

---

## 🟢 Project Status: IN PROGRESS

**Last Updated:** 2026-12-02
**Current Phase:** Step 3 in progress — HOME screen + MAP screen (Page 2) built, stage cards & gameplay pending

---

## 📁 Project Structure (current)

```
WebGame/
├── index.html              # Both screens: #screen-home + #screen-map
├── css/
│   └── style.css           # All styles (moved from root → css/)
├── js/
│   └── app.js              # Game state + screen navigation (moved from root → js/)
├── assets/
│   ├── audio/
│   │   ├── music/.gitkeep
│   │   ├── sfx/.gitkeep
│   │   └── ui/             # click.mp3, soft-wrong.mp3, success.mp3
│   └── svg/
│       ├── background/     # MainScreen.svg, MapBG.svg, BG.svg
│       ├── characters/     # baby-bunny, baby-chick, baby-lamb, baby-duckling,
│       │                   # baby-calf, baby-kitten, baby-pony (.svg)
│       ├── celebration/.gitkeep
│       └── ui/             # StartButton.svg, backButton.svg, soundButton.svg,
│                           # rescue.svg, heart.svg, star.svg
├── locales/
│   └── ar.json             # Arabic strings (titles, stage names, sounds)
├── agents.md               # Full design spec (STRICT child-friendly rules)
├── PLAN.md                 # Step-by-step implementation plan
└── progress.md             # This file
```

---

## 📋 Master Checklist

### Step 1: Project Setup & Theme Foundation

- [x] Set up RTL Arabic HTML layout (`dir="rtl"`, `lang="ar"`)
- [x] Load rounded Arabic font via Google Fonts (Cairo / Tajawal / Baloo Bhaijaan 2)
- [x] Define CSS custom properties for the pastel color palette
- [x] Farm background via `MainScreen.svg` (sky, clouds, hills, barn, fence)
- [x] Reorganized files into `css/` and `js/` folders for clean structure

### Step 2: Custom SVG Characters & Reusable UI Components

- [ ] Create clean flat-vector SVG components (Baby Bunny, Chick, Lamb, Duckling, Calf/Kitten, Pony) — bunny in StartButton.svg used inline
- [x] Build **Character-Held Button** wrapper pattern (`.bunny-holder` + `.bunny-button` icon-only, spring physics, breathing animation)
- [x] Build top **HUD** (Star Counter pill CSS ready)
- [x] Add breathing animation to Bunny button (`@keyframes breathe`)
- [x] Back button SVG-only pattern (`.back-button-holder` + `.back-button-icon`, breathing animation, large size)

### Step 3: Screen 1 (Main Screen) & Screen 2 (Stage Select / Map)

- [x] Implement `HOME` screen (`#screen-home`): Bunny + Play button → navigates to MAP
- [x] Implement `MAP` screen (Page 2, `#screen-map`): `MapBG.svg` background, no title, back button (SVG icon, RTL right side, breathing)
- [x] Wire up screen transitions (`showScreen()`) and `localStorage` state persistence (`currentScreen`)
- [x] Back button on map returns to HOME
- [ ] Add 5 stage cards on map screen (stage number, animal face, star badge)
- [ ] Stage card click → `GAMEPLAY` for that stage

### Step 4: Screen 3 (Gameplay Mechanics & Audio/Visual Cues)

- [ ] Implement `GAMEPLAY` screen (title `"اسمع النداء"`, hiding spot, ripple animation, Bunny guide)
- [ ] Implement Sound Button (Apricot Yellow, Chick-held, plays animal sound + ripples)
- [ ] Implement Rescue Button (Mint Green, Animal-held, triggers celebration + star)

### Step 5: Stage Variety & Celebration Flow

- [ ] Configure all 5 stages (animal, sound, hiding spot)
- [ ] Build **Rescue Celebration Overlay** (jump, confetti, star chime, transition)
- [ ] Implement star progression + stage unlock logic in `localStorage`

### Step 6: Polish & Child-Safety QA

- [ ] Ensure 80px touch targets, `user-select: none`, responsive scaling
- [ ] Verify no timers/fail states/harsh buzzers; gentle wrong-click feedback
- [ ] Verify all stages complete, stars persist in `localStorage`
- [ ] Final cross-browser QA

---

## ✅ Step-by-Step Progress Log

| Step | Status | Completed On | Notes |
| ---- | ------ | ------------ | ----- |
| Step 1 | ✅ Done | 2026-12-01 | RTL, font, palette, MainScreen.svg, file reorg |
| Step 2 | 🟡 Partial | 2026-12-02 | Button patterns + breathing + back button SVG done; character SVGs pending |
| Step 3 | 🟡 Partial | 2026-12-02 | HOME + MAP screens done with navigation; stage cards + gameplay pending |
| Step 4 | ⬜ Pending | — | Gameplay & Audio/Visual Cues |
| Step 5 | ⬜ Pending | — | Stages & Celebration Flow |
| Step 6 | ⬜ Pending | — | Polish & Child-Safety QA |

---

## 🔑 Key Implementation Details (for next session)

### Screen navigation
- `js/app.js` uses `showScreen(el)` to toggle `.hidden` class on `#screen-home` / `#screen-map`.
- State stored in `localStorage` key `animalFriendsRescue`; `currentScreen` is `'HOME'` or `'MAP'`.
- On load, `init()` restores the last screen from state.

### Screens in `index.html`
- `#screen-home` — `MainScreen.svg` bg + `#play-bunny` button (StartButton.svg, viewBox crop).
- `#screen-map` — `MapBG.svg` bg + `#back-to-home` button (backButton.svg). Title removed per user request.

### Button pattern (reusable)
- Holder (`.bunny-holder` / `.back-button-holder`): `cursor:pointer`, no bg/border, `:active` scale.
- Icon (`.bunny-button` / `.back-button-icon`): sized via `clamp()`, `animation: breathe 3s ease-in-out infinite`, `:active` scale+rotate.
- Back button positioned `top:24px; left:24px` (RTL → visually right). Size `clamp(108px, 22vw, 180px)`.

### Assets already available
- Backgrounds: `MainScreen.svg`, `MapBG.svg`, `BG.svg`.
- Characters: baby-bunny/chick/lamb/duckling/calf/kitten/pony.
- UI: StartButton.svg, backButton.svg (empty file — needs content), soundButton.svg, rescue.svg, heart.svg, star.svg.
- Audio: click.mp3, soft-wrong.mp3, success.mp3.

### ⚠️ Known issues / TODO
- `assets/svg/ui/backButton.svg` is currently **empty** (0 bytes) — back button shows nothing until filled with an icon.
- Stage cards not yet rendered on map screen.
- `locales/ar.json` is not yet consumed by JS (strings hardcoded in HTML).

---

## 📝 Session Notes

- **2026-12-01:** Created `PLAN.md` and `progress.md`. Project requirements gathered from `agents.md`. No code started yet.
- **2026-12-01:** Built **Main Screen (HOME)** — `index.html`, `style.css`, `app.js`. Uses `MainScreen.svg` background + `StartButton.svg` (Bunny + Play button cropped via SVG viewBox so bunny fills frame, no empty landscape), Arabic title removed (bg has it), star counter removed (bg has it), RTL layout, pastel palette. Play button transitions to Stage Select (5 animal cards). `localStorage` state persistence wired. Local server on port 8080 for testing. Bunny sized bigger + lower on screen.
- **2026-12-02:** **File structure cleanup** — moved `style.css` → `css/style.css`, `app.js` → `js/app.js`; updated `index.html` links. **Page 2 (Game Map)** added — `#screen-map` with `MapBG.svg` background, SVG-only back button (RTL right, breathing animation, enlarged to `clamp(108px, 22vw, 180px)`). Title removed from map per user request. Navigation bunny → map, back → home, persisted in `localStorage`.