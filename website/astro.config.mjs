// @ts-check
import { defineConfig } from 'astro/config';

// https://astro.build/config
export default defineConfig({
  // Set `site` to the deployed origin (for example https://roost.example.com)
  // to emit canonical and Open Graph URLs. It must not point at the GitHub
  // repository: canonical links would then resolve to github.com paths.
  compressHTML: true,
});
