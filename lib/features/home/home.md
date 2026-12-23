# Home feature

> Feature context for AI and human contributors.

## Purpose

First tab of the signed-in shell (bottom nav: **Home · Discover · Alerts · Profile**).
Shows a time-of-day greeting, a live weather card, and the user's open trips.

## Key files

```
lib/features/home/
├── home.md
└── presentation/
    ├── home_tab_page.dart   # the Home tab (HomeTabPage)
    └── home_page.dart       # legacy placeholder, not routed
lib/features/trips/presentation/widgets/
├── home_greeting.dart       # timeOfDayGreeting(), firstNameOf()
└── profile_avatar_button.dart
lib/features/weather/        # WeatherCard (see below)
```

## What it shows

- **Header**: "Good morning / afternoon / evening" (5–11 / 12–16 / otherwise) over the
  user's first name (profile name, else session name, else a fallback), profile avatar,
  bookmarks button.
- **Weather card** (`WeatherCard`): current conditions for the device location; its look
  and animated background follow the sky (`WeatherMood`).
- **My trips**: at most **two OPEN trips the user organizes**, soonest first
  (`HomeTabPage.openTripsOf(trips, userId:)`). Joined trips are not shown here.
  *See all* (shown when the user has any trip) pushes the full **My trips** screen
  (`/my-trips`, `MyTripsPage`) with search over every trip in any status.
- Empty states: no trips at all → create-trip empty state; trips but none open and
  organized by the user → "No open trips" with a link to My trips.

## Data

- `homeTripsProvider`: unfiltered `GET /api/v1/trips/mine` (the My trips search does not
  narrow it). Invalidated with `myTripsProvider` after any trip mutation.
- `currentWeatherProvider(languageCode)` (keepAlive): `geolocator` → BigDataCloud reverse
  geocode → Open-Meteo forecast, via a plain Dio without the auth interceptor.

## Routing

- Route path: `/` (`AppRoutePaths.home`), name `HomeRoutes.home`, shell branch 0.
- Requires an authenticated session (router redirect).

## Tests

- `test/features/home/home_greeting_test.dart`
- `test/features/home/home_open_trips_test.dart`
- `test/features/weather/weather_card_test.dart`
