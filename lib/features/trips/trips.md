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

- **Organizer** (open trip): the detail screen shows an **Invited** card (`InvitedPeopleSection` in `widgets/invitation_widgets.dart`) listing pending invitations with avatar, waiting badge and "Invited 2h ago"; tapping a row opens the profile, **Withdraw** asks for confirmation then cancels it. Below it, **Invite people** (disabled when the trip is full) opens `InviteUsersSheet`.
- **Invite sheet**: title + seats left + close; debounced search by name or email (min 2 chars; emails are masked by the API). People already on the trip or with a pending join request are not returned. Rows flip to a green **Invited** pill immediately after a successful invite, and a banner says "Invitation sent to *Name*". Prompt / no results / error states have their own icon and text; loading shows skeleton rows.
- **Invitee**: gets `INVITATION_RECEIVED`; tapping it opens the trip, which shows `InvitationCard`: "*Organizer* invited you", "Invited …", **Accept** (green) and **Decline** (outlined), both `AppButton(compact: true)`. The trip details are already shown above it. If the trip is full or no longer open, Accept is hidden and a note explains why; Decline still works. Decline asks for confirmation. The join-request form is hidden while an invitation is pending.
- Toasts per action: "You're in! Welcome to the trip.", "Invitation declined", "Invitation withdrawn" (`_runAction` reads the controller's marker, only if this action set it).
- Notifications: the organizer gets `INVITATION_ACCEPTED` / `INVITATION_DECLINED`; the invitee gets `INVITATION_CANCELLED` when the organizer withdraws.
- `tripDetailProvider` filters out invitations for people who are already active members.

## Search & filters

- Discover: keyword (`q`) + date range (`from`/`to`, `YYYY-MM-DD`; trips whose dates overlap the range). State lives in `discoverFilterProvider` (`TripFilter`); `discoverTripsProvider` re-queries when it changes.
- My trips: keyword only, via `myTripsQueryProvider`. Home uses `homeTripsProvider` (no query) and shows only open trips the user organizes.
- `TripSearchField` debounces input (400 ms); both lists keep showing previous results with a thin progress bar while re-querying.

## Routes

Shell: `/` (Home), `/discover`  
Stack: `/my-trips` (pushed from Home → See all), `/trips/create`, `/trips/:tripId`
