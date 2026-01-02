# NODE 🚀  
**A Campus Community & Resource Exchange App**

NODE is a mobile application built for college campuses to connect **juniors, seniors, and faculty** in one structured platform.  
It combines a **community discussion feed** with a **peer‑to‑peer campus marketplace**, designed specifically for local college use.

---

## 🧠 Problem Statement
In most colleges, information and resources are scattered across:
- WhatsApp groups
- Google Drive links
- Informal senior contacts

This leads to:
- Missed opportunities
- Lost study materials
- No structured way to interact with seniors or faculty

---

## 💡 Solution
NODE acts as a **central campus network**, where every student and faculty member is a *node*.

The app provides:
- A structured discussion feed (like Reddit, but campus‑only)
- A safe, offline campus marketplace
- Easy sharing of academic resources
- Verified, role‑based access (junior / senior / faculty)

---

## ✨ Core Features (MVP)

### 🔐 Authentication
- Firebase Authentication
- Campus‑verified users only

### 🗣️ Community Feed
- Post questions or announcements
- Seniors and faculty can reply
- Academic discussions only (moderated)

### 🛒 Campus Marketplace
- Seniors can list items:
  - Books
  - Lab coats
  - Tools
  - Bags / uniforms
- No online payments
- Offline, in‑campus transactions only

### 📂 Resource Sharing
- Previous year question papers (PYQs)
- Assignments & practical files
- Hackathon and form links

---

## 🧪 Tech Stack
- **Frontend:** Flutter (Android & iOS)
- **Backend:** Firebase
  - Firebase Auth
  - Cloud Firestore
- **Architecture:** Modular screen‑based structure

---

## 📱 Platforms Supported
- ✅ Android
- ✅ iOS (Not available for this platform 🥲)
- ❌ Web (not required for this MVP)

---

## 🏗️ Project Structure
```bash
lib/ 
  ├── main.dart 
  ├── screens/                
      ├── auth_screen.dart │   
      ├── home_screen.dart │   
      ├── feed_screen.dart │   
      └── marketplace_screen.dart 
      └── services/ 
      └── firebase_service.dart
```
---

## 🚀 How to Run the Project

1. Clone the repository
```bash
git clone https://github.com/your-username/node-app.git
```
2. Open the project in Android Studio
3. Run Pub get
Open pubspec.yaml
Click Pub get
4. Select an Android Emulator or Physical Device
5. Click Run ▶️

---

🔮 Future Scope

1. Contribution badges for active seniors
2. Alumni onboarding
3. Interview booking with seniors/faculty
4. Admin analytics dashboard
5. Push notifications



---

🎯 TechSprint Context

  This project was built as an MVP for a local college hackathon, focusing on:
  Real campus problems
  Feasible implementation
  Beginner‑friendly tech stack

---

👥 Team

Team Name: Team!
Built with ❤️ for campus communities


---

📜 License

This project is for educational and hackathon purposes.
