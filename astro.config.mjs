import { defineConfig } from "astro/config";
import tailwind from "@tailwindcss/vite";
// import sitemap from "@astrojs/sitemap"; // disabled temporarily - sitemap had build error

export default defineConfig({
  site: "https://tharini-dasanayaka.pages.dev",
  integrations: [/* sitemap() */],
  vite: {
    plugins: [tailwind()],
  },
  output: "static",
});
