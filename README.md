# Egypt Landmarks (Ankh Advisor)

Discover Egyptian landmarks, identify them from a photo, and ask an AI tour guide about them.

**Demo video:** https://youtube.com/shorts/E9-rCRgU6Lo

<p align="center">
  <img src="Assets/Images/home.png" width="190" alt="Home screen" />
  <img src="Assets/Images/recognition.png" width="190" alt="Landmark recognition" />
  <img src="Assets/Images/chatbot.png" width="190" alt="AI tour guide" />
  <img src="Assets/Images/map.png" width="190" alt="Map" />
</p>

## Features

- Home screen with the newest landmarks and the most liked ones
- Landmark details page with a photo gallery, description and reviews
- AI tour guide chat: ask by text, or send a photo from the gallery or the camera
  and the backend identifies the landmark and answers about it
- Map view with landmark locations (flutter_map)
- Search and filters by city and tag
- Reviews and likes per user
- Login and register, with the session token kept on the device
- Onboarding on first launch, light and dark themes

## Tech stack

| Layer | What |
| --- | --- |
| App | Flutter, Dart 3 |
| State | flutter_bloc (Cubit) |
| Network | Dio, REST API |
| Maps | flutter_map |
| Media | image_picker, photo_view |
| Local | shared_preferences |
| Extras | flutter_tts, flutter_launcher_icons, flutter_native_splash |

Backend: a separate REST API at `https://landmarks-proejct.onrender.com/api/v1`.
The app also reads the AI model URL from `/api/v1/llm`. The backend is not in this repo.

## How to run

```bash
git clone https://github.com/AbdullahMohammedAtta/EgyptLandMarks
cd EgyptLandMarks
flutter pub get
flutter run
```

Keep an internet connection: the home screen and the chat both call the live backend.

## Notes

- The backend runs on a free Render instance, so the first request after a while can take a few seconds.
- This was my graduation project, grade A+.
