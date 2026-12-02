# AGENTS.md — «صغار الحيوانات» (Animal Friends Rescue)

## PRIMARY USER — ALWAYS REMEMBER: This game is built for a 6-YEAR-OLD CHILD.

**Target Age:** ~6 years old
**Design Implications (must apply on every change):**
- Large touch targets (minimum 80px × 80px) — small hands need big hit boxes
- No text labels on buttons — icons only (children at this age may not read fluently)
- No timers, no fail states, no harsh buzzers — stress-free experience only
- Gentle wrong-click feedback (wiggle + soft sound); joyful right-click feedback (sparkles, stars, celebration)
- Soft rounded edges, pastel colors, no harsh black outlines
- Keep screens spacious and uncluttered — generous whitespace
- Character-held UI: every button held by a cute baby animal character
- Simple, friendly Arabic rounded font; RTL layout throughout

---

## 1. Project Overview
- **Title:** صغار الحيوانات (Animal Friends Rescue)
- **Genre:** 2D Educational / Interactive Point-and-Click Rescue Game
- **Target Audience:** Young children (Age ~6)
- **Primary Language & Direction:** Arabic (`dir="rtl"`, `lang="ar"`)
- **Core Gameplay Loop:** Children explore a peaceful farm, listen to animal calls/clues, and interact with friendly animal-held buttons to find and rescue 5 lost baby farm animals across 5 progressive stages.

---

## 2. Core Design & UX Principles (STRICT RULES)
AI agents working on this codebase **MUST** adhere to these child-friendly design rules:
1. **Zero Clutter & Generous Whitespace:** Keep screens spacious. Only display the essential title, active stage characters, and primary action buttons.
2. **Icon-First Buttons (No Button Text):** Action buttons must **never** contain text labels. Rely purely on large, high-contrast, intuitive icons (e.g., Play triangle, Speaker/Sound waves, Heart/Net/Checkmark for Rescue, Back arrow).
3. **Character-Held UI:** Buttons do not float arbitrarily. Every interactive button is visually "held" or presented by a cute baby animal character (e.g., Bunny holds the Play button; Chick holds the Sound and Back buttons; the stage's target animal holds the Rescue button).
4. **Consistent Persistent Background:** All screens share the exact same minimalist, calming 2D farm landscape background to maintain visual comfort and spatial continuity.
5. **Stress-Free Feedback:** No timers, no fail states, no harsh buzzers. Wrong clicks gently wiggle or play a soft encouraging sound; right clicks trigger joyful animations, sparkles, and star rewards.
6. **Touch & Click Friendly:** Minimum hit-box size of `80px x 80px` for all interactive elements, with bouncy spring animations on hover/tap.

---

## 3. Visual Style & Color Palette
- **Art Style:** Flat vector 2D cartoon illustration, soft rounded edges (`border-radius: 24px` to `9999px`), subtle soft shadows (no harsh black outlines).
- **Typography:** Friendly, rounded Arabic web font (e.g., *Cairo*, *Tajawal*, or *Baloo Bhaijaan 2* via Google Fonts).
- **Color Tokens:**
  - **Warm Cream (Background Base):** `#FDF8EE`
  - **Soft Sage Green (Hills / Ground):** `#C8E6C9` / `#A5D6A7`
  - **Gentle Mint (Primary Action / Rescue):** `#80CBC4` / `#98E2C6`
  - **Warm Apricot / Soft Yellow (Sound / Highlight):** `#FFD59E` / `#FFE082`
  - **Soft Peach (Cards / Accents):** `#FFCCBC`
  - **Barn Red (Distant Accent):** `#E57373`
  - **Soft Charcoal (Arabic Titles - gentler than pure black):** `#4A4A4A`

---

## 4. Screen Architecture & Storyboard Specs

### Shared Environment Layer (Always Present)
- Minimalist sky in warm cream/soft blue gradient with fluffy white clouds.
- Gentle rolling hills in soft sage green.
- A tiny distant red-roofed barn and a simple wooden fence on the horizon.
- Top corner persistent **Star Counter** (compact pill showing earned stars `0/5`).
- Top corner **Back Button** (small rounded button held by a cute baby chick) on all screens except the Main Screen.

### Screen 1: Main Screen (`HOME`)
- **Top Header:** Large, friendly title `"صغار الحيوانات"`.
- **Centerpiece:** Large cheerful **Baby Bunny** character standing in the center, happily holding a large round **Mint-Green Play Button** with a white play triangle icon.
- **Navigation:** Clicking Play transitions smoothly to `STAGE_SELECT`.

### Screen 2: Stage Selection (`STAGE_SELECT`)
- **Top Header:** Title `"اختر مرحلة"`.
- **Centerpiece:** 5 large, soft-edged pastel square/rounded cards arranged neatly in a single horizontal row (`1` to `5`) with wide spacing (`gap`).
  - **Stage 1:** Baby Lamb (الخروف الصغير)
  - **Stage 2:** Baby Chick (الكتكوت الصغير)
  - **Stage 3:** Baby Duckling (البطة الصغيرة)
  - **Stage 4:** Baby Calf / Kitten (العجل / القط الصغير)
  - **Stage 5:** Baby Pony / Bunny (المهر / الأرنب الصغير)
- **Card State:** Shows stage number (`١` - `٥`), cute animal face illustration, and a star badge if completed.
- **Navigation:** Clicking a card loads `GAMEPLAY` for that stage. Chick Back button returns to `HOME`.

### Screen 3: Gameplay Screen (`GAMEPLAY`)
- **Top Header:** Stage instruction title (e.g., `"اسمع النداء"` for auditory stages).
- **Scene Elements:**
  - **Hiding Spot:** A large leafy bush (or barn door/haystack depending on stage) where the baby animal is partially visible or rustling.
  - **Visual Sound Cue:** Animated concentric sound waves/ripples emanating from the hiding spot when the sound plays.
  - **Guide Character:** The Baby Bunny peeks from the bottom corner as a cheerful guide.
- **Interactive Controls (Bottom / Lower-Mid Area):**
  1. **Sound Button (Apricot Yellow):** Held by a cute **Baby Chick**. Plays the target baby animal's sound (e.g., "baa", "cheep", "quack") and triggers ripple animations on the bush.
  2. **Rescue Button (Mint Green):** Held by the **Target Baby Animal** (e.g., Baby Lamb in Stage 1). Clicking it rescues the animal, triggers a celebration animation (hearts, confetti, happy jump), awards a star, and unlocks/advances to the next stage.

---

## 5. Recommended Tech Stack & Architecture
- **Frontend:** Vanilla HTML5/CSS3/JS or React + Tailwind CSS (keep dependencies minimal for fast loading and offline reliability).
- **Graphics:** Inline custom SVG illustrations for the farm background, bushes, and baby animal characters so they scale crisply at any resolution without external asset loading delays.
- **Audio:** Web Audio API synthesizer + lightweight `.mp3`/`.ogg` animal sound effects with a visual fallback (ripples/musical notes) in case device audio is muted.
- **State Management:** Simple centralized state object persisted in `localStorage`:
  ```json
  {
    "currentScreen": "HOME",
    "selectedStage": 1,
    "completedStages": [],
    "stars": 0
  }
  ```

---

## 6. Step-by-Step Implementation Plan for AI Agents
Execute these steps sequentially. Verify each step before moving to the next:

- **Step 1: Project Setup & Theme Foundation**
  - Set up the RTL Arabic layout (`dir="rtl"`), load the rounded Arabic font (*Baloo Bhaijaan 2* or *Cairo*), and define CSS custom properties for the pastel color palette.
  - Build the reusable **Farm Background Component** (sky, clouds, rolling hills, distant barn, wooden fence).
- **Step 2: Custom SVG Characters & Reusable UI Components**
  - Create clean, flat-vector SVG components for the characters: **Baby Bunny**, **Baby Chick**, **Baby Lamb**, **Baby Duckling**, plus the remaining stage animals.
  - Build the **Character-Held Button** wrapper component (supports icon-only display, spring click physics, and character overlay).
  - Build the top **HUD** (Star Counter + Chick-held Back Button).
- **Step 3: Screen 1 (Main Screen) & Screen 2 (Stage Select)**
  - Implement `HOME` screen with title `"صغار الحيوانات"` and Bunny-held Play button.
  - Implement `STAGE_SELECT` screen with title `"اختر مرحلة"` and the 5 horizontal pastel stage cards.
  - Wire up screen transitions and `localStorage` star progress.
- **Step 4: Screen 3 (Gameplay Mechanics & Audio/Visual Cues)**
  - Implement `GAMEPLAY` screen with `"اسمع النداء"`, the hiding bush with animated sound ripples, Bunny guide, Chick-held Sound button, and Animal-held Rescue button.
  - Add Web Audio / sound playback when tapping the Sound button or the bush.
- **Step 5: Stage Variety & Celebration Flow**
  - Configure all 5 stages with unique baby animals, distinct sounds, and gentle hiding spots.
  - Build the **Rescue Celebration Overlay** (happy animal jump, pastel confetti, star earned chime, and smooth transition back to Stage Select or Next Stage).
- **Step 6: Polish & Child-Safety QA**
  - Ensure all buttons have large touch targets, prevent accidental double-clicks/text selection (`user-select: none`), and verify responsive scaling on both tablets (iPad landscape) and desktop screens.