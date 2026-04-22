# Football Draft Builder

A full-stack project featuring a Java Spring Boot backend and a Flutter mobile application, allowing users to build, manage, and view football (soccer) team drafts dynamically.

## 🏆 App Overview & Features

The **Football Draft Builder** is a mobile platform designed for football (soccer) enthusiasts to conceptually draft players into personalized teams and manage them. 

### What it Does:
- **Player Management:** Browse, view, and manage a database of professional football players.
- **Draft & Assign:** Create custom teams and actively assign players to them, designating who acts as a 'Starter' vs. who is on the 'Bench'.
- **Team Ratings & Playstyles:** Define custom playstyles for your teams (e.g., Tiki-Taka, Counter Attack) and automatically track/calculate the overall team ratings based on the drafted players.
- **Real-Time Synchronization:** Any changes made to the drafts or player pools are instantly synchronized out to clients using WebSockets, ensuring seamless data updates without manual refreshing.
- **Offline Capability:** Using a local database (`Drift`), the Flutter frontend can maintain operations locally, synchronizing with the central PostgreSQL database smoothly.

## Project Structure

This repository contains two main components:
- `backend`: A RESTful Java Spring Boot application that manages the core data, database connections, and WebSocket real-time updates.
- `ServerFootballDraftBuilder`: A Flutter mobile frontend that communicates with the backend, allowing users to draft teams and players via a clean UI.


---

## ⚙️ Backend (Spring Boot + PostgreSQL)

The backend provides all the necessary APIs and real-time WebSocket connections to support managing players and drafts.

### Technologies Used
- Java 17
- Spring Boot 3
- Spring Data JPA
- PostgreSQL & H2
- WebSockets

### Prerequisites
- Java 17 installed.
- Maven installed.
- PostgreSQL server running locally on port `5432`.
- A database created in Postgres named `draftdb`.
- Postgres Username: `postgres`
- Postgres Password: `Serdi2005` (configured in `application.properties`).

### How to Run
1. Navigate to the `backend` folder via terminal:
   ```bash
   cd backend
   ```
2. Run the application using Maven:
   ```bash
   mvn spring-boot:run
   ```
3. The server will start locally on `http://localhost:8080`.

---

## 📱 Frontend (Flutter app - ServerFootballDraftBuilder)

The frontend is a Flutter mobile application designed to connect to the active backend. It features offline caching, API synchronization, and real-time updates.

### Technologies Used
- Flutter & Dart
- HTTP package (for REST API calls)
- WebSockets (for real-time events)
- Drift (for local database caching/offline support)

### Prerequisites
- Flutter SDK installed.
- Android Studio or VS Code set up for Flutter development.
- An Android Emulator or physical device.
- Ensure your backend is actively running, as the app connects to it on startup!

### How to Run
1. Navigate to the `ServerFootballDraftBuilder` folder via terminal:
   ```bash
   cd ServerFootballDraftBuilder
   ```
2. Fetch the Flutter dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application (ensure an emulator is booted):
   ```bash
   flutter run
   ```
   *Alternatively, open the folder in Android Studio and press the Play button.*

### Important Networking Note
By default, the Flutter Android emulator accesses the localhost backend via `http://10.0.2.2:8080`. This configuration is inside `lib/data/api_service.dart`. If you are running on a physical Android device, you may need to use `adb reverse tcp:8080 tcp:8080` in your terminal to successfully test it.
