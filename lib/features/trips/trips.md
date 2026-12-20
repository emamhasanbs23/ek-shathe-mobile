# Trips feature

## Purpose

Discover open trips, manage my trips, create trips, and handle join requests on a role-aware detail screen.

## API (`TripApi`)

| Method | Path |
|--------|------|
| Create | `POST /api/v1/trips` |
| Mine | `GET /api/v1/trips/mine?q=` |
| Discover | `GET /api/v1/trips/discover?q=&from=&to=` |
| Detail | `GET /api/v1/trips/:tripId` |
| Join | `POST /api/v1/trips/:tripId/join-requests` |
| List requests | `GET /api/v1/trips/:tripId/join-requests` |
| Accept / Reject | `POST .../join-requests/:id/accept\|reject` |
| Members | `GET /api/v1/trips/:tripId/members` |
| Status | `PATCH /api/v1/trips/:tripId/status` |

## Search & filters

- Discover: keyword (`q`) + date range (`from`/`to`, `YYYY-MM-DD`; trips whose dates overlap the range). State lives in `discoverFilterProvider` (`TripFilter`); `discoverTripsProvider` re-queries when it changes.
- My Trips: keyword only, via `myTripsQueryProvider`.
- `TripSearchField` debounces input (400 ms); both lists keep showing previous results with a thin progress bar while re-querying.

## Routes

Shell: `/discover`, `/my-trips`  
Stack: `/trips/create`, `/trips/:tripId`
