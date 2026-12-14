# Study Sprint (`newsprint`)

**Study Sprint** is a cross-platform mobile application built with **Flutter** and **Firebase** to help students manage subjects, track assignments, follow weekly timetables, receive study reminders, and customize their app theme.

## Features
* **Onboarding & Authentication:** Splash screen, onboarding screens, and account sign-up/login/logout powered by **Firebase Authentication**.
* **Theme & Profile Management:** Switch between Light and Dark themes using **Provider** state management and update student profile data.
* **Subjects, Assignments & Timetable:** Create and manage subjects, assignments, and weekly class/study schedules synced with **Cloud Firestore**.
* **Notifications & Sync:** Handle study reminders and network/sync behavior cleanly.

## Tech Stack
* **Mobile Framework:** Flutter (Dart)
* **State Management:** Provider
* **Backend & Database:** Firebase Authentication, Cloud Firestore
* **SQE & Sprint Management:** Jira (Scrum Sprints, User Stories, Test Cases, and Bug Tracking)

## Project Structure
* `newsprint/` — Main Flutter application source code (`lib/`, `pubspec.yaml`, and platform folders).

## Running the Project Locally
1. Navigate to the app folder:
   ```bash
   cd newsprint
