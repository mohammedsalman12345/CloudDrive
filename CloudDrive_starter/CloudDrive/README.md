# CloudDrive

CloudDrive is a cross-platform cloud-storage application starter for Android, iOS and Web, built with Flutter.

## Current status

This repository contains the initial application scaffold and backend starter files. Authentication, real cloud uploads, sharing, synchronization and the 1 TB quota are **not yet implemented**. Do not treat the demo dashboard as a working cloud drive.

## Requirements

- Flutter stable SDK
- Git
- For Android release builds: Android SDK
- For iOS builds: macOS with Xcode
- Supabase project and Cloudflare account for backend setup

## Generate platform folders

If this archive was uploaded to a new GitHub repository, open a Flutter-enabled development environment and run:

```bash
flutter create --project-name clouddrive --org com.clouddrive --platforms=android,ios,web .
flutter pub get
flutter run -d chrome
```

The generated platform folders are normally committed to GitHub after verifying the project.

## Project structure

- `lib/`: Flutter application
- `backend/workers/`: Cloudflare Worker starter
- `supabase/migrations/`: PostgreSQL schema starter
- `.github/workflows/`: CI workflow
- `docs/`: architecture and setup notes

## Backend plan

- Supabase Auth: user identity
- PostgreSQL: file metadata, folders and quota accounting
- Cloudflare R2: binary file storage
- Cloudflare Workers: authorization and signed upload/download operations

The 1 TB quota must be enforced server-side. It is a per-user quota target, not included storage capacity. Actual R2 usage and request charges depend on the Cloudflare plan and usage.

## Security

Never commit service-role keys, R2 access keys, signing secrets, or production `.env` files. The Flutter app must only contain public client configuration. All file operations must be authorized by the backend.
