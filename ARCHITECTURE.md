# Architecture

> The map of this repo for humans and AI agents. Read before changing code; update in the same PR when structure changes.

## What this is
WeatherXM Pro PWA: a single-page client app where a user enters their WeatherXM Pro API key (UUID) and then views current weather from WeatherXM stations near a searched/clicked location, a cell-based forecast, a Leaflet map of stations, and saved favorite locations. No backend; all calls go from the browser. Deployed to GitHub Pages at `/weatherxm-pro-pwa/`.

## Stack
- React 18 + TypeScript (`tsc -b`), Vite 7, Tailwind CSS 3 (PostCSS), zustand 4 (`persist` -> localStorage)
- Leaflet + react-leaflet 4 for the map; vite-plugin-pwa for manifest/service worker
- npm (`package-lock.json`); Node 20+ (CI uses 20)
- External APIs: `https://pro.weatherxm.com/api/...` (stations by bounds, station latest, cell forecast; needs the user's API key), Nominatim (reverse geocoding and location search), OSM tiles, unpkg (Leaflet marker icons), OpenWeatherMap condition icons (`https://openweathermap.org/img/wn/...`, used by `WeatherDisplay`)

## Layout
```
index.html            entry HTML (theme-color, manifest link, inline SW registration)
src/main.tsx          React root
src/App.tsx           the whole "router": API-key gate, tab state (weather | forecast), page layout
src/index.css         Tailwind directives only
src/components/       UI components (one file each) + Map.css (Leaflet container sizing, min-height 300px, and z-index fixes)
src/services/         weatherService.ts: WeatherXM fetches, Nominatim reverse geocoding, distance helper
src/store/            zustand stores: settingsStore (apiKey), weatherStore (selection, stations, favorites)
src/types/            weather.ts, global.d.ts (window.addDebugLog)
public/               manifest.json, sw.js (static, hand-written)
vite.config.ts        base path, VitePWA, dev port 5174
tailwind.config.cjs / tailwind.config.js   duplicate, identical, empty theme
.github/workflows/    deploy.yml: GitHub Pages deploy on push to main
.factory/             preview.sh + pages.txt for design review
design/               DESIGN.md + references/
```

## Where things go
| Kind of change | Put it in | Notes |
|---|---|---|
| New page/view | tab state in `src/App.tsx` + a new component | No router; views are tabs inside `App` |
| Reusable UI component | `src/components/<Name>.tsx` | Mostly named exports (`WeatherDisplay` is default) |
| Styles | Tailwind utility classes in the component | Tokens: design/DESIGN.md; Leaflet-only CSS in `src/components/Map.css` |
| Data access / API calls | `src/services/weatherService.ts` | WeatherXM calls and reverse geocoding; key from `useSettingsStore`; calls logged via `window.addDebugLog`. Exception: `LocationSearch.tsx` fetches Nominatim forward search directly (not logged) |
| Business logic / state | `src/store/*.ts` | Persisted stores use `persist` with a `name` key |
| Types | `src/types/` | |
| Tests | none exist yet | If added: Vitest, `src/**/*.test.ts(x)` |

## Conventions
- Components: PascalCase `.tsx`, one per file.
- File size: split a file above ~300 lines (components ~200). `WeatherDisplay.tsx` (~294) and `weatherService.ts` (~316) are at the limit.
- Styles: Tailwind utilities only; dark mode via `dark:` variants (default `media` strategy, follows OS). No new global CSS files.
- State: lives in zustand stores; services fetch and return data. `weatherStore` persists only favorites (`partialize`, key `weather-storage`); `settingsStore` persists the API key (`weatherxm-pro-settings`). Selection and station data are in-memory only.
- Errors/loading: stores expose `isLoading` / `error`; components render inline red alert boxes. `weatherService` calls are mirrored into the DebugLog component (the direct location-search fetch is not).
- i18n: none; English strings inline.

## Commands
| Task | Command |
|---|---|
| Install | `npm ci` |
| Dev server | `npm run dev` (port 5174) |
| Build | `npm run build` (`tsc -b && vite build`) |
| Test | none configured |
| Lint | `npm run lint` |
| Preview for design review | `PORT=4801 .factory/preview.sh` (serves `/weatherxm-pro-pwa/`) |

## Don't
- Don't commit or log API keys; the key lives only in the user's localStorage (`weatherxm-pro-settings`).
- Don't edit `dist/` (generated, gitignored) or `.worktrees/`.
- Don't change `base` in `vite.config.ts` without updating the Pages deploy; the app is served under `/weatherxm-pro-pwa/`.
- Stray duplicates exist: `*.tsx.new`, `MapFixed.tsx`, `LocationSearchFixed.tsx` (unused) and `tailwind.config.js`. Edit `Map.tsx` / `LocationSearch.tsx`, not the copies. Cleanup is a separate task.
- PWA config is fragile: `index.html` and `public/manifest.json` reference root paths (`/manifest.json`, `/sw.js`, `/icons/*`) that don't match the `/weatherxm-pro-pwa/` base, and VitePWA generates its own manifest.
