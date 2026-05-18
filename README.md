# FindIt AAU 🎒🔍

A simple lost and found mobile application built for Addis Ababa University students using Flutter.

---

## About the Project

I built **FindIt AAU** to help AAU students easily report and find lost or found items around campus. Students can post items they lost or found, browse existing posts, search for specific items, and manage item information in a simple and clean interface.

This project was mainly created to practice Flutter development, state management, API integration, and CRUD operations while solving a real campus-related problem.

---

## Features

- View all lost and found items
- Add new lost/found item posts
- Edit existing posts
- Delete posts
- Search items by title, category, or location
- Filter items by status or category
- Pull-to-refresh support
- Error handling with retry option
- Snackbar feedback messages
- Responsive UI for different screen sizes

---

## Technologies Used

- Flutter
- Provider (State Management)
- HTTP package
- MockAPI.io
- cached_network_image
- google_fonts
- intl

---

## Project Structure

```bash
lib/
├── models/
├── providers/
├── screens/
├── services/
├── utils/
├── widgets/
└── main.dart
```

### Main Folders

- `models/` → Contains data models
- `services/` → Handles API requests
- `providers/` → State management using Provider
- `screens/` → App screens/pages
- `widgets/` → Reusable UI components
- `utils/` → Theme and constants

---

## Getting Started

### Requirements

Before running the project, make sure you have:

- Flutter SDK installed
- Dart SDK installed
- VS Code or Android Studio with Flutter extension

---

## Installation

### 1. Clone the repository

```bash
git clone https://github.com/your-username/findit_aau.git
cd findit_aau
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure MockAPI

Open:

```bash
lib/services/api_service.dart
```

Replace the base URL with your MockAPI endpoint.

Example:

```dart
static const String _baseUrl =
    'https://your-mockapi-url.mockapi.io/api/v1';
```

---

### 4. Run the app

```bash
flutter run
```

---

## MockAPI Setup

1. Create a free account on MockAPI
2. Create a new project
3. Add a resource named `items`
4. Create the following fields:

| Field | Type |
|---|---|
| id | ObjectId |
| title | String |
| description | String |
| category | String |
| imageUrl | String |
| location | String |
| contactInfo | String |
| status | String |
| date | String |



## Screenshots

## Screenshots

![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20224835.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20224855.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225000.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225200.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225226.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225243.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225253.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225443.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225517.png)
![FindIt AAU Screenshot](assets/images/Screenshot%202026-05-18%20225528.png)




## Design Choices

For the UI, I used:

- Material 3 design
- Inter font from Google Fonts
- Green as the primary theme color
- Simple and clean card-based layout

---

## API Endpoints

```bash
GET    /items
POST   /items
PUT    /items/:id
DELETE /items/:id
```

---

## What I Learned

While building this project, I practiced:

- Flutter UI development
- State management with Provider
- REST API integration
- CRUD operations
- Error handling
- Form validation
- Reusable widget design
- Clean project structure


