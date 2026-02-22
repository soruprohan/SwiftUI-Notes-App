# FirebaseLab - iOS Notes Application

FirebaseLab is a SwiftUI-based iOS Notes application integrated with
Firebase Authentication and Cloud Firestore. The app allows users to
register, log in, create notes, delete notes, and securely store data in
Firestore under their user account.

------------------------------------------------------------------------

## Features

-   Email and Password Authentication
-   User-specific data storage
-   Add notes
-   Delete notes
-   Real-time Firestore updates
-   MVVM architecture
-   Secure Firebase integration

------------------------------------------------------------------------

## Technologies Used

-   SwiftUI
-   Firebase Authentication
-   Cloud Firestore
-   MVVM Design Pattern
-   iOS Simulator

------------------------------------------------------------------------

## Application Screens

### 1. Login Screen

![Login Screen](screenshots/login_page.png)

------------------------------------------------------------------------


### 2. Notes Screen with Sign Out

![Sign Out Screen](screenshots/notes_page.png)

------------------------------------------------------------------------

### 3. Firebase Authentication Console

![Firebase Authentication](screenshots/firebase_auth.png)

------------------------------------------------------------------------

### 4. Firestore Collection Structure

![Firestore Collection](screenshots/notes1.png)

------------------------------------------------------------------------

### 5. Firestore Document Structure

![Firestore Document](screenshots/notes2.png)

------------------------------------------------------------------------

## Firestore Database Structure

users (collection) └── userId (document) └── notes (subcollection) └──
noteId (document) ├── title: String └── content: String

Each authenticated user has a dedicated document containing a
subcollection of notes.

------------------------------------------------------------------------

## Project Structure

    FirebaseLab
    │
    ├── FirebaseLabApp.swift
    ├── ContentView.swift
    ├── AuthViewModel.swift
    ├── NoteViewModel.swift
    ├── AddNoteView.swift
    ├── GoogleService-Info.plist (ignored in Git)
    └── screenshots/

------------------------------------------------------------------------

## Installation

1.  Clone the repository:

```{=html}
<!-- -->
```
    git clone https://github.com/yourusername/FirebaseLab.git

2.  Open FirebaseLab.xcodeproj in Xcode.
3.  Add your own GoogleService-Info.plist file.
4.  Run the project on an iOS simulator.

------------------------------------------------------------------------

## Demo Video

Full application simulation video:

[Watch the Demo Video](https://youtu.be/C-fQuAuIqAk)

------------------------------------------------------------------------

## Author

Sorup Rohan\
Mobile Computing Lab\
Roll: 2107018
