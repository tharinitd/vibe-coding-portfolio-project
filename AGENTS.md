# AGENTS.md — Portfolio project documentation

This file documents the portfolio site for **AI agents** and maintainers. Use it to understand purpose, structure, conventions, and how to make consistent changes.

---

## Purpose and goals

- **Educate visitors** about Tharini Dasanayaka: background, accomplishments, and current projects.
- **Primary CTA:** Encourage newsletter signup via a clear, bold email capture form on multiple pages.
- **Deliverables:** A fast, minimal, static site with no backend; content is placeholder until the owner replaces it.

---

## Tech stack

| Layer | Choice | Notes |
|-------|--------|--------|
| Framework | **Astro** | Static site generator; ships zero JS by default. |
| Styling | **Tailwind CSS** (v4 via `@tailwindcss/vite`) | Utility-first; theme in `src/styles/globals.css`. |
| Fonts | **Fontshare** (Khand + Switzer) | Loaded via link in `Layout.astro`. |
| SEO | **@astrojs/sitemap** | Sitemap generated at build. |
| Hosting target | **Cloudflare Pages** | Static build; output in `dist/`. |

- **Node:** 18.20+, 20.x, or 22.x.
- **Commands:** `npm install` → `npm run dev` (dev) or `npm run build` (production).

---

## Design system

- **Aesthetic:** Clean, minimal, bold, lots of white space. No clutter.
- **Colors:**
  - White `#ffffff` — background
  - Black `#000000` — text
  - Accent **`#E10600`** — CTAs, links, active nav, highlights (use sparingly)
- **Fonts:**
  - **Headings:** `Khand`, sans-serif — bold, uppercase, impactful.
  - **Body:** `Switzer`, sans-serif.
  - Fontshare link: `https://api.fontshare.com/v2/css?f[]=switzer@400&f[]=khand@700&display=swap`
- **Layout:**
  - Max content width: **800–960px** (project uses `max-w-[960px]`), centered.
  - Generous padding/margin; consistent `px-6` and vertical spacing.
- **Tailwind theme:** `src/styles/globals.css` defines `--color-accent: #e10600`, `--font-heading`, `--font-body`, and utility classes `.font-heading` / `.font-body`.

---

## Site structure

```
src/
  pages/
    index.astro        → Home (/)
    about.astro        → About (/about)
    projects.astro     → Projects (/projects)
  layouts/
    Layout.astro       → Shared layout: meta, fonts, Header, main slot, Footer
  components/
    Header.astro       → Site title + nav (Home, About, Projects); current page highlighted in red
    Footer.astro       → Centered “© {year} Tharini Dasanayaka”
    NewsletterForm.astro → Email input + Subscribe button; frontend only, no backend
    ProjectCard.astro  → Project preview: title, description, “View project →” link
  styles/
    globals.css        → Tailwind import, @theme (accent, fonts), heading/body styles
public/
  favicon.svg          → Placeholder favicon (black/red)
  robots.txt           → Allow all; Sitemap URL (update for production domain)
```

- **Layout.astro** imports `globals.css`, `Header`, and `Footer`; accepts `title` and `description` for SEO. All pages use this layout.
- **Sitemap** is generated at build (e.g. `sitemap-index.xml`) when `site` is set in `astro.config.mjs`.

---

## Pages and content

| Page | Route | Content summary |
|------|--------|------------------|
| **Home** | `/` | Hero (heading + tagline), newsletter form, short intro paragraph, “View Projects” button → `/projects`. |
| **About** | `/about` | Placeholder story/background blocks; newsletter signup section at bottom. |
| **Projects** | `/projects` | Grid of `ProjectCard` components (placeholder titles/descriptions); newsletter section at bottom. |

- **Placeholder content** is marked with `<!-- PLACEHOLDER: ... -->` or short comments. Replace with real copy before launch.
- **Project data** for `/projects` lives in the `projects` array in `src/pages/projects.astro`; add/edit items there (title, description, href).

---

## Components

- **Header.astro:** Props: `current` (pathname string). Compares `current` to nav `href` to show active state (red + underline).
- **Footer.astro:** Renders current year via `new Date().getFullYear()`.
- **NewsletterForm.astro:** `<form action="#">` with email input and submit button. No backend; integrate later with Mailchimp, ConvertKit, or a serverless endpoint.
- **ProjectCard.astro:** Props: `title`, `description`, `href` (default `"#"`). Used in a grid on the Projects page.

---

## SEO and meta

- Each page passes `title` and `description` into `Layout.astro`; these become `<title>` and `<meta name="description">`.
- **Sitemap:** Enabled via `@astrojs/sitemap`; `site` in `astro.config.mjs` must be set to production URL for correct URLs.
- **robots.txt:** In `public/robots.txt`; update the Sitemap URL to the real domain after deployment.

---

## Deployment (Cloudflare Pages)

- **Build command:** `npm run build`
- **Build output directory:** `dist`
- **Config:** Static output (`output: "static"` in `astro.config.mjs`). No server/SSR.
- **After deploy:** Set custom domain in Cloudflare; set `site` in `astro.config.mjs` to that URL; update `public/robots.txt` Sitemap line.
- Full steps: see **README.md**.

---

## Conventions for agents and editors

1. **Naming:** Site owner is **Tharini Dasanayaka**. Use this in header, footer, meta descriptions, and placeholder comments.
2. **Placeholders:** When adding or leaving placeholder content, use `<!-- PLACEHOLDER: description -->` so it’s easy to find and replace.
3. **Accent color:** Use `#E10600` (or Tailwind `text-[#e10600]` / `bg-[#e10600]`) only for CTAs, primary links, and active nav to keep the design minimal.
4. **No backend:** Newsletter form is structure only. Do not add backend logic unless the user requests it; document integration options (e.g. in README) instead.
5. **Accessibility:** Use semantic HTML, `aria-label` where helpful (e.g. nav, form), and keep contrast and focus states in line with the existing styles.
6. **Mobile:** Layout is responsive (e.g. flex/grid with breakpoints); avoid fixed widths that break on small screens.

---

## File reference

| File | Role |
|------|------|
| `astro.config.mjs` | Astro config; `site` URL, sitemap, Tailwind Vite plugin, static output. |
| `package.json` | Scripts: `dev`, `build`, `preview`; deps: astro, @astrojs/sitemap, tailwindcss, @tailwindcss/vite. |
| `tsconfig.json` | Extends Astro strict; path alias `@/*` → `src/*` (if used). |
| `README.md` | Human-facing setup, build, and Cloudflare deployment instructions. |
| `AGENTS.md` | This file; agent and maintainer documentation. |

---

## Quick command reference

```bash
npm install          # Install dependencies
npm run dev          # Dev server at http://localhost:4321
npm run build        # Production build → dist/
npm run preview      # Preview production build locally
```
