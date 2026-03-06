# Tharini Dasanayaka — Portfolio

A minimal, bold portfolio site built with [Astro](https://astro.build) and [Tailwind CSS](https://tailwindcss.com). The site is static, fast, and ready to deploy on [Cloudflare Pages](https://pages.cloudflare.com).

## Features

- **Pages:** Home (`/`), About (`/about`), Projects (`/projects`)
- **Newsletter signup:** Frontend-only form (no backend yet)—ready for Mailchimp, ConvertKit, or similar later
- **Design:** Clean layout, white/black/red (#E10600), [Fontshare](https://fontshare.com) fonts (Khand + Switzer)
- **SEO:** Per-page title/description, sitemap, `robots.txt`
- **Deployment:** Configured for Cloudflare Pages (static build)

---

## Setup

### Prerequisites

- **Node.js** 18.20+, 20.x, or 22.x (see [Astro requirements](https://docs.astro.build/en/install/auto/))
- **npm** (or yarn/pnpm)

### Install and run locally

```bash
# Install dependencies
npm install

# Start development server (with hot reload)
npm run dev
```

Open [http://localhost:4321](http://localhost:4321) in your browser.

### Build for production

```bash
npm run build
```

Output is written to the `dist/` directory. Preview the production build locally:

```bash
npm run preview
```

---

## Deployment — Cloudflare Pages

### Option A: Cloudflare Dashboard (Git-based)

1. Push this repo to GitHub (or GitLab).
2. Log in to [Cloudflare Dashboard](https://dash.cloudflare.com) → **Workers & Pages** → **Create** → **Pages** → **Connect to Git**.
3. Select the repo and configure:
   - **Build command:** `npm run build`
   - **Build output directory:** `dist`
   - **Root directory:** (leave blank if repo root)
   - **Environment variables:** (optional) None required for a static site.
4. Click **Save and Deploy**. Cloudflare will build and publish the site. Custom domain can be set in the Pages project settings.

### Option B: Wrangler CLI (direct upload)

1. Install Wrangler: `npm install -g wrangler`
2. Log in: `wrangler login`
3. From the project root, after building:
   ```bash
   npm run build
   npx wrangler pages deploy dist --project-name=tharini-dasanayaka-portfolio
   ```
4. Follow prompts to create the project if it doesn’t exist. Your site will be available at `https://<project-name>.pages.dev`.

### After deployment

- **Custom domain:** In the Cloudflare Pages project, go to **Custom domains** and add your domain (e.g. `tharinidasanayaka.com`).
- **Update `site` URL:** In `astro.config.mjs`, set `site` to your production URL (e.g. `https://tharinidasanayaka.com`) so the sitemap and canonical URLs are correct.
- **Update `robots.txt`:** In `public/robots.txt`, replace the Sitemap URL with your actual domain.

---

## Project structure

```
src/
  pages/
    index.astro      → Home
    about.astro      → About
    projects.astro   → Projects
  layouts/
    Layout.astro     → Shared layout (meta, header, footer)
  components/
    Header.astro     → Nav (Home, About, Projects)
    Footer.astro     → Copyright
    NewsletterForm.astro → Email signup (frontend only)
    ProjectCard.astro   → Project preview cards
  styles/
    globals.css      → Tailwind + theme (red accent, fonts)
public/
  favicon.svg        → Placeholder favicon (replace as needed)
  robots.txt         → SEO; update Sitemap URL for production
```

All copy and project data are **placeholders** (marked with `<!-- PLACEHOLDER -->` or comments). Replace with real content before launch.

---

## Newsletter form (no backend)

The newsletter form in `NewsletterForm.astro` is markup and styling only. To make it work:

1. Choose a provider (e.g. Mailchimp, ConvertKit, Buttondown).
2. Use their form action URL and any hidden fields (e.g. list ID) in the `<form>` in `NewsletterForm.astro`.
3. Or add a serverless function/edge handler (e.g. Cloudflare Worker) that forwards submissions to your provider.

---

## Favicon

`public/favicon.svg` is a simple placeholder (black square, red inner). Replace it with your own favicon and add `public/favicon.ico` if you need legacy browser support.

---

## License

Private/project use. Replace with your own license if needed.
