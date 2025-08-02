# 🧘‍♀️ Smart Yoga Session App

A Flutter-based mobile app that guides users through a synchronized yoga session using pose metadata (images, audio, duration) from a JSON file — simulating the experience of our smart yoga mat platform.

---
## 📲 Download the App
📦 **[Download APK – v1.0.0](https://github.com/SwarupFutane/modular_yogasession_app/releases/download/v1.0.0/app-release.zip)**

## 🎥 Demo Video
▶️ [Watch Demo on YouTube](https://drive.google.com/file/d/1CSoT5yLofBhPhTUATjfZVHneU0869Hgz/view?usp=sharing)

## 📱 Features

- 🔄 Dynamic rendering from JSON (pose name, image, audio, duration)
- 🖼️ Shows pose image
- 🔊 Plays synchronized audio per pose
- ⏱️ Transitions to the next pose after specified duration
- 🎯 Syncs image and audio precisely
- 🧩 Modular structure — easy to plug in new poses by just updating JSON/images/audio

---

## 💡 Bonus Features (Optional Enhancements)

- ⏯️ Play/Pause/Resume controls
- 🕓 Timer & progress bar 


## 📷 Screenshots 
<img src="screenshots/s1.png" width="300"/>
<img src="screenshots/s2.png" width="300"/>
<img src="screenshots/s3.png" width="300"/>
<img src="screenshots/s4.png" width="300"/>

## 🚀 Getting Started

### Prerequisites
- Flutter SDK
- Android Studio or VS Code
- Device/emulator to run the app

### Installation

```bash
git clone https://github.com/SwarupFutane/modular_yogasession_app.git
cd smart-yoga-app
flutter pub get
flutter run