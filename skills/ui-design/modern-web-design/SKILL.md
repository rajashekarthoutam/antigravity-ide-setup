---
name: modern-web-design
description: Build production-grade, high-craft websites using modern open-source stacks (Next.js App Router, Astro, Tailwind CSS v4, shadcn/ui, Motion, Magic UI, Aceternity UI, daisyUI). Use when designing or building landing pages, marketing sites, SaaS UIs, portfolios, or documentation sites.
metadata:
  origin: god-mode-research
---

# Modern Web Design & Open-Source Stack

Use this skill when building or upgrading professional websites, landing pages, portfolios, or SaaS frontends with industry-leading open-source tools.

## 1. Stack Selection Matrix

| Site Type | Framework | Styling & UI | Motion & Polish |
| :--- | :--- | :--- | :--- |
| **Marketing / Portfolio / Docs** | **Astro** (zero-JS default, Islands) | **Tailwind CSS v4** + **daisyUI** or **shadcn/ui** | CSS View Transitions + **Motion** islands |
| **SaaS App / Interactive Product** | **Next.js (App Router, RSC)** | **Tailwind CSS v4** + **shadcn/ui** (Radix/Base UI) | **Motion** + **Motion Primitives** / **Magic UI** |
| **Bold Developer / AI Landing** | **Next.js** or **Astro** | **Tailwind CSS v4** + **shadcn/ui** + **21st.dev** blocks | **Aceternity UI** (3D cards, spotlights) + **Magic UI** (bento, beams) |
| **3D / Interactive Showcase** | **Next.js** / **Vite + React** | **Tailwind CSS v4** + **shadcn/ui** | **Three.js / React Three Fiber** + **GSAP** |

## 2. Core Setup Patterns

### Tailwind CSS v4 (CSS-First Configuration)
Define design tokens directly in `globals.css` using `@theme` instead of legacy `tailwind.config.js`:

```css
@import "tailwindcss";

@theme {
  --font-sans: "Inter", ui-sans-serif, system-ui, sans-serif;
  --font-mono: "JetBrains Mono", ui-monospace, monospace;
  --color-brand: oklch(0.62 0.21 255);
  --color-surface: oklch(0.99 0 0);
  --radius-card: 0.75rem;
}
```

### shadcn/ui Copy-Paste Registry Workflow
Own your UI primitives instead of locking into opaque component packages:
1. Initialize: `npx shadcn@latest init`
2. Add core primitives: `npx shadcn@latest add button card dialog sheet navigation-menu`
3. Layer **Magic UI** / **Motion Primitives** / **21st.dev** blocks via `npx shadcn@latest add <registry-url>`
4. Icons: use **Lucide** (`lucide-react`) or **Phosphor** (`@phosphor-icons/react`) consistently.

## 3. Visual Hierarchy & Craft Rules

- **Above-the-Fold Clarity**: Headline (<= 10 words), 1-sentence value prop, primary CTA, and secondary/visual anchor visible at `1440x900` and `390x844` without horizontal scroll.
- **Typography Scale**: Limit to 2 font families max (display/sans + mono). Enforce `line-height: 1.5–1.6` for body copy and `max-w-[65ch]` for readable prose.
- **Color Discipline**: 1 primary brand accent, 1 semantic highlight, neutral surface ramp (`background`, `card`, `muted`, `border`). Verify >= `4.5:1` text contrast (WCAG 2.2 AA).
- **Motion Restraint**: Animate `transform` and `opacity` only (GPU-composited). Always honor `@media (prefers-reduced-motion: reduce)` and `useReducedMotion()`.

## 4. Production Quality Gates (Must Verify)

1. **Core Web Vitals**: Target `LCP <= 2.5s`, `INP <= 200ms`, `CLS <= 0.1`. Use AVIF/WebP images with explicit `width` and `height` attributes and `next/font` or `@fontsource`.
2. **Accessibility (WCAG 2.2 AA)**: Semantic landmarks (`<header>`, `<main>`, `<nav>`, `<footer>`), visible `:focus-visible` rings, >= `24x24px` (prefer `44x44px`) touch targets, `aria-label` on icon-only buttons.
3. **SEO & Metadata**: `<title>`, `<meta name="description">`, canonical URL, OpenGraph/Twitter cards, `robots.txt`, `sitemap.xml`, and JSON-LD structured data.
4. **Automated Verification**: Run deterministic build, accessibility, and performance checks before shipping:
   ```bash
   npm run build
   npx playwright test
   npx lhci autorun
   ```
