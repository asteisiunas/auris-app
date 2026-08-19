# Auris Basketball App - Setup Guide

This guide provides step-by-step instructions to get the project running locally using Docker and Firebase Emulators.

## Prerequisites

1.  **Flutter SDK**: [Install Flutter](https://docs.flutter.dev/get-started/install)
2.  **Docker & Docker Compose**: [Install Docker Desktop](https://www.docker.com/products/docker-desktop/)
3.  **Firebase CLI** (optional, for hosting): `npm install -g firebase-tools`

---

## First-Time Setup

### 1. Project Initialization
Clone the repository and fetch dependencies locally:
```bash
flutter pub get
```

### 2. Firebase Web Configuration
Ensure `lib/firebase_options.dart` and `web/index.html` contain your Firebase credentials.
- **index.html**: Replace `google-signin-client_id` with your Web Client ID.

### 3. Build for Web
The Docker environment serves the pre-built web files. Run this command whenever you change the code:
```bash
flutter build web
```

---

## Running the Development Environment

We use Docker to run a lightweight Nginx server and the **Firebase Emulator Suite** (Auth and Firestore).

### 1. Start the Containers
```bash
docker compose up --build
```

### 2. Access the Application
- **App**: [http://localhost:9999](http://localhost:9999)
- **Firebase Emulator UI**: [http://localhost:4000](http://localhost:4000)

---

## Authentication in Local Dev

Since we are using the **Auth Emulator**:
1.  Click **"Sign in with Google"**.
2.  A local emulator popup will appear.
3.  Click **"Add new account"** or use a fake email.
4.  No real Google account or internet connection is required for this step.

---

## Development Workflow

1.  **Edit Code**: Make changes in `lib/` or `web/`.
2.  **Rebuild**: Run `flutter build web` to update the `build/web` directory.
3.  **Refresh**: Simply refresh your browser at `http://localhost:9999`. Docker volumes will automatically pick up the new build.

---

## Deployment (Production)

To deploy to Firebase Hosting:
1.  `flutter build web`
2.  `firebase deploy --only hosting`
