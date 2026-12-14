# Design brief

> Describes the design system the app uses TODAY (extracted from code). Not a redesign.

## Personality
Utilitarian, clean, data-first, neutral. Feels like: a default Tailwind dashboard. Must not feel like: decorative or ad-heavy weather sites. No custom brand identity exists yet.

## References
Screenshots in `design/references/` (see its README).

## Tokens
There is no token file: `tailwind.config.*` has an empty `theme.extend` and `src/index.css` only has `@tailwind` directives. Tokens are Tailwind v3 defaults used directly in classes.
- **Color (light / dark via `dark:`, OS preference)**
  - Page background `gray-100` / `gray-900`; text `gray-900` / `gray-100`
  - Surface (cards) `white` / `gray-800`; subtle fill `gray-50` / `gray-700`
  - Muted text `gray-500`, `gray-600` / `gray-400`; borders `gray-200`, `gray-300` / `gray-700`
  - Brand/action: `blue-600` (title, primary buttons, active tab), `blue-500` (focus ring, secondary buttons), `blue-400` in dark; hover `blue-700` / `blue-800`
  - Danger: `red-100` bg + `red-400` border + `red-700` text (alerts), `red-500/600` (destructive buttons). Success: `green-500/600`
  - `theme-color`: `#3b82f6` (index.html, public/manifest.json) vs `#ffffff` (vite.config PWA manifest)
- **Type**: Tailwind default system sans stack, no custom font. Scale in use: `text-xs`, `sm` (most common), `lg`, `xl`, `2xl`, `3xl` (app title), `4xl` (temperature). Weights: medium, semibold, bold. `font-mono` for API key input and debug log.
- **Spacing**: Tailwind 4px scale; page padding `p-4`, card padding `p-4`, vertical rhythm `mt-4` / `mb-4`, forms `space-y-4`.
- **Radii**: `rounded` (cards, alerts, most buttons), `rounded-md` (inputs), `rounded-lg` (modal, forecast cards, weather display panel and tiles), `rounded-full` (pills). **Shadows**: `shadow-md` (cards), `shadow` / `shadow-sm` (inputs, buttons), `shadow-lg` (menu), `shadow-xl` (modal).
- **Breakpoints**: Tailwind defaults 640 / 768 / 1024 / 1280; single-column layout, mobile-first.

## Components
- **Card**: `p-4 border rounded shadow-md bg-white dark:bg-gray-800`, stacked with `mt-4`; `App.tsx` wraps each section in it (weather, search, map at 400px high, favorites, forecast). A second card style exists inside components: `Forecast.tsx` renders `p-4 bg-white dark:bg-gray-800 rounded-lg shadow`.
- **Header**: centered `text-3xl font-bold text-blue-600` title; burger menu on the right once a key is set. **Footer**: small centered gray text.
- **Tabs**: "Current Weather" / "Forecast"; active = blue text + 2px blue bottom border, inactive = gray.
- **Buttons**: primary `bg-blue-600/500 text-white rounded` with darker hover; destructive red; secondary gray. Not consistently defined.
- **Inputs**: `px-3 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-blue-500`.
- **Modal** (API key): fixed overlay `bg-black bg-opacity-50`, white `rounded-lg shadow-xl max-w-md` panel.
- **Alerts**: red tinted box with border. **Debug log**: monospace panel (developer tool shown in the main UI).
- **Map**: Leaflet with OSM tiles, inside a 400px card; `Map.css` holds Leaflet container sizing (100% height/width, `min-height: 300px`) and z-index fixes.

## Imagery and icons
No photography. Leaflet default marker icons from unpkg. PWA icons referenced by the manifests (`/icons/*`, `pwa-*.png`) are not present in `public/`. Weather conditions use the external OpenWeatherMap icon set (`https://openweathermap.org/img/wn/<code>@2x.png`, mapped in `WeatherDisplay`'s `getWeatherIcon`); no local icon set.

## Voice
Plain English, short instructional copy ("Please enter your WeatherXM Pro API key to get started."). Values and units come from the API; dates use the browser locale.

## Gaps
- No design tokens: colors and sizes are raw Tailwind classes repeated across files.
- Two identical Tailwind configs (`.cjs` and `.js`); `theme.extend` is empty.
- Dark mode is OS-driven only, no toggle. Several elements are light-only (no `dark:` variant) and clash in dark mode: `ApiKeyModal` (`bg-white`, `text-black`), the `WeatherDisplay` panel (`bg-white`) and its tiles (`bg-gray-50`), and the `Settings` API key input (`bg-white text-black`).
- Button styles vary (blue-500 vs blue-600, different hovers, `rounded` vs `rounded-md`).
- Mixed radii and shadow levels (five shadow variants, four radii).
- Naming inconsistent: "WeatherXM Pro API" (header, index.html) vs "WeatherXM Pro" (modal) vs "WeatherXM Pro PWA" (manifest); theme-color `#3b82f6` vs `#ffffff`.
- Missing PWA icons; manifest and service-worker paths don't match the `/weatherxm-pro-pwa/` base.
- DebugLog is always visible in the main layout.
- Header uses empty `w-1/4` spacer divs for centering; no max-width container on wide screens.
- Duplicate unused components (`MapFixed`, `LocationSearchFixed`, `*.new`).
