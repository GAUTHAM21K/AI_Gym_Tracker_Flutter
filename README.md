# GymTracker

A comprehensive Flutter-based fitness tracking application that helps users log workouts, track progress, and receive AI-powered coaching feedback. Designed with offline-first architecture using local storage and enhanced with AI capabilities for personalized workout analysis.

## 📱 Overview

GymTracker is a mobile fitness companion app built with Flutter that enables users to:

- Track workout sessions with detailed exercise logs
- Monitor progress through intuitive dashboards and heatmaps
- Receive AI-powered personalized fitness feedback based on their performance
- Browse an extensive exercise database with customization options
- Manage user profiles with fitness goals and focus areas
- Visualize activity patterns and performance metrics

## 🎯 Key Features

### Workout Logging

- **Live Workout Sessions**: Real-time tracking of exercises during workouts
- **Exercise Database**: Pre-loaded database with 100+ exercises across multiple muscle groups
- **Custom Exercises**: Add custom exercises tailored to your training regimen
- **Set Tracking**: Log sets, reps, weights, and notes for each exercise
- **Exercise Search**: Quick search to find exercises by name or muscle group

### User & Profile Management

- **User Profiles**: Create and manage fitness profiles with personal stats
- **Fitness Goals**: Set fitness objectives (strength, muscle gain, weight loss, etc.)
- **Experience Levels**: Track training experience from beginner to advanced
- **Focus Areas**: Define specific muscle groups or training areas to focus on
- **Profile Picture**: Upload and manage profile images

### Analytics & Progress Tracking

- **Dashboard**: Visual overview of recent workouts and performance metrics
- **Heatmap Calendar**: Activity visualization showing workout frequency patterns
- **Progress Charts**: FL Charts integration for detailed performance graphs
- **Workout History**: Complete log of all past workouts with timestamps and notes
- **Results Screen**: Detailed breakdown of workout performance and progress

### AI-Powered Features

- **Workout Feedback**: AI coach provides personalized feedback on your workouts
- **Exercise Analysis**: Intelligent analysis of exercise form and performance
- **Performance Insights**: AI-generated recommendations for improvement
- **Smart Suggestions**: Based on your fitness goals and experience level

## 🏗️ Project Architecture

### Directory Structure

```
lib/
├── main.dart                 # Application entry point and router setup
├── constants/
│   ├── exercises.dart        # Pre-loaded exercise database with Riverpod
│   └── theme.dart            # Theme definitions and styling
├── model/
│   ├── user_model.dart       # UserProfile model with Hive storage
│   ├── workout_log_model.dart # WorkoutLog model with exercise tracking
│   ├── exercise_model.dart   # Exercise data model
│   ├── set_entery_model.dart # SetEntry model for individual set logs
│   └── *.g.dart              # Generated Hive adapters
├── provider/
│   ├── user_provider.dart         # User profile state management
│   ├── logs_provider.dart         # Workout logs state management
│   ├── exercise_provider.dart     # Exercise database state management
│   ├── active_workout_provider.dart # Current workout session state
│   ├── activity_data_provider.dart  # Activity calendar state
│   └── ai_provider.dart            # AI feedback state management
├── repository/
│   ├── dio_services.dart     # OpenRouter API integration for AI
│   └── workout_repository.dart # Data persistence and retrieval
├── screens/
│   ├── main_screen.dart           # Bottom navigation hub
│   ├── dashboard_screen.dart      # Workout overview and stats
│   ├── add_exercise_screen.dart   # Add/log exercises during workout
│   ├── profile_screen.dart        # User profile view
│   ├── edit_profile_screen.dart   # Edit user information
│   ├── ai_screen.dart             # AI feedback review
│   ├── live_workout_screen.dart   # Active workout session
│   ├── search_screen.dart         # Exercise search interface
│   ├── focus_area_screen.dart     # Select training focus areas
│   ├── results_screen.dart        # Detailed performance results
│   └── about_screen.dart          # App information
└── widgets/
    ├── navbar_widget.dart         # Bottom navigation bar
    ├── exercise_graph_list_widget.dart # Exercise performance graphs
    └── [other reusable components]
```

### State Management

The app uses **Flutter Riverpod** for reactive state management:

- `exercisesProvider`: Manages available exercises and custom exercises
- `userProvider`: Handles user profile data stored in Hive
- `workoutLogsProvider`: Manages workout history and logs
- `activeWorkoutProvider`: Tracks the currently active workout session
- `activityDataProvider`: Stores activity data for heatmap visualization
- `aiProvider`: Manages AI feedback responses

### Data Storage

**Local Storage (Hive):**

- `userProfileBox`: User profile information
- `workouts`: Complete workout history
- `active_session`: Current active workout data
- `exercises`: Custom exercise definitions
- `activityData`: Activity dates for heatmap

**Data Models:**

- `UserProfile`: Name, weight, height, fitness goals, experience level, focus areas
- `WorkoutLog`: Exercise ID, sets (reps & weight), date, notes
- `SetEntry`: Individual set with reps, weight, and metadata
- `Exercise`: Exercise name, muscle group, equipment type

## 🔧 Technology Stack

### Core Framework

- **Flutter**: UI framework (^3.10.1+)
- **Dart**: Programming language

### State Management & Navigation

- **flutter_riverpod**: ^2.5.1 - Reactive state management
- **provider**: ^6.1.5+1 - Additional state patterns
- **go_router**: ^17.0.1 - Type-safe routing

### Local Data Storage

- **hive**: ^2.2.3 - NoSQL database for local storage
- **hive_flutter**: ^1.1.0 - Flutter integration for Hive

### UI & Visualization

- **flutter_easyloading**: Loading dialogs and indicators
- **fl_chart**: ^5.x+ - Charts and graphs for analytics
- **flutter_map**: Map visualization
- **flutter_heatmap_calendar**: Activity heatmap calendar
- **flutter_svg**: SVG asset support
- **flutter_map_heatmap**: Heatmap overlays

### API & Networking

- **dio**: ^5.9.1 - HTTP client for API requests
- **flutter_dotenv**: ^6.0.0 - Environment variable management

### AI & ML Features

- **image_picker**: ^1.2.1 - Image selection from gallery

## 🚀 Getting Started

### Prerequisites

- Flutter SDK: ^3.10.1 or higher
- Dart SDK: Included with Flutter
- Git
- Android Studio / Xcode (for mobile development)

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd gymtracker
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate code**

   ```bash
   flutter pub run build_runner build
   ```

   For watching file changes during development:

   ```bash
   flutter pub run build_runner watch
   ```

4. **Set up environment**
   - Create a `.env` file in the project root
   - Add your OpenRouter API key:

   ```
   API_URL=Bearer YOUR_OPENROUTER_API_KEY
   ```

5. **Run the app**
   ```bash
   flutter run
   ```
   Or for a specific device:
   ```bash
   flutter run -d <device-id>
   ```

## 📋 Project Configuration Files

- **pubspec.yaml**: Project dependencies and configuration
- **analysis_options.yaml**: Dart linter rules
- **.env**: Environment variables (API keys) - not committed to version control
- **android/**: Android-specific configuration
- **ios/**: iOS-specific configuration
- **web/**: Web platform configuration
- **windows/**, **macos/**, **linux/**: Desktop platform configurations

## 🎨 Theming

The app includes multiple theme palettes:

- **Midnight**: Dark theme with neon lime accents (default)
- **Volt**: Light theme with neon green accents
- **Oasis**: Light theme with calm green accents

Themes are defined in [lib/constants/theme.dart](lib/constants/theme.dart) and can be extended with new color schemes.

## 🤖 AI Features

### OpenRouter Integration

The app integrates with **OpenRouter API** using Google's Gemini 2.0 Flash model to provide:

- Personalized workout feedback
- Performance analysis
- Exercise form suggestions
- Training recommendations

**API Details:**

- Base URL: `https://openrouter.ai/api/v1`
- Model: `google/gemini-2.0-flash-001`
- Authentication: Bearer token via `.env`

## 📊 Exercise Database

The app includes a comprehensive pre-loaded exercise database with exercises categorized by muscle group:

- Chest exercises (bench press, flyes, dips, etc.)
- Back exercises (rows, pull-ups, lat pulldowns, etc.)
- Shoulders (overhead press, lateral raises, etc.)
- Biceps & Triceps (curls, extensions, etc.)
- Forearms (wrist curls, etc.)
- Quadriceps (squats, leg press, leg extensions)
- Hamstrings & Glutes (deadlifts, leg curls, hip thrusts)
- Core/Abs (crunches, planks, etc.)
- Cardio (treadmill, cycling, rowing, etc.)

Each exercise includes:

- Unique ID
- Exercise name
- Target muscle group
- Equipment type (when applicable)

Users can also add custom exercises specific to their training style.

## 🔐 Security & Privacy

- All user data is stored locally on device using Hive
- No data synchronization to cloud servers by default
- API keys are managed via environment variables (`.env` file)
- `.env` file should never be committed to version control

## 🐛 Debugging

### Enable Debugging Output

- Uncomment print statements in [lib/repository/dio_services.dart](lib/repository/dio_services.dart)
- Use Flutter DevTools: `flutter pub global activate devtools` then `devtools`

### Common Issues

**Hive Box Not Initialized:**

- Ensure all `Hive.registerAdapter()` calls are made before opening boxes
- Check that `Hive.initFlutter()` is called in `main()`

**Build Runner Generation Issues:**

- Run `flutter pub run build_runner clean` to clear cache
- Then run `flutter pub run build_runner build` again

**API Errors:**

- Verify `.env` file exists and contains valid API key
- Check OpenRouter account has sufficient credits
- Review API response in console for detailed error messages

## 📞 Support & Contribution

For issues, feature requests, or contributions:

1. Check existing documentation
2. Test with the latest Flutter version
3. Provide detailed reproduction steps for bugs
4. Follow Dart code style guidelines

## 📄 License

This project is private and not for public distribution. All rights reserved.

## 🏃 Quick Start Commands

```bash
# Get dependencies
flutter pub get

# Generate code
flutter pub run build_runner build

# Run app in debug mode
flutter run

# Run on specific device
flutter run -d <device-id>

# Build APK for Android
flutter build apk --release

# Build for iOS
flutter build ios --release

# Build for Web
flutter build web

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
dart format lib/

# Clean build
flutter clean
dart pub get
```

## 📚 Additional Resources

- [Flutter Documentation](https://docs.flutter.dev)
- [Riverpod Documentation](https://riverpod.dev)
- [Hive Database](https://docs.hivedb.dev)
- [OpenRouter API](https://openrouter.ai)
- [Go Router](https://pub.dev/packages/go_router)
- [Google ML Kit](https://developers.google.com/ml-kit)

---

**Last Updated**: 2024
**Version**: 1.0.0
**Status**: Active Development
