# Auth feature

## Purpose

Sign-in, registration, token refresh, cached session user, and logout.

## API (`AuthApi`)

| Method | Path |
|--------|------|
| Register | `POST /api/v1/auth/register` |
| Login | `POST /api/v1/auth/login` |
| Refresh | `POST /api/v1/auth/refresh` |
| Logout | `POST /api/v1/auth/logout` |
| Verify email | `POST /api/v1/auth/verify-email` |
| Resend code | `POST /api/v1/auth/resend-verification` |
| Forgot password | `POST /api/v1/auth/forgot-password` |
| Verify reset code | `POST /api/v1/auth/verify-reset-code` |
| Reset password | `POST /api/v1/auth/reset-password` |

Envelope: `{ success, data, message?, errors? }`.  
Auth header: `Authorization: Bearer <accessToken>`.  
Register returns user only (no tokens) and emails a 6-digit code.
Verify-email returns user + tokens, so a correct code signs the user in.
Login/refresh return tokens only; the app builds the session user from JWT
`sub` + login email.

## Email verification

1. Sign up → `/verify-email?email=…` (replaces the sign-up screen).
2. Login on an unverified account → backend `403` with
   `code: EMAIL_NOT_VERIFIED` → `EmailNotVerifiedFailure` → the app opens
   `/verify-email?email=…&resend=1`, which emails a fresh code.
3. Resend has a 60s cooldown (matches the backend). Other errors
   (`INVALID_OTP`, `OTP_ATTEMPTS_EXCEEDED`, `OTP_COOLDOWN`) show the server
   message.

Locally the codes land in Mailpit: http://localhost:8025 (backend
`docker compose up`).

## Password reset

1. Login → "Forgot password?" → `/forgot-password` (email pre-filled from the
   login form) → sends a code. `OTP_COOLDOWN` still moves on: a recent code is
   valid.
2. `/forgot-password/verify?email=…` — same 6-box screen as sign-up
   (`OtpVerificationView`). A correct code returns a single-use `resetToken`.
3. `/reset-password` — token travels in GoRouter `extra` (never in the URL);
   opening it without one redirects to step 1. Success revokes every session
   server-side, updates the remembered password if "Remember me" holds this
   account, and goes to `/login?email=…`. `INVALID_RESET_TOKEN` (expired or
   used) sends the user back to step 1.

## Storage keys

Session: `auth_token`, `refresh_token`, `user_id`, `user_email`.  
Remember me: `remember_me`, `remembered_email`, `remembered_password`
(survive logout; cleared only when login succeeds with the box unchecked).

## Routes

`/login`, `/register`, `/verify-email`, `/forgot-password`,
`/forgot-password/verify`, `/reset-password` (unauthenticated;
`AppRoutePaths.publicPaths`); home when authenticated.
