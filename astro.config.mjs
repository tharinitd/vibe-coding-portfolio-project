import { defineConfig } from "astro/config";
import tailwind from "@tailwindcss/vite";

export default defineConfig({
  site: "https://tharini-dasanayaka.pages.dev",
  integrations: [],
  vite: {
    plugins: [tailwind()],
  },
  output: "static",
});
