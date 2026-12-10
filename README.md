# ListingForge 0.3 — Orbital Studio

## Static deployment

The browser-based image toolkit lives in `public/index.html`. For a Git-connected Netlify deploy, use the repository root as the base and `public` as the publish directory, as set in `netlify.toml`. No framework, dependencies, or build command are required. For a manual static deploy, upload only the `public` directory.

The optional backend is archived in the repository ZIP and is not part of this deployment. Account sign-in, saved history, and AI chat require that backend and are unavailable in the static site. Image processing runs in the browser. Background removal remains unavailable.

The page embeds its CSS and JavaScript. If you edit the inline script, update its Content Security Policy hash in `netlify.toml`.
