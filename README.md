# SafarNama Mobile

Flutter client for **Ek-Shathe** (Bengali: *doing something together*), a trip discovery and shared-expense platform, shipped to users as **SafarNama** (renamed from Cholo-Mile).

Find a trip or start one, gather your group, log who paid for what during the trip, and settle up at the end with the fewest payments.

The REST API lives in the sibling repo `ek-shathe-backend` (Node.js, Express, PostgreSQL).

| | |
|---|---|
| Framework | Flutter (Dart SDK ^3.12), Material 3 |
| Architecture | Clean Architecture, feature-first (data / domain / presentation) |
| State | Riverpod 3 with `riverpod_generator` |
| Navigation | GoRouter with an auth redirect and a bottom-nav shell |
| Networking | Dio + Retrofit, auth interceptor with silent token refresh |
| Models | Freezed + json_serializable, dart_mappable |
| Errors | fpdart `Either<Failure, T>` + a sealed `Failure` hierarchy |
| Storage | `flutter_secure_storage` (Keychain / Keystore) |
| Location / weather | `geolocator` (coarse location) + Open-Meteo and BigDataCloud (keyless public APIs) |
| i18n | `flutter gen-l10n`: English + Spanish |
| Quality | `very_good_analysis`, `flutter_test`, `mocktail` |

---

## Contents

- [Features](#features)
- [Screens and navigation](#screens-and-navigation)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Getting started](#getting-started)
- [Flavors and configuration](#flavors-and-configuration)
- [Code generation](#code-generation)
- [Networking and the API contract](#networking-and-the-api-contract)
- [Authentication and session](#authentication-and-session)
- [Error handling](#error-handling)
- [Money](#money)
- [State management conventions](#state-management-conventions)
- [Localization](#localization)
- [Theming and branding](#theming-and-branding)
- [Testing](#testing)
- [Adding a new feature](#adding-a-new-feature)
- [Troubleshooting](#troubleshooting)
- [Known limitations / roadmap](#known-limitations--roadmap)

---

## Features

- **Onboarding**: three photo slides (discover, plan, split) and a welcome screen with Sign up / Log in, shown once to signed-out users; Skip jumps to the welcome screen.
- **Auth**: sign up, 6-digit email verification (OTP boxes, 60 s resend cooldown), login with **Remember me**, forgot password → code → new password, logout.
- **Home**: time-of-day greeting with your first name, a live **weather card** for your current location, and up to two **open trips you organize** (soonest first) with *See all* → My trips.
- **Weather card**: temperature, condition, today's high/low, feels like, humidity, wind and a tip for the day. Its colors and animated background follow the sky: warm glow (sunny), twinkling stars (clear night), drifting clouds, falling rain, storm flashes, snow, mist. Holds still with Reduce Motion.
- **Discover**: open trips you can still join, with debounced keyword search and a date-range filter; "request sent" badge on pending requests.
- **My trips** (full screen from Home → *See all*): every trip you created or joined, in any status (open, started, settling, completed, cancelled), with keyword search and a count.
- **Create trip**: origin, destination, dates, capacity, title, description.
- **Trip detail (role-aware)**: request to join; organizer accepts/rejects requests, starts or cancels the trip; member list with avatars.
- **Invitations**: the organizer searches people by name or email and invites them from a bottom sheet (seats left, instant "Invited" state, sent banner), sees who is still waiting with "Invited 2h ago", and can withdraw (with confirmation). The invitee sees "*Name* invited you" with Accept / Decline on the trip; if the trip is full or closed, Accept is replaced by a note and Decline still works. Each step shows its own toast and notifies the other side.
- **Expenses**: add shared (equal split among selected members) or personal expenses, view the list and details, delete when allowed (creator or organizer).
- **Balances and settlement**: live paid / owed / net per member; organizer runs *End trip & settle*; payers mark transfers paid, receivers confirm; organizer completes the trip when everything is confirmed.
- **Alerts**: in-app notification feed with All / Unread, unread badge on the tab, mark one or all as read, tap to open the trip. Each type has its own icon and tint, including invitation received / accepted / declined / withdrawn. The feed is tied to the signed-in user, so switching accounts never shows the previous user's alerts.
- **Profile**: view/edit name, upload an avatar (picked from the gallery, resized and uploaded to S3), view other members' profiles.
- **Bookmarks**: save trips (synced with the backend; old device-only bookmarks are migrated once).
- **Connectivity banner**, shimmer loading, empty and error states, pull-to-refresh.

---

## Screens and navigation

| Path | Screen | Access |
|---|---|---|
| `/splash` | Branded splash + session restore | public |
| `/onboarding` | First-run slides + welcome (once, signed out) | public |
| `/login`, `/register` | Auth | public |
| `/verify-email?email=&resend=1` | Email OTP | public |
| `/forgot-password`, `/forgot-password/verify`, `/reset-password` | Password reset (token passed in `extra`, never the URL) | public |
| `/` | Home tab (greeting, weather, my open trips) | signed in |
| `/discover` | Discover tab | signed in |
| `/my-trips` | My trips (full screen, pushed from Home) | signed in |
| `/notifications` | Alerts tab | signed in |
| `/profile`, `/profiles/:userId` | Profiles | signed in |
| `/bookmarks` | Saved trips | signed in |
| `/trips/create` | Create trip (slide-up) | signed in |
| `/trips/:tripId` | Trip detail | signed in |
| `/trips/:tripId/expenses`, `/expenses/create`, `/expenses/:expenseId` | Expenses | members |
| `/trips/:tripId/balances` | Balances and settlement | members |

Bottom navigation: **Home · Discover · Alerts · Profile**.

The router (`lib/core/router/app_router.dart`) redirects with a single `authRedirect(location, splashState, isAuthenticated)` and re-evaluates when the session changes, including when a refresh fails and the session expires. From the splash: signed in → Home; signed out → Onboarding the first time (flag `onboarding_seen` in secure storage), otherwise Login.

---

## Architecture

```
┌──────────── presentation ────────────┐
│ *_page.dart / widgets                │  ← watches providers, renders AsyncValue
│ riverpod/*_providers.dart            │  ← controllers, ref.invalidate after mutations
└───────────────┬──────────────────────┘
                │ Either<Failure, T>
┌───────────────▼────────── domain ────┐
│ repositories/ (abstract contracts)   │
│ entities/, usecases/ (auth)          │
└───────────────┬──────────────────────┘
                │
┌───────────────▼──────────── data ────┐
│ repositories/*_impl.dart             │  ← guardApi() → Failure on any error
│ models/ (Freezed DTOs)               │
└───────────────┬──────────────────────┘
                │
     core/network/api/*_api.dart (Retrofit) → Dio (AuthInterceptor, logger) → backend
```

Rules:

- Widgets never call Dio or Retrofit directly; they go through providers and repositories.
- Repositories never throw to the UI; they return `Left(Failure)` or `Right(value)`.
- User-visible error text always comes from `failure.toMessage(context)` (localized).

---

## Project structure

```
lib/
├── main.dart / main_dev.dart / main_staging.dart / main_prod.dart
├── bootstrap.dart            # zone guard, error hooks, ProviderScope overrides
├── app.dart                  # MaterialApp.router, theme, l10n, connectivity banner
├── core/
│   ├── config/               # Flavor, FlavorConfig, --dart-define overrides
│   ├── connectivity/         # connectivity_plus stream
│   ├── error/                # sealed Failure, Dio → Failure mapper
│   ├── l10n/                 # context.language extension
│   ├── logger/               # AppLogger
│   ├── network/
│   │   ├── api/              # Retrofit APIs, endpoints, envelope, envelope → Failure
│   │   ├── auth_interceptor.dart
│   │   ├── dio_client.dart
│   │   └── network_guard.dart  # guard() / guardApi()
│   ├── observability/        # CrashReporter / Analytics interfaces (no-op today)
│   ├── router/               # GoRouter, paths, route names
│   ├── session/              # session-expired signal
│   ├── storage/              # secure storage + keys
│   ├── theme/                # colors, palette, text styles, sizes, light/dark themes
│   └── widgets/              # shared UI: buttons, trip card, states, shimmer, nav bar…
├── features/
│   ├── auth/                 # see features/auth/auth.md
│   ├── trips/                # see features/trips/trips.md (+ bookmarks)
│   ├── expenses/
│   ├── settlements/
│   ├── notifications/
│   ├── onboarding/           # slides + welcome, Pexels photos, seen flag
│   ├── profiles/
│   ├── splash/               # see features/splash/splash.md
│   ├── weather/              # location → Open-Meteo, weather card + sky moods
│   └── home/                 # Home tab: greeting, weather, my open trips
└── l10n/                     # app_en.arb, app_es.arb, generated/
assets/branding/              # logos + splash symbol
test/                         # widget and provider tests
```

Each feature folder has a short `*.md` with its endpoints, routes and storage keys.

---

## Getting started

### Prerequisites

- Flutter SDK compatible with Dart `^3.12` (FVM works: prefix commands with `fvm`)
- Xcode (iOS) and/or Android Studio (Android)
- A running backend: see the `ek-shathe-backend` README (`docker compose up -d --build`)

### Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # only if generated files are missing or stale
flutter run -t lib/main_dev.dart
```

### Point the app at your backend

The dev flavor defaults to an ngrok tunnel in front of `localhost:5050`. Override it without editing code:

```bash
# Android emulator → backend on your machine
flutter run -t lib/main_dev.dart --dart-define=BASE_URL=http://10.0.2.2:5050/

# iOS simulator
flutter run -t lib/main_dev.dart --dart-define=BASE_URL=http://localhost:5050/

# Physical device: expose the backend with ngrok and use that URL
ngrok http http://localhost:5050
flutter run -t lib/main_dev.dart --dart-define=BASE_URL=https://<your-ngrok-host>/
```

For avatars on a physical device, set the backend's `PUBLIC_API_BASE_URL` / `CDN_BASE_URL` to the same ngrok host (see the backend README).

During local sign-up, verification codes appear in **Mailpit** at http://localhost:8025.

---

## Flavors and configuration

| Flavor | Entry point | App name | Base URL default | Dio logging |
|---|---|---|---|---|
| dev | `lib/main_dev.dart` | SafarNama (Dev) | ngrok tunnel → local backend | on |
| staging | `lib/main_staging.dart` | SafarNama (Staging) | `https://api-staging.ek-shathe.com/` (placeholder) | on |
| prod | `lib/main_prod.dart` | SafarNama | `https://api.ek-shathe.com/` | off |

Build-time overrides (they win over the flavor defaults):

| `--dart-define` | Purpose |
|---|---|
| `BASE_URL` | REST API root |
| `CLOUD_FRONT_URL` | Media CDN base |
| `PAGES_URL` | Public web host |
| `APP_NAME` | Display name |
| `DIO_LOGGING` | `true` / `false` |

`flavorConfigProvider` throws if it is read without being overridden in `bootstrap()`, so a mis-wired entry point fails loudly. The entry points select the Dart config only; there are no native Android/iOS flavors yet.

---

## Code generation

Generated files (`*.g.dart`, `*.freezed.dart`, `*.mapper.dart`, `lib/l10n/generated/`) are committed. Regenerate after changing any annotated DTO, Retrofit API or provider:

```bash
dart run build_runner build --delete-conflicting-outputs
# or keep it running:
dart run build_runner watch --delete-conflicting-outputs
```

Localizations regenerate on `flutter pub get` / `flutter run` (`generate: true`), or manually with `flutter gen-l10n`.

Branding assets:

```bash
dart run flutter_native_splash:create
dart run flutter_launcher_icons
```

---

## Networking and the API contract

- `DioClient` sets 15 s connect/send/receive timeouts and JSON headers, plus `ngrok-skip-browser-warning` so the ngrok free tier returns JSON.
- Endpoints are collected in `core/network/api/api_endpoints.dart`, with one Retrofit API per backend module (`auth_api`, `trip_api`, `expense_api`, `settlement_api`, `notification_api`, `profile_api`).
- Backend envelope, mirrored by `ApiEnvelope`:

```json
{ "success": true,  "data": { ... }, "message": "optional" }
{ "success": false, "message": "Trip is full", "errors": [], "code": "OPTIONAL_CODE" }
```

- `guardApi(tag, call)` wraps every call. A `DioException` becomes a `Failure` through `mapDioExceptionToFailure`, and a `success: false` body becomes an `ApiFailure` (or `EmailNotVerifiedFailure` for `code: EMAIL_NOT_VERIFIED`).
- Backend codes the app reacts to: `EMAIL_NOT_VERIFIED`, `OTP_COOLDOWN`, `INVALID_RESET_TOKEN` (see `ApiErrorCodes`).
- **Third-party APIs** (weather only) use a separate plain `weatherDioProvider` with no auth interceptor, so the user's JWT is never sent outside our backend:
  - `geolocator`: last known position, else a low-accuracy fix with an 8 s limit (permission asked once).
  - BigDataCloud reverse geocoding (keyless) for the place name.
  - Open-Meteo forecast (keyless): current temperature, feels like, humidity, wind, WMO weather code, day/night, today's high/low.
  - Any failure becomes `WeatherUnavailable` and the card shows a retry state.

---

## Authentication and session

| Step | Behavior |
|---|---|
| Register | Backend returns the user only and emails a code → `/verify-email` |
| Verify email | A correct code returns tokens, so the user is signed in |
| Login on unverified account | `403 EMAIL_NOT_VERIFIED` → `/verify-email?resend=1` (a fresh code is sent) |
| Login | Stores `auth_token` + `refresh_token` in secure storage; the user id comes from the JWT `sub` |
| Each request | `AuthInterceptor` adds `Authorization: Bearer …` and `Accept-Language` |
| `401` | Refreshes **once** (concurrent 401s share one refresh), saves the new token, retries the request once |
| Refresh fails | Clears tokens, raises `sessionExpiredProvider`, router sends the user to `/login` |
| Logout | Revokes the refresh token on the server and clears the session |
| Password reset | Code → `resetToken` → new password; the server revokes every session |
| Remember me | Saves email + password in secure storage; cleared when you log in with the box unchecked |

Tokens are **only** stored in `flutter_secure_storage` (iOS Keychain with `first_unlock` accessibility, Android Keystore-backed), never in shared preferences.

---

## Error handling

`lib/core/error/failures.dart` defines a `sealed class Failure`, and `toMessage(context)` maps every subtype to localized text:

| Failure | Typical cause |
|---|---|
| `NoConnectionFailure`, `TimeoutFailure`, `NetworkFailure` | Offline, slow network |
| `ValidationFailure` | 400 / 422 |
| `UnauthorizedFailure` | 401 / 403 |
| `NotFoundFailure` | 404 |
| `RateLimitFailure` | 429 |
| `ServerFailure` | 5xx |
| `ApiFailure(message, errorCode)` | Backend `success:false` with a message, shown as returned |
| `EmailNotVerifiedFailure` | Login before verifying email |
| `UnexpectedFailure`, `SerializationFailure` | Bugs or unexpected payloads |

Uncaught errors (`FlutterError.onError`, `PlatformDispatcher.onError`, `runZonedGuarded`) go to the `CrashReporter` interface in `bootstrap.dart`. It is a no-op today and ready for Crashlytics or Sentry.

---

## Money

The API sends amounts as **strings of integer poisha** (৳1 = 100 poisha) to avoid floating-point errors. `lib/features/expenses/presentation/money_format.dart` uses `BigInt` only:

| Helper | Example |
|---|---|
| `bdtToPositivePoisha("1500.50")` | `"150050"` |
| `poishaToBdtLabel("150050")` | `৳1500.50` |
| `poishaToBdtDisplay("1250000")` | `৳12,500.00` |

Never convert amounts to `double`.

---

## State management conventions

- Long-lived services (Dio, APIs, repositories, router, secure storage) use `@Riverpod(keepAlive: true)`.
- Screen data uses family providers (e.g. `tripSettlementProvider(tripId)`, `tripBalancesProvider(tripId)`) that throw the `Failure` so `AsyncValue.error` carries it.
- Mutations live in controller notifiers (`AsyncValue<…>`). After a successful call they `ref.invalidate(...)` every provider the change affects. For example, confirming a payment refreshes both settlement and balances.
- Notification providers are `keepAlive` so *mark all read* finishes its request before the Unread tab clears. They also `watch` the current user id and return empty while signed out, so a new login rebuilds them instead of showing cached data from the previous account.
- `homeTripsProvider` (unfiltered `/trips/mine`) feeds Home; `myTripsProvider` (with the search query) feeds the My trips screen. Trip mutations invalidate both.
- `currentWeatherProvider(languageCode)` is `keepAlive`, so switching tabs does not re-fetch the weather.
- `bootstrap()` overrides the flavor config, the auth repository builder used by the interceptor, the session-expired signal, the crash reporter and analytics.

---

## Localization

- ARB files: `lib/l10n/app_en.arb` (template) and `lib/l10n/app_es.arb`.
- Use `context.language.<key>` in widgets (see `core/l10n/l10n_extension.dart`).
- The selected language is also sent to the backend as `Accept-Language`.
- To add a string, add it to both ARB files, then run `flutter gen-l10n` (or just `flutter run`).

---

## Theming and branding

- Material 3 light/dark themes in `core/theme/app_theme.dart`; tokens in `app_colors.dart`, `app_palette.dart`, `app_text_styles.dart`, `app_size.dart`, `surface_roles.dart`. The app currently forces light mode.
- Responsive sizing via `flutter_screenutil`.
- **Name**: SafarNama (Android label, iOS display name and permission texts, macOS, web manifest, flavor names, `appTitle` in both ARB files).
- **Logo**: `assets/branding/safarnama_full_logo_transparent.png` (`AppAssets.appLogo`): the people symbol, a "Safar" (navy) + "Nama" (orange) wordmark and the *Plan • Travel • Share • Together* tagline.
- Native splash and launcher icons are generated from `assets/branding/ek_shathe_symbol_transparent_1024.png` (symbol only, no name; configured in `pubspec.yaml`).
- **Buttons**: `AppButton` is the one text button (48 px). `compact: true` gives a 40 px version with a smaller label for in-card actions (invitation Accept / Decline, Mark as paid, Confirm received).
- **Confirm dialogs** (cancel trip, decline / withdraw invitation): icon in a tinted circle, title, body, a filled confirm button and an outlined Cancel button.

---

## Testing

```bash
flutter test
flutter analyze
```

| Test | Covers |
|---|---|
| `test/features/auth/email_verification_test.dart` | Verify-email flow |
| `test/features/auth/otp_code_field_test.dart` | 6-box OTP input |
| `test/features/auth/password_reset_routes_test.dart` | Reset routes and token-in-`extra` redirect |
| `test/features/trips/bookmark_providers_test.dart` | Bookmark sync / migration |
| `test/features/trips/trip_search_test.dart` | Search and filters |
| `test/features/trips/date_preset_test.dart` | Discover date presets |
| `test/features/trips/invitation_providers_test.dart` | Invitation data in the trip detail provider |
| `test/features/trips/invite_users_sheet_test.dart` | Invite sheet search results, seats left |
| `test/features/trips/trip_detail_invite_test.dart` | Organizer / member / invitee views, full-trip state, decline and withdraw confirmations |
| `test/features/onboarding/onboarding_redirect_test.dart` | First-run redirect to onboarding vs login vs home |
| `test/features/onboarding/onboarding_scene_test.dart` | Onboarding slide layout |
| `test/features/home/home_greeting_test.dart` | Time-of-day greeting, first name, WMO code mapping |
| `test/features/home/home_open_trips_test.dart` | Home shows at most two open trips you organize |
| `test/features/weather/weather_card_test.dart` | Weather moods, and the card rendering for every condition, day/night, light/dark |
| `test/app/logout_navigation_test.dart` | Logout returns to login |
| `test/core/email_validator_test.dart` | Email validation |
| `test/core/sliver_fill_center_test.dart` | Shared empty-state layout |
| `test/widget_test.dart` | Flavor display names |

Repositories are mocked with `mocktail` through provider overrides.

---

## Adding a new feature

1. Add endpoint constants to `core/network/api/api_endpoints.dart` and a Retrofit interface in `core/network/api/<feature>_api.dart`.
2. Create Freezed DTOs in `features/<feature>/data/models/` that match the backend envelope.
3. Define an abstract repository in `domain/repositories/` and implement it in `data/repositories/`, wrapping each call with `guardApi`.
4. Add providers and controllers in `presentation/riverpod/`; invalidate dependants after mutations.
5. Build the pages and widgets, and add routes in `core/router/app_routes.dart` + `app_router.dart`.
6. Add strings to both ARB files.
7. Run `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze`, `flutter test`.
8. Write a short `features/<feature>/<feature>.md`.

---

## Troubleshooting

| Symptom | Fix |
|---|---|
| `NoConnectionFailure` on every call | Check `BASE_URL` (emulator: `10.0.2.2`, device: ngrok) and that the backend is running |
| HTML instead of JSON from ngrok | The interceptor already sends `ngrok-skip-browser-warning`; make sure the tunnel URL is current |
| Missing `*.g.dart` / `*.freezed.dart` errors | `dart run build_runner build --delete-conflicting-outputs` |
| Never receive the sign-up code | Backend worker not running; check Mailpit at http://localhost:8025 |
| Kicked back to login unexpectedly | The refresh token expired or was reused (the server revokes all sessions on reuse) |
| Avatar upload fails on a device | The backend needs `PUBLIC_API_BASE_URL` / `CDN_BASE_URL` set to the ngrok host |
| Weather card shows "unavailable" | Location permission denied or location off, or no internet; tap Retry. On an emulator, set a location in the emulator settings |
| A backend change (e.g. a new notification type) doesn't show up | Rebuild the backend images: `docker compose up -d --build api worker` |

---

## Known limitations / roadmap

- Push notifications: `firebase_core` / `firebase_messaging` are declared but not wired; alerts are in-app (pull) only.
- Crash reporting and analytics are no-op interfaces.
- No native Android/iOS flavors yet (the Dart entry points select the config); the Android `applicationId` is still the template value.
- Staging and production base URLs are placeholders until those environments exist.
- Expense editing is wired in the data layer (`updateExpense`) but has no edit screen yet.
- The splash app-update check (`ConfigApi`) is implemented but not called.
- Invitations can only be found from the notification or by opening the trip; there is no "my invitations" list yet (needs a backend endpoint).
- The design canvas still shows the old Cholo-Mile branding and the original onboarding photos.

---

Part of the Ek-Shathe workspace: `ek-shathe-ai-context` (specs, plans, learning handbook), `ek-shathe-backend` (API), `ek_shathe_mobile` (this repo).
