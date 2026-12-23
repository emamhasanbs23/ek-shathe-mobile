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
| Search users to invite (organizer) | `GET /api/v1/trips/:tripId/invitable-users?q=` |
| Invite / list / cancel (organizer) | `POST` / `GET /api/v1/trips/:tripId/invitations`, `DELETE .../invitations/:id` |
| My invitation | `GET /api/v1/trips/:tripId/invitations/me` |
| Accept / Decline (invitee) | `POST .../invitations/:id/accept\|decline` |

## Invitations

- Organizer (open trip, free seat): the detail screen shows an **Invited** card with pending invitations (cancel with ×) and an **Invite people** button that opens `InviteUsersSheet` (debounced search by name or email, min 2 chars; emails are masked by the API).
- Invitee gets an `INVITATION_RECEIVED` notification; tapping it opens the trip detail, which shows **You're invited** with *Accept and join* / *Decline*. Accepting makes them an active member.
- The organizer is notified when an invitation is accepted or declined (`INVITATION_ACCEPTED` / `INVITATION_DECLINED`).

## Search & filters

- Discover: keyword (`q`) + date range (`from`/`to`, `YYYY-MM-DD`; trips whose dates overlap the range). State lives in `discoverFilterProvider` (`TripFilter`); `discoverTripsProvider` re-queries when it changes.
- My Trips: keyword only, via `myTripsQueryProvider`.
- `TripSearchField` debounces input (400 ms); both lists keep showing previous results with a thin progress bar while re-querying.

## Routes

Shell: `/discover`, `/my-trips`  
Stack: `/trips/create`, `/trips/:tripId`
