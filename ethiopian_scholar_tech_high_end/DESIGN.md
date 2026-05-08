---
name: Ethiopian Scholar Tech High-End
colors:
  surface: '#11131b'
  surface-dim: '#11131b'
  surface-bright: '#373942'
  surface-container-lowest: '#0c0e16'
  surface-container-low: '#191b23'
  surface-container: '#1d1f27'
  surface-container-high: '#282a32'
  surface-container-highest: '#32343d'
  on-surface: '#e1e2ed'
  on-surface-variant: '#c3c6d7'
  inverse-surface: '#e1e2ed'
  inverse-on-surface: '#2e3039'
  outline: '#8d90a0'
  outline-variant: '#434655'
  surface-tint: '#b4c5ff'
  primary: '#b4c5ff'
  on-primary: '#002a78'
  primary-container: '#2563eb'
  on-primary-container: '#eeefff'
  inverse-primary: '#0053db'
  secondary: '#a4c9ff'
  on-secondary: '#00315d'
  secondary-container: '#0267b8'
  on-secondary-container: '#d6e5ff'
  tertiary: '#ffb596'
  on-tertiary: '#581e00'
  tertiary-container: '#bc4800'
  on-tertiary-container: '#ffede6'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#dbe1ff'
  primary-fixed-dim: '#b4c5ff'
  on-primary-fixed: '#00174b'
  on-primary-fixed-variant: '#003ea8'
  secondary-fixed: '#d4e3ff'
  secondary-fixed-dim: '#a4c9ff'
  on-secondary-fixed: '#001c39'
  on-secondary-fixed-variant: '#004883'
  tertiary-fixed: '#ffdbcd'
  tertiary-fixed-dim: '#ffb596'
  on-tertiary-fixed: '#360f00'
  on-tertiary-fixed-variant: '#7d2d00'
  background: '#11131b'
  on-background: '#e1e2ed'
  surface-variant: '#32343d'
typography:
  headline-xl:
    fontFamily: Lexend
    fontSize: 48px
    fontWeight: '700'
    lineHeight: '1.2'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Lexend
    fontSize: 32px
    fontWeight: '600'
    lineHeight: '1.3'
  headline-md:
    fontFamily: Lexend
    fontSize: 24px
    fontWeight: '600'
    lineHeight: '1.4'
  body-lg:
    fontFamily: Lexend
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Lexend
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-md:
    fontFamily: Lexend
    fontSize: 14px
    fontWeight: '500'
    lineHeight: '1.4'
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Lexend
    fontSize: 12px
    fontWeight: '600'
    lineHeight: '1.2'
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 0.5rem
  sm: 1rem
  md: 1.5rem
  lg: 2.5rem
  xl: 4rem
  gutter: 24px
  margin: 32px
---

## Brand & Style

This design system is built upon a foundation of academic excellence and modern technological innovation. The personality is intellectual yet energetic, blending the heritage of scholarship with a future-forward digital execution. 

The visual style utilizes **Glassmorphism** and **Minimalism** to create a high-end, multi-layered experience. By using deep navy backgrounds as a canvas, the vibrant primary blue pops with energy, while translucent glass layers provide the necessary sophistication for a premium educational platform. The emotional response is one of trust, focus, and prestige.

## Colors

The palette is anchored by a **Deep Navy (#0F172A)** base, providing a rigorous and scholarly atmosphere. The **Vibrant Blue (#2563EB)** serves as the primary driver for action and energy, representing the spark of innovation.

- **Primary Blue:** Used for key actions, progress indicators, and primary branding.
- **Surface Navy:** A slightly lighter navy (#1E293B) used for card backgrounds and navigation rails to create subtle hierarchy.
- **Accent Cyan:** Used sparingly for highlights and data visualization to maintain an energetic feel.
- **Glass Overlays:** Semi-transparent variations of the surface color (alpha 60-80%) are used for floating panels to create depth.

## Typography

**Lexend** is the exclusive typeface for this design system. Chosen for its specific design to reduce visual stress and improve reading proficiency, it aligns perfectly with an academic mission.

Headlines should utilize tighter letter-spacing and heavier weights to feel authoritative. Body text maintains a generous line-height to ensure readability during long study sessions. For "High-End" accents, use the ExtraLight weight for large, decorative background numerals or section headers.

## Layout & Spacing

The design system employs a **Fixed Grid** model for desktop (12 columns) and a **Fluid Grid** for mobile devices. The layout philosophy emphasizes generous whitespace to prevent cognitive overload.

Elements are grouped using a logical hierarchy: 24px gutters separate main content blocks, while 8px or 16px increments handle internal component spacing. High-priority scholarly content should be centered with wide margins to create a "focus mode" aesthetic.

## Elevation & Depth

Depth is achieved through a combination of **Glassmorphism** and **Ambient Shadows**. 

1.  **The Base Layer:** The deep navy background.
2.  **The Glass Layer:** Panels use a background blur (12px to 20px) with a semi-transparent fill and a 1px white border at 10% opacity to define the edge.
3.  **The Light Source:** A subtle, radial gradient (Primary Blue to Transparent) should originate from the top-left of the screen to simulate a soft light hitting the glass surfaces.
4.  **Shadows:** Use extra-diffused shadows with a blue-tinted hex (e.g., `rgba(0, 0, 0, 0.4)`) to make elements feel like they are floating above the navy void without looking "muddy."

## Shapes

The shape language is **Rounded (Level 2)**. This balance avoids the childishness of pill shapes while remaining more approachable and modern than sharp corners. 

- **Standard Components:** 0.5rem (8px) radius.
- **Large Cards/Containers:** 1rem (16px) radius.
- **Feature Modals:** 1.5rem (24px) radius.

Icons should follow this logic, utilizing a 1.5pt or 2pt stroke width with slightly rounded terminals to match the typography.

## Components

- **Buttons:** Primary buttons use a subtle linear gradient (from #2563EB to #1D4ED8). They feature a soft blue outer glow on hover. Secondary buttons are "ghost" style with the glass border effect.
- **Cards:** Incorporate a "Glass-Skeuomorphism" approach—frosted backgrounds, subtle inner glows, and clear typographic hierarchy. Cards should have a hover state that increases the background blur intensity.
- **Input Fields:** Dark navy fills with 1px borders. Upon focus, the border transitions to Primary Blue with a soft 4px outer glow.
- **Progress Indicators:** Use the Vibrant Blue against the Navy background for high contrast. Incorporate a "pulse" animation for active states to inject energy.
- **High-Quality Iconography:** Use duo-tone icons where the secondary color is a lower-opacity version of the primary blue. This adds a "premium" layered look to even the smallest interface elements.
- **Academic Badges:** Use the Pill-shape (Level 3) for status tags and badges to differentiate them from functional UI buttons.