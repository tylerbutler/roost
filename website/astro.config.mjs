// @ts-check
import { defineConfig } from 'astro/config';

// https://astro.build/config
export default defineConfig({
  // Deployed origin; used for canonical and Open Graph URLs.
  site: 'https://roost.tylerbutler.com',
  compressHTML: true,
});
