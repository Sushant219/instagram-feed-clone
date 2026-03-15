# 📱 Instagram Feed UI Clone (Flutter)

This project is a pixel-focused replication of the **current Instagram Home Feed UI** built using Flutter.

The goal of this assignment was to demonstrate strong attention to visual detail, smooth gesture handling, clean architectural patterns, and performance-aware UI design.

---

## ✨ Features Implemented

### 🎨 UI Replication
- Custom Instagram-style top bar
- Stories horizontal tray
- Feed list with post cards
- Rounded media layout
- Smooth horizontal image carousel
- Animated dot page indicator

### 🤏 Advanced Interactions
- Double-tap like animation on media
- Stateful Like and Save toggle
- Custom Snackbar for unimplemented actions
- Pinch-to-Zoom overlay interaction
    - Image scales above UI
    - Background fades while zooming
    - Smooth animation back on release

### ⏳ Loading & Pagination
- Mock data repository with **1.5 second latency simulation**
- Shimmer skeleton loading for initial feed load
- Infinite scrolling with lazy pagination
- Seamless post append without scroll jump

### ⚡ Performance Considerations
- Cached network images for memory & disk optimization
- Scroll physics tuned for smooth experience
- Post widgets optimized with keep-alive behaviour
- Lazy loading trigger near list end

### 🛡 Edge Case Handling
- Network image failure fallback UI
- Gesture conflict handling (swipe vs zoom vs tap)
- Snackbar feedback for unsupported features

---

## 🧠 Architecture

The app follows a **clean separation of concerns**:

### Data Layer
- `PostModel` represents feed data
- `PostRepository` simulates API calls and pagination

### State Management
- **BLoC pattern** used to manage feed state
- Handles:
    - initial loading
    - pagination
    - like/save toggles
    - loading indicators

### Presentation Layer
- Modular widgets for feed components
- Reusable shimmer and interaction widgets
- Zoomable image interaction implemented using custom gesture handling

This architecture keeps the UI independent from data sources and improves scalability and maintainability.

---

## ▶️ How to Run

1. Clone the repository
   https://github.com/Sushant219/instagram-feed-clone

2. Install dependencies

3. Run the app



---

## 🎥 Demo

[Watch Demo](https://drive.google.com/file/d/1Dscf9uSN3ed_55h1MBWK3cPZqsDDuCGO/view?usp=drive_link)

The demo recording demonstrates:

- Initial shimmer loading state
- Smooth infinite scrolling pagination
- Pinch-to-Zoom interaction
- Double-tap like animation
- Save toggle interaction

---

## 📌 Notes

This implementation prioritizes **quality over quantity**.  
The focus is on gesture polish, smooth scrolling behaviour, and visual fidelity rather than building multiple screens.

---

## 🚀 Future Improvements

- Disable feed scroll during zoom interaction
- Like count and post metadata UI
- Real API integration
- Story viewer screen
- Full navigation structure

---
