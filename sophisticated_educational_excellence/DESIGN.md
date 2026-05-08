---
name: Sophisticated Educational Excellence
colors:
  surface: '#f7f9fb'
  surface-dim: '#d8dadc'
  surface-bright: '#f7f9fb'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f2f4f6'
  surface-container: '#eceef0'
  surface-container-high: '#e6e8ea'
  surface-container-highest: '#e0e3e5'
  on-surface: '#191c1e'
  on-surface-variant: '#45464d'
  inverse-surface: '#2d3133'
  inverse-on-surface: '#eff1f3'
  outline: '#76777d'
  outline-variant: '#c6c6cd'
  surface-tint: '#565e74'
  primary: '#000000'
  on-primary: '#ffffff'
  primary-container: '#131b2e'
  on-primary-container: '#7c839b'
  inverse-primary: '#bec6e0'
  secondary: '#515f74'
  on-secondary: '#ffffff'
  secondary-container: '#d5e3fd'
  on-secondary-container: '#57657b'
  tertiary: '#000000'
  on-tertiary: '#ffffff'
  tertiary-container: '#0b1c30'
  on-tertiary-container: '#75859d'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dae2fd'
  primary-fixed-dim: '#bec6e0'
  on-primary-fixed: '#131b2e'
  on-primary-fixed-variant: '#3f465c'
  secondary-fixed: '#d5e3fd'
  secondary-fixed-dim: '#b9c7e0'
  on-secondary-fixed: '#0d1c2f'
  on-secondary-fixed-variant: '#3a485c'
  tertiary-fixed: '#d3e4fe'
  tertiary-fixed-dim: '#b7c8e1'
  on-tertiary-fixed: '#0b1c30'
  on-tertiary-fixed-variant: '#38485d'
  background: '#f7f9fb'
  on-background: '#191c1e'
  surface-variant: '#e0e3e5'
typography:
  display-xl:
    fontFamily: Lexend
    fontSize: 48px
    fontWeight: '600'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  display-lg:
    fontFamily: Lexend
    fontSize: 36px
    fontWeight: '600'
    lineHeight: '1.2'
    letterSpacing: -0.01em
  headline-md:
    fontFamily: Lexend
    fontSize: 24px
    fontWeight: '500'
    lineHeight: '1.3'
  headline-sm:
    fontFamily: Lexend
    fontSize: 20px
    fontWeight: '500'
    lineHeight: '1.4'
  body-lg:
    fontFamily: Lexend
    fontSize: 18px
    fontWeight: '300'
    lineHeight: '1.6'
  body-md:
    fontFamily: Lexend
    fontSize: 16px
    fontWeight: '300'
    lineHeight: '1.6'
  body-sm:
    fontFamily: Lexend
    fontSize: 14px
    fontWeight: '400'
    lineHeight: '1.5'
  label-md:
    fontFamily: Lexend
    fontSize: 12px
    fontWeight: '500'
    lineHeight: '1'
    letterSpacing: 0.05em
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
  margin-page: 48px
  section-gap: 80px
  stack-sm: 12px
  stack-md: 24px
  stack-lg: 40px
---

## Brand & Style

The design system is anchored in the concept of "Academic Clarity." It prioritizes the student's cognitive load by removing visual noise and focusing on the prestige of knowledge. The brand personality is intellectual, authoritative yet accessible, and unmistakably premium. It avoids the playful, "gamified" tropes of standard ed-tech in favor of a refined, institutional aesthetic that feels like a modern digital library or a high-end university portal.

The chosen style is **Minimalism** with a heavy emphasis on structural integrity. By utilizing a restrained color palette and generous whitespace, the interface recedes into the background, allowing educational content and high-quality photography to take center stage. The result is an airy, professional atmosphere that evokes a sense of calm focus and scholarly achievement.

## Colors

The palette is built on a foundation of "Crisp Whites" and "Deep Ink Blues." The primary color is a deep, sophisticated navy that provides an immediate sense of trust and authority. Secondary and tertiary colors are derived from a cool slate scale, used primarily for supporting text and non-essential UI elements to maintain a monochrome hierarchy.

Color-coding is avoided for categorization. Instead, the design system uses varying weights of these deep blues and grays to indicate importance. Subtle accents are reserved strictly for critical actions or progress indicators, ensuring the interface remains "quiet" and premium. Backgrounds should remain almost exclusively white or the lightest possible gray to maximize legibility and the "airy" feel.

## Typography

This design system exclusively utilizes **Lexend**, a typeface specifically engineered to improve reading proficiency. Its hyper-legible, geometric structure aligns perfectly with the high-end educational mission. 

Headlines use semi-bold weights with tighter tracking to create a strong, authoritative "news-journal" presence. Body text utilizes the lighter weights (300) to maintain an airy, sophisticated feel, ensuring that long-form educational content does not feel dense or overwhelming. Labels and small metadata are set in medium weights with expanded tracking and uppercase styling to provide a clear secondary hierarchy without introducing new fonts.

## Layout & Spacing

The layout philosophy follows a **Fixed Grid** model for desktop viewports to ensure a curated, editorial experience. A 12-column grid with a 1280px maximum width creates a centered, focused content area. 

Generous whitespace is the primary tool for grouping content. Rather than using dividers or boxes, this design system uses large vertical gaps (`section-gap`) to separate major learning modules. A strict 8px rhythmic unit governs all micro-spacing, ensuring that even within a "clean" design, there is an underlying mathematical rigor that feels professional and intentional.

## Elevation & Depth

To maintain a "high-end" and "modern" feel, this design system avoids traditional heavy shadows. Instead, it utilizes **Low-Contrast Outlines** and **Tonal Layers**. 

Depth is communicated through:
1.  **Subtle Borders:** 1px solid lines using a very light gray (#E2E8F0) to define cards and containers.
2.  **Surface Tiers:** Content is placed on white (#FFFFFF) surfaces, which sit atop a light neutral (#F8FAFC) page background.
3.  **Soft Ambient Occlusion:** If a shadow is necessary for a floating element (like a modal), it must be an ultra-diffused, low-opacity (5-10%) shadow with a slight blue tint to match the primary palette.

The goal is a "flat plus" look where elements feel like high-quality paper layered on a desk, rather than digital objects floating in 3D space.

## Shapes

The design system adopts a **Soft (Level 1)** roundedness profile. A base radius of `0.25rem` (4px) is applied to most UI components, such as buttons and input fields. This slight rounding takes the "edge" off the minimalism, making the platform feel approachable and modern without losing the professional, architectural crispness of sharp corners. Larger containers, like course cards or content modules, may use a `rounded-lg` (8px) radius to feel slightly more prominent and defined.

## Components

### Buttons
Primary buttons are solid Deep Blue (#0F172A) with white Lexend text. Secondary buttons are "Ghost" style—1px Slate borders with no fill. All buttons use medium weight text and generous horizontal padding to maintain a premium, spacious feel.

### Input Fields
Inputs are minimalist: a simple bottom border or a very light 4-sided border (#E2E8F0) that thickens slightly on focus. Labels sit clearly above the field in the `label-md` uppercase style. 

### Cards
Cards are the primary container for course content. They should feature no shadows, utilizing a 1px light gray border and significant internal padding (32px+). Images within cards should have a subtle 0.05 opacity dark blue overlay to ensure text legibility if headlines are placed over them.

### Progress Indicators
Avoid bright greens or reds. Use a "Tone-on-Tone" approach: a Slate track with a Deep Blue progress bar. This keeps the focus on the accomplishment rather than a jarring color change.

### Navigation
The top navigation bar is crisp white with a very subtle bottom border. Links are set in `body-sm` with a medium weight. Hover states are indicated by a simple weight change or a subtle 2px underline in the primary blue.