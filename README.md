# Offline-First Notes App (Flutter)

This project is a Flutter-based offline-first notes application built as part of a technical recruitment task.

## 🔑 Features
- Email/Password Authentication (Firebase Auth)
- Create, view, and delete notes
- Offline-first architecture using local storage
- Cloud sync when internet is available
- Clean separation of UI and data layers

## 🧠 Offline-First Architecture
Notes are always saved locally first using Hive.  
Each note has a sync flag (`isSynced`) that indicates whether it has been uploaded to the cloud.

When connectivity is available, unsynced notes are uploaded to Firebase Firestore.

This ensures:
- Full offline usability
- No data loss
- Smooth sync without blocking the UI

## 🏗 Project Structure
lib/
├── models/ # Data models
├── services/ # Auth, local storage, sync logic
├── screens/ # UI screens
└── main.dart # App entry point

## 🚀 Platforms
The application is designed as a mobile-first Flutter app.  
Due to platform limitations of offline databases on web, the project focuses on mobile/desktop architecture.

## 🧪 Testing
The app logic was tested locally. The focus of the project is on architecture and offline data handling rather than platform-specific tooling.

## 📌 Notes
This repository focuses on demonstrating offline-first design and clean Flutter architecture. UI styling and advanced error handling were kept minimal for clarity.
