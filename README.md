# Auris Basketball App

A mobile application built with Flutter and Firebase designed to provide professional basketball consultations and detailed match analytics.

## Overview

Auris Basketball App empowers administrators to manage basketball match statistics and link them with multimedia content (videos and photos). This provides clients with a comprehensive view of performance, combining raw data with visual evidence for better insights and consultation.

## Key Features

- **Match Management**: Administrators can input match details, including historical data and future schedules.
- **Detailed Statistics**: Comprehensive tracking of player performance:
    - Points, Rebounds, Assists
    - Efficiency Ratings
    - Fouls, Playing Time
    - And other essential basketball metrics.
- **Multimedia Integration**: Seamlessly link video clips and photos to specific statistical events or matches.
- **Client Access**: Users can view match statistics and watch associated videos directly within the app.
- **Consultation Services**: A platform for delivering professional basketball advice based on the collected data.
- **User Authentication**: Secure login via Google and Facebook.
- **Subscription Model**: In-app payment management for consultation services.

## Tech Stack

- **Frontend**: Flutter (Android & iOS)
- **Backend**: Firebase
    - **Authentication**: Google & Facebook Sign-In
    - **Database**: Cloud Firestore
    - **Storage**: Firebase Cloud Storage for videos and images
- **Architecture**: Explicit Architecture (Clean Architecture), Modular, SOLID principles, Dependency Injection.

---

## Getting Started

Refer to the [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions on how to run the project locally using Docker and Firebase Emulators.

### Quick Start:
1. `flutter pub get`
2. `flutter build web`
3. `docker compose up --build`
4. Visit `http://localhost:9999`

## Firebase

### Web App

// Import the functions you need from the SDKs you need
import { initializeApp } from "firebase/app";
import { getAnalytics } from "firebase/analytics";
// TODO: Add SDKs for Firebase products that you want to use
// https://firebase.google.com/docs/web/setup#available-libraries

// Your web app's Firebase configuration
// For Firebase JS SDK v7.20.0 and later, measurementId is optional
const firebaseConfig = {
apiKey: "AIzaSyCmYjCAFGjJg4HPixMo6WY2W6TrFNFbueM",
authDomain: "aurimelis-dfd0d.firebaseapp.com",
projectId: "aurimelis-dfd0d",
storageBucket: "aurimelis-dfd0d.firebasestorage.app",
messagingSenderId: "398617597709",
appId: "1:398617597709:web:dbe3b01bc6b890f7068244",
measurementId: "G-JBCZZB0NCC"
};

// Initialize Firebase
const app = initializeApp(firebaseConfig);
const analytics = getAnalytics(app);

firebase deploy --only hosting:auris-basketball

