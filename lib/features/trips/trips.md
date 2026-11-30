# Trips feature

## Purpose

Discover open trips, manage my trips, create trips, and handle join requests on a role-aware detail screen.

## API (`TripApi`)

| Method | Path |
|--------|------|
| Create | `POST /api/v1/trips` |
| Mine | `GET /api/v1/trips/mine` |
| Discover | `GET /api/v1/trips/discover` |
| Detail | `GET /api/v1/trips/:tripId` |
| Join | `POST /api/v1/trips/:tripId/join-requests` |
| List requests | `GET /api/v1/trips/:tripId/join-requests` |
| Accept / Reject | `POST .../join-requests/:id/accept\|reject` |
| Members | `GET /api/v1/trips/:tripId/members` |
| Status | `PATCH /api/v1/trips/:tripId/status` |

## Routes

Shell: `/discover`, `/my-trips`  
Stack: `/trips/create`, `/trips/:tripId`
