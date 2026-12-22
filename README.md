# SOBHEN.DEV: deploy and SEO guide

## Files
- `index.html`: the portfolio, with pre-rendered content for search engines
- `404.html`, `robots.txt`, `sitemap.xml`, `site.webmanifest`, `favicon.ico`, `.nojekyll`
- `assets/`: `sobhen.jpg`, `og-image.jpg` (1200x630 share image), app icons

## 1. Set your site URL (required)
Every SEO tag needs the real address. Run once:

    ./set-url.sh https://YOUR-USERNAME.github.io/YOUR-REPO/

(or find and replace `https://YOUR-USERNAME.github.io/YOUR-REPO/` in all files).
User site (`username.github.io` repo) → `https://username.github.io/`
Custom domain → `https://yourdomain.com/` and add a `CNAME` file containing just the domain.

## 2. Add your links
In `index.html`, find `const CONFIG={...}` and fill `email`, `linkedin`, `github`, `fiverr`.
Then add them to the `<script type="application/ld+json">` Person block as
`"sameAs": ["https://github.com/...", "https://www.linkedin.com/in/..."]`.

## 3. Deploy on GitHub Pages
1. Put all files in the repo root and push to `main`.
2. Repo → Settings → Pages → Source: Deploy from a branch → `main` / `(root)`.
3. Wait a minute, then open your URL.

## 4. After going live
- Google Search Console → add the property → Sitemaps → submit `sitemap.xml`.
- Bing Webmaster Tools → import from Search Console.
- Test the share card at https://www.opengraph.xyz and the structured data at https://search.google.com/test/rich-results
- Run Lighthouse (Chrome DevTools) for performance and accessibility.

## Notes
- `index.html` includes pre-rendered sections. If you edit the data arrays in the script, the page updates at runtime; to refresh the static copy, edit the matching HTML too.
- Replace the project preview placeholders with real screenshots in `assets/` (use `loading="lazy"` and descriptive `alt` text).
