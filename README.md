# Haroon Portfolio — Flutter Web + Separate Admin Panel

Muhammad Haroon — Flutter Developer portfolio. Dark premium slate-and-teal
theme, animated hero, live counters, skills, projects, experience and contact.
The admin panel is a **separate app** (separate entry point
`lib/main_admin.dart`) — it is NOT a button inside the portfolio. Admin edits
save to **Firebase Firestore** and the portfolio shows them **live to
 everyone, without a rebuild**.

## What is inside

- `lib/main.dart` — portfolio app entry point.
- `lib/main_admin.dart` — admin app entry point (separate build, separate run).
- `lib/models/` — one file per data class: profile, project, skill,
  experience, stat, portfolio, form field.
- `lib/services/` — `PortfolioService` (streams live Firestore data, bundled
  fallback), `AdminAuthService` (Firebase Auth), `AdminStore` (all edits,
  guarded by login, written to Firestore).
- `lib/widgets/` + `lib/screens/` — portfolio UI (Provider, MVC).
- `lib/admin/` — admin UI: login/setup, panel tabs, editors, export.
- `assets/data/portfolio.json` — bundled seed/fallback content. The live
  source of truth is the Firestore document `portfolio/main`.
- `lib/firebase_options.dart` — real Firebase Web config for project
  `haroon-portfolio-99698` (web only).
- `firestore.rules` + `firebase.json` — public read, admin-only write rules.
  **These rules must be published in the Firebase Console** (Firestore
  Database → Rules → paste → Publish). Until they are published, the
  console's deny-all production rules block live reads/writes and the
  portfolio shows the bundled data.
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

## Admin login — first run

1. Run the admin app (Step 3 above).
2. First time only: tap **Pehli dafa hai? Admin account banayen**, set your
   own password (minimum 8 characters) and confirm it. The account is
   created only for `haroonshahid0077@gmail.com` — there is **no default
   password**. Write the password down somewhere safe.
3. Next time, just **Login** with that password. A wrong password is
   rejected by Firebase Auth.
4. On the first successful login, if the live document does not exist yet,
   the admin seeds `portfolio/main` in Firestore from the bundled
   `assets/data/portfolio.json`.
5. **Nobody can edit without this login.** Every save checks the login in
   the app, and the published Firestore rules check it again on the server:
   public read, write only for `haroonshahid0077@gmail.com`.
6. Change the password from the **Security** tab. **Log out** is in the
   top-right of the admin panel.

## How a live edit reaches the portfolio

- Edit anything in the admin (Profile, Projects, Skills, Experience, Stats)
  and save. The change is written to Firestore `portfolio/main`.
- The portfolio listens to that document live, so every visitor sees the
  change straight away — **no rebuild, no re-deploy, no export needed**.
- If Firestore is unreachable or the live document does not exist yet, the
  portfolio shows the bundled `assets/data/portfolio.json` instead of a
  blank page.
- **Export** in the admin is now only a backup download.
- **Reset to original** writes the bundled data back to Firestore live.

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

Output: `build/web-admin/` — host it separately. It talks to the same
Firestore document, so edits show live in the portfolio wherever it is
hosted.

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

## Firebase live update

Firebase is included: project `haroon-portfolio-99698`, Firestore
(asia-south1), Authentication Email/Password, Web app registered. The web
config in `lib/firebase_options.dart` is the real config from the console.

One manual step remains in the Firebase Console: publish the rules in
`firestore.rules` (Firestore Database → Rules → paste the file → Publish).
The database was created in Production mode with deny-all rules, so live
reads/writes stay blocked until the rules are published. After publishing,
the first admin login seeds the live document and every later edit is live.

## Tech

Flutter 3.47.5 / Dart 3.13.4, Provider, MVC, one file = one class, no
comments in code. Web only — there is no Android folder in this project,
so there is no `android/local.properties` to send by mistake.
