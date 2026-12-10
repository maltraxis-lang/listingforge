# ListingForge 0.3 — Orbital Studio

## Preview / static deployment
The public directory contains a standalone browser-based image toolkit. Upload **public** to your existing Netlify project for the static preview. This does not deploy functions. To deploy the complete project, use a Git-connected Netlify build from the repository root (publish `public`, functions `netlify/functions`). No dependencies or build command required. Do not overwrite or commit credentials. The animated planet is CSS-based faux 3D, not a WebGL model. Background removal remains unavailable.

## Backend configuration (optional)
1. Create a Supabase project, run schema.sql once in its SQL editor. Configure email magic links and exact Site URL / allowed redirect URL to your Netlify origin. Configure email rate limits and production SMTP before public signups. Use the legacy anon JWT key for SUPABASE_ANON_KEY; never use the service role key.
2. In Netlify's environment variables set SUPABASE_URL, SUPABASE_ANON_KEY, SITE_URL (exact HTTPS origin, no trailing path). Redeploy. Test sign-in and history with two separate test accounts. Access token stays in memory until refresh; email link callback uses implicit-flow hash. No persistent token storage. Sign out clears local state but does not revoke the remote token.
3. AI is disabled by default. With appropriate account-owner approval and a configured billing limit, set OPENAI_API_KEY, OPENAI_MODEL (a model available to your API project), ENABLE_AI=true, redeploy. Chat sends text to OpenAI; no images. Each authenticated account gets 5 calls/day. This is NOT a global budget cap; add provider budget controls, signup abuse protection and global rate limits before public AI launch. Never expose API keys in frontend. No conversation history is stored; each chat request is standalone.

## Security limitations
RLS isolates job summaries by account, validated bearer tokens, input size/type checks, basic origin checking, restrictive browser headers, and atomic per-user AI quota included. No security audit, no live integration tests, no global rate limit or CAPTCHA; do not consider production-hardened. Add privacy notice, account deletion, retention controls and monitoring before public account launch. Images remain local to browser. Database saves tool/count/time only. Email login and AI depend on third-party services. Test with dummy images/accounts first.


Version 0.3.1 embeds the CSS and JavaScript in public/index.html to prevent missing asset paths. The Netlify CSP permits the exact inline script hash. If editing the script, update the hash. For static upload, use public only.
