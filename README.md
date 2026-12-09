# 🏛️ Egyptian Landmarks - Mobile Tourism Application

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge\&logo=flutter\&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge\&logo=dart\&logoColor=white)](https://dart.dev/)
[![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge\&logo=firebase\&logoColor=black)](https://firebase.google.com/)
[![REST API](https://img.shields.io/badge/REST_API-005571?style=for-the-badge\&logo=fastapi\&logoColor=white)](#)

> **Graduation Project | Grade: A+ 🏆**
>
> An intelligent cross-platform mobile application designed to enhance tourism in Egypt using AI, computer vision, dynamic maps, and interactive community features.

---

## 🎬 Application Demo Video

<p align="center">
  <a href="https://youtube.com/shorts/E9-rCRgU6Lo" target="_blank">
    <img src="Assets/Images/logo.jpeg" width="280" alt="Egyptian Landmarks App Demo"/>
    <br/>
    <strong>▶️ Watch Demo Video on YouTube</strong>
  </a>
</p>

---


## 🌟 Overview

**Egyptian Landmarks App** is a feature-packed mobile application designed to help users discover, explore, and navigate Egypt's rich historical and cultural heritage.

Built with **Flutter**, the application combines a modern user interface with AI-powered capabilities, including an interactive chatbot trained on custom Egyptian tourism data and image-based landmark recognition.

The app aims to make exploring Egypt's historical landmarks more accessible, informative, and engaging.

---

## ✨ Key Features

* 🤖 **AI-Powered Tour Guide & Chatbot:** An interactive chatbot trained on custom Egyptian tourism data to provide recommendations and historical information.
* 📷 **Image-Based Landmark Identification:** Identify monuments and landmarks using images captured or uploaded by users.
* 🗺️ **Interactive Maps & Navigation:** Explore landmarks geographically and discover nearby attractions.
* 🔍 **Advanced Search & Smart Filtering:** Find landmarks by category, city, popularity, or user rating.
* ⭐ **Ratings, Reviews & Community:** Share feedback, rate visited places, and explore user reviews.
* 🎨 **Dynamic Theme Support:** Switch between Light and Dark themes.
* 📱 **Responsive UI:** A user-friendly Flutter interface designed for different mobile screen sizes.
* 🏗️ **Clean Architecture:** Organized application layers and state management using Bloc/Cubit.

---

## 📱 App Screenshots & Visual Tour

Explore the application's main screens and features below.

### 🏠 Home & Discovery

<p align="center">
    <img src="Assets/Images/onBoarding.png" width="220" alt="Home and oBoarding Screen"/>
  <img src="Assets/Images/home.png" width="220" alt="Home and Discovery Screen"/>
</p>

<p align="center">
  <em>Discover Egyptian landmarks and explore featured destinations.</em>
</p>

---

### 🤖 AI-Powered Features

<p align="center">
  <img src="Assets/Images/recognition.png" width="220" alt="AI Landmark Recognition Screen"/>
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="Assets/Images/chatbot.png" width="220" alt="AI Tourism Chatbot Screen"/>
</p>

<p align="center">
  <em>Recognize historical landmarks and interact with the AI tourism assistant.</em>
</p>

---

### 🗺️ Interactive Maps & Landmark Details

<p align="center">
  <img src="Assets/Images/map.png" width="220" alt="Interactive Map and Navigation Screen"/>
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="Assets/Images/details.png" width="220" alt="Landmark Details and Reviews Screen"/>
</p>

<p align="center">
  <em>Explore landmark locations, discover destination details, and read reviews.</em>
</p>

---

### 🎨 Dark Mode & Settings

<p align="center">
  <img src="Assets/Images/theme.png" width="220" alt="Dark Mode and Settings Screen"/>
</p>

<p align="center">
  <em>Personalize the experience with theme and application settings.</em>
</p>

---

## 🛠️ Tech Stack & Architecture

| Technology             | Usage                                         |
| ---------------------- | --------------------------------------------- |
| **Flutter**            | Cross-platform mobile application development |
| **Dart**               | Main programming language                     |
| **Bloc / Cubit**       | State management                              |
| **RESTful APIs**       | Communication with backend services           |
| **Firebase**           | Cloud services and application data           |
| **AI & NLP**           | Tourism chatbot and intelligent assistance    |
| **Computer Vision**    | Image-based landmark recognition              |
| **Maps Integration**   | Landmark locations and navigation             |
| **Local Storage**      | Saving relevant preferences and local data    |

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK
* Dart SDK
* Android Studio or Visual Studio Code
* An Android emulator or physical device

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/AbdullahMohammedAtta/EgyptLandMarks
```

**2. Navigate to the project directory**

```bash
cd EgyptLandMarks
```

**3. Install dependencies**

```bash
flutter pub get
```

**4. Run the application**

```bash
flutter run
```

> Configure any required API keys, Firebase settings, and backend services before running the application.

### Running on the bundled sample data

The app ships with sample data in `Assets/sample/sample_data.json` (8 landmarks, their details, cities, tags and reviews), so every screen shows content even with no backend running. This is the default, because the old backend at `landmarks-proejct.onrender.com` is no longer up.

To talk to a live backend instead:

```bash
flutter run --dart-define=USE_LIVE_BACKEND=true
```

How it works: `lib/serves/sample_data.dart` loads the bundled JSON, and `lib/serves/dio.dart` uses it when `USE_LIVE_BACKEND` is not set. In live mode the app calls the API normally, and if a request fails or times out (10 s connect, 15 s receive) it falls back to the same sample data so the UI still renders. The API base URL is written out in each request in `lib/serves/dio.dart`, so pointing the app at a new backend means changing those URLs there.

The AI tour guide (chat and photo recognition) needs the live model server, so on sample data it replies with a short notice instead of an answer.

---

## 👨‍💻 Author & Contact

**Abdullah Mohamed Atta**

* 💼 LinkedIn: [Abdullah Mohamed Atta](https://www.linkedin.com/in/abdullah-mohamed-33359a229/)
* 💻 GitHub: [AbdullahMohammedAtta](https://github.com/AbdullahMohammedAtta)

---


<p align="center">
  <strong>🇪🇬 Built with Flutter to showcase the beauty and history of Egypt.</strong>
</p>
