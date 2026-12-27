# BookLoop — Academic Book Marketplace (Flutter + Serverpod)

BookLoop is a full-stack academic book marketplace built exclusively for college students using **Flutter** (Android first), **Serverpod 3.4.14** (Dart backend + PostgreSQL ORM + real-time streaming), and **Serverpod Cloud**.

## Features

- **Campus Marketplace**: Buy, Sell, Rent, Exchange, or Sell-or-Exchange textbooks in INR (`₹`).
- **Authentication & Verification**: Serverpod `serverpod_auth_idp` email/password auth with JWT sessions, automatic verification for institutional college email domains, and admin-assisted student verification.
- **Discovery & Server-Side Search**: 9 academic categories, campus selector, featured & branch-recommended carousels, autocomplete suggestions, recent searches, optional ISBN barcode scanning, multi-facet filters (college, category, branch, semester, condition, transaction type, INR price range), server-side sorting & pagination.
- **4-Step Sell Wizard & Cloud Storage**: Image compression before upload, live upload progress & retry, cover ordering, Serverpod `CloudStorage` (`public` bucket) direct uploads.
- **Real-Time Campus Chat**: PostgreSQL-persisted buyer/seller conversations streamed live via Serverpod WebSockets (`ChatEndpoint.watchConversation`) with read receipts, image attachments, and strict participant access control.
- **Offers & Atomic Transactions**:
  - Buy/Sell: `Available -> Reserved -> Sold`
  - Rent: `Available -> Reserved -> Rented -> Returned` (with deposit, return date tracking, and mutual return confirmation)
  - Exchange: `Exchange Requested -> Negotiating -> Accepted -> Completed`
  - PostgreSQL row-level locking (`SELECT ... FOR UPDATE`) prevents concurrent double-reservation.
- **Reviews, Reports, Notifications & Admin Moderation**: Verified post-deal ratings, listing reports, PostgreSQL notifications + optional server-side FCM push delivery, and backend-enforced admin moderation.

## Monorepo Structure

```text
BookLoop/
  bookloop_server/   # Serverpod 3.4.14 backend, models, migrations, endpoints, tests
  bookloop_client/   # Generated Serverpod Dart client (do not edit manually)
  bookloop_flutter/  # Feature-first Flutter Android app (Riverpod + GoRouter)
```

## Local Development

### Prerequisites
- Dart SDK `3.10.x` / Flutter `3.38.x`
- `serverpod_cli 3.4.14`
- Docker Desktop (for local PostgreSQL)

### 1. Start PostgreSQL & Serverpod Backend
```powershell
cd bookloop_server
docker compose up -d
# Ensure config/passwords.yaml exists (see config/passwords.example.yaml)
dart bin/main.dart --apply-migrations
```

### 2. Regenerate Client / Migrations (after model or endpoint changes)
```powershell
cd bookloop_server
serverpod generate
serverpod create-migration --tag your-change
```

### 3. Run Flutter App (Android)
```powershell
cd bookloop_flutter
flutter run --dart-define=SERVER_URL=http://10.0.2.2:8080/
```

## Running Tests & Static Analysis

```powershell
# Backend static analysis & unit tests (no Docker required)
cd bookloop_server
dart analyze
dart test test/unit

# Backend full PostgreSQL integration tests (requires Docker running)
docker compose up -d
dart test test/integration

# Client static analysis
cd ..\bookloop_client
dart analyze

# Flutter static analysis & unit/widget tests
cd ..\bookloop_flutter
flutter analyze
flutter test
```

## Serverpod Cloud Deployment

1. Ensure the latest `serverpod_cloud_cli` (`>=1.7.0`) is installed (upgrade Flutter/Dart SDK if `dart pub global activate serverpod_cloud_cli` resolves an older version):
   ```powershell
   dart pub global activate serverpod_cloud_cli
   scloud auth login
   ```
2. Launch and deploy from `bookloop_server/`:
   ```powershell
   cd bookloop_server
   scloud launch
   ```
3. Configure secrets (never commit production secrets):
   ```powershell
   scloud variable set --secret ADMIN_EMAIL admin@yourcollege.edu
   # Optional push notification server credentials (never place in Flutter):
   scloud variable set --secret FCM_PROJECT_ID your-firebase-project-id
   scloud variable set --secret FCM_ACCESS_TOKEN your-fcm-oauth-token
   ```
4. Verify health after deployment:
   - Check `scloud status live` and call `HealthEndpoint.check()` against your deployed Serverpod Cloud URL.
5. Build the Android release APK pointing to your Serverpod Cloud URL (production builds reject `localhost`):
   ```powershell
   cd bookloop_flutter
   flutter build apk --release --dart-define=SERVER_URL=https://<your-project>.api.serverpod.space/
   ```
