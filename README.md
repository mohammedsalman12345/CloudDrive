# CloudDrive – Installation & Usage Guide

CloudDrive is a cross-platform cloud storage application designed for Android, iOS, and Web. It aims to provide a simple and secure way to store, organize, access, and share files from anywhere.

## 1. Requirements

Before installing CloudDrive, make sure you have:

- Flutter SDK (stable version)
- Dart SDK
- Git
- Android Studio or Visual Studio Code
- Android SDK for Android development
- Xcode for iOS development (macOS only)
- A Supabase account for backend services
- A Cloudflare account for cloud storage (planned integration)

## 2. Download and Install

### Step 1: Clone the repository

Open your terminal and run:

```bash
git clone https://github.com/YOUR-USERNAME/CloudDrive.git
```

Replace `YOUR-USERNAME` with your GitHub username.

### Step 2: Open the project

```bash
cd CloudDrive
```

### Step 3: Generate platform folders

If Android, iOS, and Web folders are not already present, run:

```bash
flutter create --project-name clouddrive --org com.clouddrive --platforms=android,ios,web .
```

### Step 4: Install dependencies

```bash
flutter pub get
```

### Step 5: Check Flutter installation

```bash
flutter doctor
```

Resolve any required Android SDK or Flutter setup issues.

## 3. Run CloudDrive

### Run on Web

```bash
flutter run -d chrome
```

### Run on Android

Connect an Android device with USB debugging enabled, or use an Android emulator.

```bash
flutter devices
flutter run -d DEVICE_ID
```

### Build Android APK

```bash
flutter build apk --release
```

The generated APK will normally be located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

### Build Web Application

```bash
flutter build web --release
```

The generated website files will be located in:

```text
build/web/
```

### Build iOS Application

On a Mac with Xcode installed:

```bash
flutter build ios --release
```

iOS distribution requires appropriate Apple signing and provisioning.

## 4. How to Use CloudDrive

### Home Dashboard

After opening CloudDrive, users will see the home dashboard.

The dashboard is designed to display:

- Cloud storage usage
- Recent files
- Quick access categories
- Upload options
- Navigation menu

### My Files

The My Files section is intended to let users:

- Browse uploaded files
- Create folders
- Organize documents
- Rename files
- Move and delete files

### Upload Files

The planned upload workflow is:

1. Open CloudDrive.
2. Select Upload.
3. Choose a file from device storage.
4. Confirm the upload.
5. Monitor upload progress.
6. Find the uploaded file in My Files.

### Download Files

The planned download workflow is:

1. Open My Files.
2. Select a file.
3. Choose Download.
4. Select the device destination if required.
5. Access the downloaded file.

### Shared Files

The planned sharing feature will allow users to:

- Generate sharing links.
- Share files with other users.
- Set viewer or editor permissions.
- Revoke access when needed.

### Favorites

Users will be able to mark important files as favorites for quick access.

### Profile and Settings

The planned settings section will provide:

- User profile management
- Account settings
- Storage information
- Dark mode
- Logout

## 5. Cloud Storage

CloudDrive is designed around a target storage quota of 1 TB per user.

Planned storage capabilities:

- Secure cloud file storage
- Storage usage tracking
- File synchronization
- Upload and download management
- Private file access

Actual storage capacity depends on the configured cloud storage provider and its pricing plan.

## 6. Backend Configuration

CloudDrive uses the following planned backend architecture:

| Service | Purpose |
|---|---|
| Supabase Auth | User authentication |
| PostgreSQL | File and folder metadata |
| Cloudflare R2 | Cloud file storage |
| Cloudflare Workers | Backend API |
| GitHub Actions | Automated builds and checks |

Backend credentials must be configured securely.

Never upload private API keys, database passwords, or storage access keys to GitHub.

## 7. Troubleshooting

**Flutter command not found**

Install Flutter and configure the Flutter SDK path.

**Dependencies not installed**

Run:

```bash
flutter pub get
```

**Android build error**

Run:

```bash
flutter doctor
flutter clean
flutter pub get
```

Then try:

```bash
flutter build apk --release
```

**Web application not starting**

Check available devices:

```bash
flutter devices
```

Then run:

```bash
flutter run -d chrome
```

## 8. Project Development Status

CloudDrive is currently under development.

| Feature | Status |
|---|---|
| Flutter starter project | Started |
| Home dashboard | Initial UI available |
| Supabase database schema | Initial setup |
| User authentication | Planned |
| Cloud file uploads | Planned |
| Cloud downloads | Planned |
| File sharing | Planned |
| Cross-device synchronization | Planned |
| 1 TB quota enforcement | Planned |
| Android, iOS and Web releases | Planned |

## 9. Future Development

Future versions aim to include:

- Secure user authentication
- Large-file uploads
- Background uploads
- Automatic device backup
- Advanced file sharing
- File previews
- Offline access
- Real-time synchronization
- Storage analytics
- Improved security and performance

## 10. License and Disclaimer

CloudDrive is an independent cloud storage project. It is not affiliated with or endorsed by Microsoft OneDrive.

The application is currently under development and should not be used as a production cloud storage service until its backend, authentication, authorization, and storage security features have been implemented and tested.

---

**CloudDrive – Your Files. Your Space. Everywhere.**
