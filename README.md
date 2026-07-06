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

### Prerequisites

- Flutter SDK
- Firebase Account & Project

### Installation

1. Clone the repository
2. Run `flutter pub get`
3. Configure Firebase (add `google-services.json` for Android and `GoogleService-Info.plist` for iOS)
4. Run `flutter run`
