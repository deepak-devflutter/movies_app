# 🎬 Movies

> **A beautiful, cross-platform movie discovery app powered by TMDB**

Discover trending movies, search your favorites, and bookmark what you love—all with stunning UI and offline-first capabilities.

---

## ✨ Features

🎥 **Discover Movies** - Browse trending and now playing movies  
🔍 **Smart Search** - Find any movie with real-time debounced search  
🔖 **Bookmarks** - Save your favorites for offline viewing  
📱 **Fully Responsive** - Perfect on mobile, tablet, and desktop  
⚡ **Lightning Fast** - Offline-first with smart caching  
🌐 **Cross-Platform** - Works on Web, Android, and iOS  

---

## 🚀 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| 🌐 **Web** | ✅ Production Ready | Optimized for all browsers |
| 🤖 **Android** | ✅ Production Ready | Material Design 3 |
| 🍎 **iOS** | ✅ Production Ready | Cupertino widgets |
| 💻 **Desktop** | ⏳ Coming Soon | Windows, macOS, Linux |



## 🛠️ Tech Stack

**Framework:** Flutter 3.0+  
**State Management:** BLoC Pattern  
**Architecture:** Clean Architecture (Domain/Data/Presentation)  
**API:** TMDB (The Movie Database)  
**Local Storage:** Hive  
**Networking:** Dio + Retrofit  
**Dependency Injection:** GetIt  

---

## 🎯 Architecture

```
📦 Movies App
├── 🎨 Presentation Layer (UI + BLoC)
├── 💼 Domain Layer (Business Logic)
└── 🗄️ Data Layer (API + Local DB)
```

**Offline-First Strategy:**
1. Load cached data instantly
2. Fetch fresh data from API in background
3. Update UI when new data arrives
4. Works perfectly offline with cached content

---

## 🚀 Quick Start

### Prerequisites
- Flutter SDK ≥3.0.0
- TMDB API Key ([Get free here](https://www.themoviedb.org/settings/api))

### Installation

```bash
# Clone the repository
git clone https://github.com/deepak-devflutter/movies_app.git
cd movies

# Install dependencies
flutter pub get

# Add your TMDB API key
# Edit: lib/core/constants/api_constants.dart
# Replace: YOUR_TMDB_API_KEY_HERE

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run on your platform
flutter run -d chrome       # Web
flutter run -d android      # Android
flutter run -d ios          # iOS
```

---

## 🌐 Build for Production

### Web
```bash
flutter build web --release --web-renderer canvaskit
```

### Android
```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

---

## 🎨 Key Features Explained

### 🏠 Home Screen
- **Trending Movies** - Hottest movies of the day
- **Now Playing** - Currently in theaters
- **Pull to Refresh** - Get latest updates
- **Offline Banner** - Know when you're viewing cached data

### 🔍 Search
- **Real-time Search** - Results as you type (500ms debounce)
- **No Search Button** - Just start typing!
- **Cached Results** - Previous searches load instantly
- **Empty States** - Beautiful placeholders

### 📝 Movie Details
- **Full Information** - Rating, runtime, genres, overview
- **High-Quality Images** - Backdrop and poster images
- **Bookmark Toggle** - Save/unsave with one tap
- **Share** - Share movies with friends
- **Deep Linking** - Direct links to any movie

### 🔖 Bookmarks
- **100% Offline** - Works without internet
- **Persistent** - Saved forever in local database
- **Quick Access** - All your favorites in one place
- **Grid Layout** - Beautiful responsive grid

---

## 🎯 Performance

- ⚡ **First Load**: < 2 seconds
- 💾 **Cached Load**: < 500ms
- 🔍 **Search Debounce**: 500ms
- 🖼️ **Image Loading**: Progressive with placeholders

---

## 📦 Project Structure

```
lib/
├── core/           # Constants, themes, utilities
├── domain/         # Business logic & entities
├── data/           # API & local database
└── presentation/   # UI & BLoC
```

---

## 🔐 API Configuration

1. Get your free API key from [TMDB](https://www.themoviedb.org/settings/api)
2. Open `lib/core/constants/api_constants.dart`
3. Replace:
   ```dart
   static const String apiKey = 'YOUR_API_KEY';
   static const String accessToken = 'YOUR_ACCESS_TOKEN';
   ```

---

## 🤝 Contributing

Contributions are welcome! Feel free to:
- 🐛 Report bugs
- 💡 Suggest features
- 🔧 Submit pull requests

---

## 🙏 Acknowledgments

- **TMDB** for providing the free movie database API
- **Flutter** team for the amazing framework
- **Community** for open-source packages

---

## 📧 Contact

**Developer:** Deepak Singh  
**Email:** deepak.devflutter@gmail.com  


---

<div align="center">
  <p>Made with ❤️ using Flutter & Dart</p>
  <!-- <p>⭐ Star this repo if you found it helpful!</p> -->
</div>

---

**Happy Movie Browsing! 🍿**
