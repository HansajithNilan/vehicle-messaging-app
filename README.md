# My Drive

My Drive is a cross-platform vehicle messaging application built with Flutter. It enables drivers to contact one another using a vehicle registration number, making it easier to communicate about blocked access, vehicle issues, parking, or expected return times without exchanging phone numbers.

## Project Overview

The application provides a simple onboarding experience, securely authenticates users with Firebase, stores vehicle profiles in Cloud Firestore, and offers quick, polite message templates for common situations between drivers.

## App Screenshots

<table>
  <tr>
    <td align="center"><strong>Welcome</strong></td>
    <td align="center"><strong>Sign-up Options</strong></td>
    <td align="center"><strong>Registration</strong></td>
  </tr>
  <tr>
    <td><img src="screenshots/IMG_6473.PNG" alt="My Drive welcome screen" width="260"></td>
    <td><img src="screenshots/IMG_6474.PNG" alt="My Drive sign-up options" width="260"></td>
    <td><img src="screenshots/IMG_6475.PNG" alt="Vehicle registration entry screen" width="260"></td>
  </tr>
  <tr>
    <td align="center"><strong>Vehicle Confirmation</strong></td>
    <td align="center"><strong>Getting Started</strong></td>
    <td align="center"><strong>Home</strong></td>
  </tr>
  <tr>
    <td><img src="screenshots/IMG_6476.PNG" alt="Vehicle details confirmation screen" width="260"></td>
    <td><img src="screenshots/IMG_6477.PNG" alt="My Drive getting started screen" width="260"></td>
    <td><img src="screenshots/IMG_6478.PNG" alt="My Drive home screen" width="260"></td>
  </tr>
  <tr>
    <td align="center"><strong>Messages</strong></td>
    <td></td>
    <td></td>
  </tr>
  <tr>
    <td><img src="screenshots/IMG_6479.PNG" alt="My Drive messages screen" width="260"></td>
    <td></td>
    <td></td>
  </tr>
</table>

## Features

- Email and password authentication
- Google and Apple sign-in
- Vehicle registration onboarding and confirmation
- User and vehicle profiles stored in Cloud Firestore
- Vehicle lookup interface using registration numbers
- Quick-message templates for common driving and parking situations
- Custom message composition
- Message inbox with unread indicators
- Conversation detail screen with suggested replies
- Persistent authentication and onboarding state
- Responsive navigation for home, messages, and profile sections
- Custom application icons and branded UI assets

## Technologies Used

- **Flutter** — cross-platform user interface
- **Dart** — application development language
- **Firebase Authentication** — email and social authentication
- **Cloud Firestore** — user and vehicle profile storage
- **Google Sign-In** — Google authentication
- **Apple Sign-In** — Apple authentication through Firebase
- **Flutter Test** — widget and screen testing

## Project Structure

```text
lib/
├── main.dart                         # Application entry point
├── modules/messages/screens/         # Inbox and conversation screens
├── screens/                          # Authentication, onboarding, and home screens
├── services/                         # Authentication and profile services
├── theme/                            # Shared colours and visual styles
└── widgets/                          # Reusable UI components

assets/                               # Icons and image assets
test/                                 # Widget and screen tests
```

## Getting Started

### Prerequisites

Before running the project, install:

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- Dart SDK, included with Flutter
- Android Studio or Xcode for mobile development
- A configured Firebase project

Confirm that Flutter is set up correctly:

```bash
flutter doctor
```

### Installation

1. Clone the repository:

   ```bash
   git clone <repository-url>
   cd vehicle-messaging-app
   ```

2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Configure Firebase for the platforms you intend to run. Add the required Firebase configuration files and enable the following services in the Firebase console:

   - Email/password authentication
   - Google authentication
   - Apple authentication, if required
   - Cloud Firestore

4. Run the application:

   ```bash
   flutter run
   ```

## Running Tests

Run the complete test suite with:

```bash
flutter test
```

## Supported Platforms

The project includes Flutter platform targets for:

- Android
- iOS
- Web
- macOS
- Windows
- Linux

Firebase and social authentication may require additional platform-specific configuration before deployment.

## Current Development Status

My Drive is currently under active development. Authentication and vehicle-profile persistence are integrated with Firebase. The inbox and conversation experience currently uses prototype data and requires a production messaging backend for real-time communication between users.

## Roadmap

- Real-time driver-to-driver messaging
- Registration-number lookup backed by a secure service
- Push notifications
- User profile management
- Message reporting and blocking tools
- Improved validation, privacy controls, and moderation
- End-to-end and integration testing

## Security and Privacy

Do not commit private Firebase credentials, signing keys, service-account files, or environment secrets. Production deployments should use strict Firestore security rules and disclose how registration numbers and user data are collected, stored, and processed.

## Developer

Developed by **Nilan Hansajith**, Full-Stack Web & Mobile App Developer.

## License

This repository does not currently specify a license. Add a `LICENSE` file before distributing or accepting external contributions.
