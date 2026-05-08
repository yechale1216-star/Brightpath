---
name: Academic Precision
colors:
  surface: '#faf8ff'
  surface-dim: '#d9d9e5'
  surface-bright: '#faf8ff'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f3f3fe'
  surface-container: '#ededf9'
  surface-container-high: '#e7e7f3'
  surface-container-highest: '#e1e2ed'
  on-surface: '#191b23'
  on-surface-variant: '#434655'
  inverse-surface: '#2e3039'
  inverse-on-surface: '#f0f0fb'
  outline: '#737686'
  outline-variant: '#c3c6d7'
  surface-tint: '#0053db'
  primary: '#004ac6'
  on-primary: '#ffffff'
  primary-container: '#2563eb'
  on-primary-container: '#eeefff'
  inverse-primary: '#b4c5ff'
  secondary: '#565e74'
  on-secondary: '#ffffff'
  secondary-container: '#dae2fd'
  on-secondary-container: '#5c647a'
  tertiary: '#005c79'
  on-tertiary: '#ffffff'
  tertiary-container: '#00769a'
  on-tertiary-container: '#e0f3ff'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dbe1ff'
  primary-fixed-dim: '#b4c5ff'
  on-primary-fixed: '#00174b'
  on-primary-fixed-variant: '#003ea8'
  secondary-fixed: '#dae2fd'
  secondary-fixed-dim: '#bec6e0'
  on-secondary-fixed: '#131b2e'
  on-secondary-fixed-variant: '#3f465c'
  tertiary-fixed: '#c0e8ff'
  tertiary-fixed-dim: '#7bd1fa'
  on-tertiary-fixed: '#001e2b'
  on-tertiary-fixed-variant: '#004d66'
  background: '#faf8ff'
  on-background: '#191b23'
  surface-variant: '#e1e2ed'
typography:
  display-xl:
    fontFamily: Lexend
    fontSize: 48px
    fontWeight: '600'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Lexend
    fontSize: 32px
    fontWeight: '500'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Lexend
    fontSize: 24px
    fontWeight: '500'
    lineHeight: '1.3'
  body-lg:
    fontFamily: Lexend
    fontSize: 18px
    fontWeight: '300'
    lineHeight: '1.6'
  body-md:
    fontFamily: Lexend
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-caps:
    fontFamily: Lexend
    fontSize: 12px
    fontWeight: '600'
    lineHeight: '1'
    letterSpacing: 0.1em
  technical-mono:
    fontFamily: Space Grotesk
    fontSize: 14px
    fontWeight: '400'
    lineHeight: '1.4'
rounded:
  sm: 0.125rem
  DEFAULT: 0.25rem
  md: 0.375rem
  lg: 0.5rem
  xl: 0.75rem
  full: 9999px
spacing:
  unit: 8px
  container-max: 1280px
  gutter: 24px
  margin-page: 40px
  section-gap: 80px
  stack-compact: 12px
  stack-relaxed: 32px
---

## Brand & Style
The design system is anchored in the concept of "Intellectual Clarity." It targets high-achieving students and professionals who require a focused, distraction-free environment for deep learning. The aesthetic is a fusion of **Modern Minimalism** and **Technical Editorial** styles, prioritizing legibility and structural integrity. 

The emotional goal is to evoke a sense of calm authority and progress. By utilizing a "White-on-White" layering technique with very subtle tonal shifts, the system creates an expansive sense of space. Technical graphics and blueprint-inspired motifs are used to signify rigor and precision, transforming abstract educational concepts into tangible, structured visual data.

## Colors
This design system utilizes a restricted palette to maintain a premium academic feel. The foundation is pure white (#FFFFFF), used for the primary canvas to maximize perceived "air." A scale of cool, very light grays provides subtle differentiation for containers and backgrounds.

The primary blue (#2563EB) is used sparingly as a "signal" color—denoting interactive elements, progress, or key architectural lines in illustrations. Secondary deep slate is reserved for high-contrast typography to ensure WCAG AAA readability. A specific "Blueprint Blue" is defined for technical illustrations, mimicking the look of traditional engineering drafts.

## Typography
Lexend is the core of this design system, chosen for its research-backed legibility and clean, geometric construction. Headings use a medium weight with tighter tracking to feel like a modern textbook. Body copy utilizes a lighter weight (300-400) with generous line heights to prevent visual fatigue during long reading sessions.

For technical graphics, annotations, and blueprint labels, "Space Grotesk" may be used as a secondary support font to provide a distinct "data-driven" aesthetic that contrasts with the main prose.

## Layout & Spacing
The layout follows a strict 8px soft-grid system. It employs a **Fixed Grid** for desktop (12 columns) and a **Fluid Grid** for mobile devices. The philosophy is "Generous Breathing Room"—margins and paddings are intentionally larger than standard applications to signal high-end positioning.

Content blocks should be separated by significant vertical rhythm (80px+) to allow the user to mentally "reset" between subjects. Technical graphics should always be centered within a clear 1:1 or 16:9 aspect ratio container to maintain structural consistency.

## Elevation & Depth
Depth is achieved through **Ambient Shadows** and **Tonal Layering** rather than heavy borders.
- **Level 0 (Floor):** Pure White or Surface-Low (#F8FAFC).
- **Level 1 (Cards/Modules):** Pure White with a very soft, large-radius shadow (Blur: 20px, Y: 4px, Color: #0F172A at 4% opacity).
- **Level 2 (Active/Floating):** Higher elevation shadow (Blur: 40px, Y: 12px, Color: #2563EB at 6% opacity) to give the blue accent a subtle glow.
- **Blueprint Layer:** Technical illustrations use a 1px dashed stroke in `stroke-technical` without shadows to feel like flat "schematics" etched onto the surface.

## Shapes
The shape language is "Soft-Precision." Primary UI components like cards and main buttons use a **Soft (0.25rem)** radius. This provides a approachable feel while maintaining a sense of architectural structure. 

Technical elements—such as graph bars, diagram nodes, and blueprint frames—use an even sharper **2px radius** to differentiate "content" from "infrastructure." This subtle contrast reinforces the educational and analytical nature of the app.

## Components
- **Primary Buttons:** Solid Blue (#2563EB) with white Lexend Medium text. No gradients. Subtle elevation on hover.
- **Ghost Buttons:** Transparent background with 1px `stroke-technical` and blue text. Used for secondary actions to keep the UI light.
- **Blueprint Cards:** Light gray background (#F8FAFC) with a subtle 1px dashed border. These are used specifically for interactive diagrams and technical simulations.
- **Progress Indicators:** Thin 4px strokes. Use a combination of the light blue tertiary and the primary blue to show "Current" vs "Projected" learning paths.
- **Input Fields:** Minimalist design with only a bottom border that transforms into a full blue stroke on focus.
- **Annotation Chips:** Small, pill-shaped markers used within diagrams. Use a semi-transparent `accent-blueprint` background with 12px technical-mono type.
- **Lesson Lists:** Large vertical spacing between items, using subtle horizontal dividers in #F1F5F9. Active lessons are highlighted by a vertical blue accent bar on the left edge.