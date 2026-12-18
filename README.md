# Haroon Portfolio — Flutter Web + Separate Admin Panel

Muhammad Haroon — Flutter Developer portfolio. Near-black theme with a vivid purple accent and bundled Poppins font,
hero with Download CV, portfolio grid, services, about, skills, experience
and contact.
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
  These rules were published in the Firebase Console on 7 Dec 2026.
- `assets/images/` — real screenshots and logos (see below).
- `assets/fonts/` — bundled Poppins (SIL OFL 1.1, license included).
- `assets/docs/Muhammad-Haroon-Flutter-CV.pdf` — CV served by Download CV.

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

- Edit anything in the admin (Profile, Projects, Skills, Experience). The portfolio home has no stats strip; hover animations (project image zoom, card lift/glow, service card invert) and scroll-reveal animations run throughout.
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
flutter build web --release --target lib/main_admin.dart --base-href /admin/ --output build/web-admin
```

Then copy the contents of `build/web-admin/` into `build/web/admin/`.
It talks to the same Firestore document, so edits show live in the
portfolio wherever it is hosted.

## Deploy to Firebase Hosting

Project `haroon-portfolio-99698` is set in `.firebaserc`, and
`firebase.json` hosts `build/web` with the portfolio at `/` and the
admin app at `/admin/` (admin rewrites are listed before the portfolio
SPA rewrite, and static files are served before rewrites).

After building both apps and copying the admin build into
`build/web/admin/` as above, deploy with the Firebase CLI:

```bash
firebase deploy --only hosting
```

Expected URLs: `https://haroon-portfolio-99698.web.app/` and
`https://haroon-portfolio-99698.web.app/admin/`.

Alternatively, zip the contents of `build/web` (with `index.html` at
the zip root and `admin/` inside) and drag-and-drop that zip in
Firebase Console → Hosting.

## Screenshots — what is real and what is missing

Only real screenshots were used. Nothing was generated as a fake
screenshot. The featured projects are exactly TOMATODOC, ShopNest, LUXORA,
FieldProof, Expense Tracker, Sparkplate and ReNan. Sparkplate and ReNan are
name-only cards with no screenshot and no link, as requested.

| Project | Image used | Source |
|---|---|---|
| TOMATODOC | `tomatodoc_home.jpg`, `tomatodoc_scan.jpg` | Real app screenshots recovered from the old portfolio repo history (commit `3607d55`) |
| ShopNest | `shopnest_home.jpg`, `shopnest_admin.jpg` | Real app screenshots recovered from the old portfolio repo history (commit `3607d55`) |
| LUXORA | `luxora_home.jpg`, `luxora_categories.jpg` | Real app screenshots recovered from the old portfolio repo history (commit `3607d55`) |
| FieldProof | `fieldproof_home.jpg` | Real app screenshot recovered from the old portfolio repo history (commit `3607d55`) |
| Expense Tracker | `expense_home.png` | Real app screenshot recovered from the old portfolio repo history (commit `3607d55`) |
| Sparkplate | None | Name-only card, no screenshot and no link |
| ReNan | None | Name-only card, no screenshot and no link |
| Profile photo | `profile.png` | Haroon's real LinkedIn DP |

If you add a real screenshot later, put the file in `assets/images/`,
add it to the `assets:` list in `pubspec.yaml`, and set the `image` field
for that project in the admin (or in `assets/data/portfolio.json`).

## Firebase live update

Firebase is included: project `haroon-portfolio-99698`, Firestore
(asia-south1), Authentication Email/Password, Web app registered. The web
config in `lib/firebase_options.dart` is the real config from the console.

The rules in `firestore.rules` were published in the Firebase Console on
7 Dec 2026. The first admin login seeds the live document if needed, and
every later edit is live. Bundled data is version 5: if the live document
still holds older data, the portfolio displays the new seven projects,
latest experience and stats immediately and the next admin login saves
that migration live, keeping profile and skills edits.

## Tech

Flutter 3.47.5 / Dart 3.13.4, Provider, MVC, one file = one class, no
comments in code. Web only — there is no Android folder in this project,
so there is no `android/local.properties` to send by mistake.
