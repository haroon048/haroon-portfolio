# Haroon Portfolio — Flutter Web + Separate Admin Panel

Muhammad Haroon — Flutter Developer portfolio. Dark premium slate-and-teal
theme, animated hero, live counters, skills, projects, experience and contact.
The admin panel is a **separate app** (separate entry point
`lib/main_admin.dart`) — it is NOT a button inside the portfolio — and it is
**password-gated**: no password, no login, no edits.

## What is inside

- `lib/main.dart` — portfolio app entry point.
- `lib/main_admin.dart` — admin app entry point (separate build, separate run).
- `lib/models/` — one file per data class: profile, project, skill,
  experience, stat, portfolio, form field.
- `lib/services/` — `PortfolioService` (loads data), `AdminAuthService`
  (password + 7-day session), `AdminStore` (all edits, guarded by login).
- `lib/widgets/` + `lib/screens/` — portfolio UI (Provider, MVC).
- `lib/admin/` — admin UI: login/setup, panel tabs, editors, export.
- `assets/data/portfolio.json` — all portfolio content. Edit it directly, or
  edit it from the admin panel and export it.
- `assets/images/` — real screenshots and logos (see below).

## Run it — one step at a time

Haroon runs one step at a time and confirms each step before the next.

### Step 1 — install packages

```bash
flutter pub get
```

Wait for it to finish, then confirm it says "Got dependencies".

### Step 2 — run the portfolio

```bash
flutter run -d chrome
```

Chrome opens with the portfolio. Close it with `q` in the terminal when done.

### Step 3 — run the admin panel (separate app)

In a **new terminal** (keep the portfolio terminal open or close it first):

```bash
flutter run -d chrome --target lib/main_admin.dart
```

The admin opens on its own page. It is a different app from the portfolio.

## Admin password — first run

1. First time the admin opens, it asks you to **set your own password**
   (minimum 8 characters). There is **no default password**.
2. Type it twice and save it. Write it down somewhere safe — there is
   **no reset link**.
3. Next time, the admin asks for that password. A wrong password is rejected.
4. Login stays for **7 days**. Change the password from the **Security** tab.
   **Log out** is in the top-right of the admin panel.
5. **Nobody can edit anything without the password.** Every save in the
   admin checks the login first — not just the button, the save itself.

## How an edit reaches the portfolio

- Edits in the admin are saved in the browser straight away.
- If the portfolio and the admin are served from the **same website**
  (for example the admin build copied under the portfolio site), the
  portfolio shows the edits after a refresh.
- For a **permanent** save that works everywhere: in the admin, open the
  **Export** tab → **Export portfolio.json** → replace
  `assets/data/portfolio.json` in this project with the downloaded file →
  rebuild / re-run the portfolio. That is the source of truth.
- **Reset to original** in the Export tab removes admin edits and restores
  the original `portfolio.json` content.

## Build for the web

Portfolio build:

```bash
flutter build web --release
```

Output: `build/web/` — upload that folder to any static host.

Admin build (separate output):

```bash
flutter build web --release --target lib/main_admin.dart --output build/web-admin
```

Output: `build/web-admin/` — host it separately, or copy it into the
portfolio site (same domain) so edits show in the portfolio after refresh.

## Screenshots — what is real and what is missing

Only real files already on disk were used. Nothing was generated as a fake
screenshot.

| Project | Image used | Source |
|---|---|---|
| TOMATODOC | `tomatodoc_splash.webp`, `tomatodoc_scan.webp`, `tomatodoc_login.webp` | Real app design previews from `tomato-fyp/design-preview/` and `tomato-fyp/onboarding/` |
| Quickqo | `quickqo_home.png`, `quickqo_tools.png` | Real screenshots from `quickqo-linkedin/` (live site) |
| LUXORA | `luxora_logo.png` | Real app logo only — **no UI screenshot exists on disk**, so the card shows the logo on a gradient cover and says so |
| FieldProof | `fieldproof_logo.png` | Real app logo only — **no UI screenshot exists on disk**, logo on gradient cover |
| GIF Studio | none | **No app screenshot exists on disk** (only decorative frame PNGs) — clean gradient cover with the project initial |
| Zomeo | none | **No Zomeo screenshot exists on disk**. The `ayome_screenshots/` files are tiny 166×296 reference images of the Ayome app, not Zomeo, so they were NOT used as Zomeo screenshots — clean gradient cover instead |
| Profile photo | `profile.png` | Haroon's real LinkedIn DP (`quickqo-linkedin/linkedin-dp.png`, verified PNG 1254×1254) |

If you add a real screenshot later, put the file in `assets/images/`,
add it to the `assets:` list in `pubspec.yaml`, and set the `image` field
for that project in the admin (or in `assets/data/portfolio.json`).

## Firebase upgrade path (not included in this zip)

This zip has **no Firebase** on purpose — no `firebase_options.dart` and no
fake keys were invented. Data lives in `assets/data/portfolio.json` and
admin edits live in the browser (shared_preferences / local storage).

To go Firebase later:

1. Create a Firebase project and add a **Web app** in the Firebase Console.
2. Run `flutterfire configure` on your laptop (it writes the real
   `firebase_options.dart` from your project — never paste keys by hand).
3. Replace `PortfolioService` loading with a Firestore document read
   (one document, e.g. `portfolio/main`, holding the same JSON shape).
4. In `AdminStore`, replace the local-storage save with a Firestore write,
   and add Firebase Auth (email/password) in `AdminAuthService` instead of
   the local password hash. Keep the same rule: **no write without login**.
5. Publish Firestore rules that allow public read and admin-only write.

## Tech

Flutter 3.47.5 / Dart 3.13.4, Provider, MVC, one file = one class, no
comments in code. Web only — there is no Android folder in this project,
so there is no `android/local.properties` to send by mistake.
