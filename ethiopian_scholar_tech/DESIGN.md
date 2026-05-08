---
name: Ethiopian Scholar Tech
colors:
  surface: '#f8f9ff'
  surface-dim: '#cbdbf5'
  surface-bright: '#f8f9ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff4ff'
  surface-container: '#e5eeff'
  surface-container-high: '#dce9ff'
  surface-container-highest: '#d3e4fe'
  on-surface: '#0b1c30'
  on-surface-variant: '#434655'
  inverse-surface: '#213145'
  inverse-on-surface: '#eaf1ff'
  outline: '#737686'
  outline-variant: '#c3c6d7'
  surface-tint: '#0053db'
  primary: '#004ac6'
  on-primary: '#ffffff'
  primary-container: '#2563eb'
  on-primary-container: '#eeefff'
  inverse-primary: '#b4c5ff'
  secondary: '#006c49'
  on-secondary: '#ffffff'
  secondary-container: '#6cf8bb'
  on-secondary-container: '#00714d'
  tertiary: '#784b00'
  on-tertiary: '#ffffff'
  tertiary-container: '#996100'
  on-tertiary-container: '#ffeedd'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dbe1ff'
  primary-fixed-dim: '#b4c5ff'
  on-primary-fixed: '#00174b'
  on-primary-fixed-variant: '#003ea8'
  secondary-fixed: '#6ffbbe'
  secondary-fixed-dim: '#4edea3'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#005236'
  tertiary-fixed: '#ffddb8'
  tertiary-fixed-dim: '#ffb95f'
  on-tertiary-fixed: '#2a1700'
  on-tertiary-fixed-variant: '#653e00'
  background: '#f8f9ff'
  on-background: '#0b1c30'
  surface-variant: '#d3e4fe'
typography:
  display-lg:
    fontFamily: Lexend
    fontSize: 48px
    fontWeight: '700'
    lineHeight: 56px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Lexend
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
  title-lg:
    fontFamily: Lexend
    fontSize: 20px
    fontWeight: '500'
    lineHeight: 28px
  body-base:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-caps:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 16px
    letterSpacing: 0.05em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  xs: 4px
  sm: 12px
  md: 24px
  lg: 48px
  xl: 80px
  container-max: 1280px
  gutter: 24px
---

## Brand & Style

This design system is engineered for the high aspirations of Ethiopian students in Grades 9-12. The brand personality is **Visionary, Motivating, and High-Velocity**. It bridges the gap between traditional educational values and a tech-forward future, evoking a sense of momentum and digital fluency.

The chosen aesthetic is **Modern Corporate with a Gamified Edge**. It utilizes clean, structural layouts inspired by modern productivity software but injects high-energy visual cues—such as vibrant gradients and micro-interactions—to keep students engaged. The interface feels like a professional tool that rewards curiosity, moving away from "childish" educational tropes toward a sophisticated "Pro-Learning" environment.

## Colors

The palette is anchored by "Education Blue," representing depth and institutional trust. It is contrasted by "Growth Green" for progression states and "Achievement Gold" for high-value gamification moments like streaks and badges.

- **Primary (Education Blue):** Used for main actions, navigation headers, and primary branding.
- **Secondary (Growth Green):** Dedicated to positive reinforcement, completed lessons, and upward trend lines.
- **Tertiary (Achievement Gold):** Reserved for rewards, leaderboards, and "Level Up" notifications.
- **Neutrals:** A range of cool grays (Slate) provides a clean canvas, ensuring the energetic accent colors pop without causing cognitive fatigue.

## Typography

This design system uses **Lexend** for headings to maximize readability and provide a modern, athletic character that encourages "reading speed." **Inter** is used for all functional UI and body text due to its exceptional clarity on various screen types.

- **Display & Headlines:** Use Lexend with tighter tracking for a bold, impactful look in course titles and achievement headers.
- **Body Text:** Use Inter with generous line heights to prevent eye strain during long reading sessions.
- **Labels:** Uppercase Inter with increased tracking is used for categories (e.g., "BIOLOGY", "GRADE 11") to create a clear information hierarchy.

## Layout & Spacing

The design system employs a **12-column fluid grid** for desktop and a **4-column grid** for mobile. The rhythmic baseline is an 8px grid, ensuring all components align predictably.

- **Content Density:** High-level dashboards use generous padding (32px+) to feel approachable. Interactive quiz screens use tighter spacing (16px-24px) to keep focus on the content.
- **Safe Areas:** Maintain a minimum 24px outer margin on mobile devices to prevent accidental touches and ensure "breathing room."

## Elevation & Depth

To achieve a "High-Tech" look, depth is communicated through **Tonal Layering** and **Soft Ambient Shadows**.

- **Surfaces:** Use a slight off-white (#FAFAFB) for the page background and pure white (#FFFFFF) for cards and containers.
- **Shadows:** Use large-radius, low-opacity shadows (e.g., `0px 10px 30px rgba(37, 99, 235, 0.08)`) that incorporate a hint of the primary blue to create a "floating" effect.
- **Interactive Depth:** When a student hovers over a lesson card, the shadow should deepen and the card should shift -4px on the Y-axis to provide tactile feedback.

## Shapes

The shape language is **Rounded**, striking a balance between the friendliness of education and the precision of technology.

- **Standard Radius:** 0.5rem (8px) for cards, input fields, and standard buttons.
- **Large Radius:** 1rem (16px) for feature containers and "Next Step" prompts.
- **Pill Shapes:** Used exclusively for status chips (e.g., "In Progress"), tags, and progress bar caps to create a distinct visual contrast from structural elements.

## Components

### Gamification Elements
- **Progress Bars:** Dual-layered. A subtle background track with a vibrant "Growth Green" fill. Include a "glow" effect on the leading edge of the progress line to symbolize active energy.
- **Achievement Badges:** Circular containers with a gold-to-orange gradient border. Use "Achievement Gold" for the central icon.
- **Streaks:** Represented by a flame icon in "Achievement Gold," paired with a bold display number. Use a subtle pulse animation for streaks over 5 days.
- **Leaderboards:** Use alternating tonal backgrounds for rows. The "Top 3" should have distinct metallic accents (Gold, Silver, Bronze) and a slight elevation boost.

### Core UI
- **Buttons:** Primary buttons use a solid blue fill with white text. Secondary buttons use a thick 2px border in blue. All buttons feature a subtle 2px roundedness increase on active states.
- **Cards:** White backgrounds with 1px light gray borders. Lesson cards should feature a top-aligned thumbnail with a 16:9 aspect ratio.
- **Input Fields:** Use "Soft" roundedness with a 1px border. On focus, the border color transitions to "Education Blue" with a soft 4px outer glow.
- **Lists:** Clean, borderless list items separated by 1px horizontal dividers. Use "Chevron-right" icons to indicate drill-down actions in lesson menus.