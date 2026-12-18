# 🏛️ Egyptian Landmarks - Mobile Tourism Application

[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge\&logo=flutter\&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge\&logo=dart\&logoColor=white)](https://dart.dev/)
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

Built with **Flutter**, the application connects to a Python AI backend that uses LangChain with GPT-4o and FAISS vector search for the chatbot, plus a TensorFlow CNN ensemble for image-based landmark recognition.

This repository is the **mobile client**. The API and the AI service it talks to are separate services, kept in the team's graduation project repository: [Egyptian-Landmarks-App-Graduation-Project](https://github.com/abdelrahman-mahmoud-youssef/Egyptian-Landmarks-App-Graduation-Project).

The app aims to make exploring Egypt's historical landmarks more accessible, informative, and engaging.

---

## ✨ Key Features

* 🤖 **AI-Powered Tour Guide & Chatbot:** A Python backend uses LangChain, GPT-4o, and FAISS vector search to provide recommendations and historical information.
* 📷 **Image-Based Landmark Identification:** A TensorFlow CNN ensemble identifies monuments and landmarks from images captured or uploaded by users.
* 🗺️ **Interactive Maps & Navigation:** Explore landmarks geographically and discover nearby attractions.
* 🔍 **Advanced Search & Smart Filtering:** Find landmarks by category, city, popularity, or user rating.
* ⭐ **Ratings, Reviews & Community:** Share feedback, rate visited places, and explore user reviews.
* 🔊 **Read-Aloud Landmark Details:** Listen to a landmark's description instead of reading it.
* 🎨 **Dynamic Theme Support:** Switch between Light and Dark themes.
* 📱 **Responsive UI:** A user-friendly Flutter interface designed for different mobile screen sizes.
* 🏗️ **Clean Architecture:** Organized application layers and state management using Bloc/Cubit.

---

## 🧩 The Full Project

The graduation project is made of four parts. Only the first one lives in this repository.

| Part | What it does | Where |
| --- | --- | --- |
| **Flutter app** | The mobile client: browsing, maps, reviews, the chatbot and photo recognition screens. | This repository |
| **landmarks-api** | NestJS REST API: JWT authentication, landmarks, cities, tags, reviews and likes, stored in MongoDB, with Swagger docs. | [Team repo](https://github.com/abdelrahman-mahmoud-youssef/Egyptian-Landmarks-App-Graduation-Project/tree/main/landmarks-api) |
| **ml-llm-api** | Python (Flask) AI service: the LangChain chatbot, the TensorFlow recognition models, question suggestions and the landmark class list. | [Team repo](https://github.com/abdelrahman-mahmoud-youssef/Egyptian-Landmarks-App-Graduation-Project/tree/main/ml-llm-api) |
| **admin-dashboard** | Web dashboard the team uses to manage landmark data. | Team repo (kept there as a submodule) |

---

## 🔗 How It Fits Together

```
Flutter app (this repository)
      │  REST over HTTPS, JSON + JWT
      ▼
landmarks-api  ·  NestJS  ·  https://landmarks-proejct.onrender.com/api/v1
      │  GET /llm returns the AI service URL
      ▼
ml-llm-api  ·  Flask + LangChain + TensorFlow
```

1. The app reads landmarks, cities, tags, reviews and likes from the NestJS API.
2. For anything AI, it first asks the API where the AI service is (`GET /api/v1/llm`), so the model server can be moved without shipping a new build.
3. A typed question goes to `POST /chat` with the landmark class and the question. An uploaded photo goes to `POST /predict` first, which returns the predicted class name, and the app then calls `POST /chat` for that class to get the description.

The chatbot's chain retrieves from a FAISS index of landmark texts and answers with GPT-4o. The recognition service runs an ensemble of Keras CNN models (DenseNet, Xception, ResNet, InceptionResNet, VGG16 and MobileNet), averages their predictions over the 53 landmark classes, and returns the winning class name.

### Endpoints the app calls

All of them are in `lib/serves/dio.dart`.

| Method | Endpoint | Used for |
| --- | --- | --- |
| POST | `/api/v1/auth/register`, `/api/v1/auth/login` | Sign up and sign in; login returns the token |
| GET | `/api/v1/landmarks?sort=createdAt` | Newest landmarks on the home screen |
| GET | `/api/v1/landmarks?sort=likes` | Recommended landmarks |
| GET | `/api/v1/landmarks?search=…`, `?cities=<id>`, `?tags=<id>` | Search and filters |
| GET | `/api/v1/landmarks/{id}` | Landmark details |
| GET | `/api/v1/cities`, `/api/v1/tags` | Filter lists |
| GET | `/api/v1/reviews/{landmarkId}` | Landmark reviews |
| POST | `/api/v1/reviews` | Posting a review |
| GET, PATCH | `/api/v1/likes` | Reading and toggling likes, sent with the user's token |
| GET | `/api/v1/llm` | The AI service base URL |
| POST | `{aiServiceUrl}/chat` | Chatbot replies (`class_name`, `user_question`) |
| POST | `{aiServiceUrl}/predict` | Photo recognition (multipart image) |
| GET | `{aiServiceUrl}/suggest`, `{aiServiceUrl}/classes` | Suggested questions and the landmark class list |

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
| **AI & NLP**           | LangChain, GPT-4o, and FAISS vector search in the Python chatbot backend |
| **Computer Vision**    | TensorFlow CNN ensemble for landmark recognition |
| **Backend services**   | NestJS + MongoDB REST API and a Flask AI service, in the team repo |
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

> Configure the required backend services before running the application.

### Running on the bundled sample data

The app ships with sample data in `Assets/sample/sample_data.json` (8 landmarks, their details, cities, tags and reviews), so every screen shows content even with no backend running. This is the default, because the old backend at `landmarks-proejct.onrender.com` is no longer up.

To talk to a live backend instead:

```bash
flutter run --dart-define=USE_LIVE_BACKEND=true
```

How it works: `lib/serves/sample_data.dart` loads the bundled JSON, and `lib/serves/dio.dart` uses it when `USE_LIVE_BACKEND` is not set. In live mode the app calls the API normally, and if a request fails or times out (10 s connect, 15 s receive) it falls back to the same sample data so the UI still renders. The API base URL is written out in each request in `lib/serves/dio.dart`, so pointing the app at a new backend means changing those URLs there.

The AI tour guide (chat and photo recognition) needs the live model server, so on sample data it replies with a short notice instead of an answer.

---

## 🙋 My Contribution

Inside the team, my part was the mobile app and the bridge between it and the backend:

* **The Flutter app end to end:** onboarding, sign up and sign in, home and discovery, landmark details with read-aloud narration, the interactive map, search and filtering, reviews and likes, the chatbot screen, the photo recognition screen, theming and local caching.
* **The API layer** in `lib/serves/dio.dart`: the calls to the NestJS API, the token used for reviews and likes, and the runtime lookup of the AI service URL.
* **The chatbot's structure and the idea behind it:** how a conversation starts, how a recognised landmark feeds the answer, and how suggested questions are presented.
* **The LangChain and model training work**, done together with the team.

The backend and model code is not in this repository. It lives in the [team repo](https://github.com/abdelrahman-mahmoud-youssef/Egyptian-Landmarks-App-Graduation-Project).

---

## 👥 Team & Credits

This app is one part of a team graduation project. The API, the AI service and the admin dashboard were built by the team and live in [Egyptian-Landmarks-App-Graduation-Project](https://github.com/abdelrahman-mahmoud-youssef/Egyptian-Landmarks-App-Graduation-Project), maintained by Abdelrahman Mahmoud Youssef. Credit for the landmark dataset, the recognition models and the AI service goes to the team.

---

## 👨‍💻 Author & Contact

**Abdullah Mohamed Atta**

* 💼 LinkedIn: [Abdullah Mohamed Atta](https://www.linkedin.com/in/abdullah-mohamed-33359a229/)
* 💻 GitHub: [AbdullahMohammedAtta](https://github.com/AbdullahMohammedAtta)

---

<p align="center">
  <strong>🇪🇬 Built with Flutter to showcase the beauty and history of Egypt.</strong>
</p>
