# FoodLens AI

<p align="center">
  <img src="assets/icons/foreground.png" alt="FoodLens AI Logo" width="120" height="120">
</p>

<p align="center">
  <strong>AI-Powered Food Recognition & Recipe Discovery App with TensorFlow Lite and Generative AI</strong>
</p>

<p align="center">
  <a href="#-features">Features</a> ·
  <a href="#-tech-stack">Tech Stack</a> ·
  <a href="#-screenshots">Screenshots</a> ·
  <a href="#-architecture">Architecture</a> ·
  <a href="#-getting-started">Getting Started</a>
</p>

---

## About

**FoodLens AI** is a Flutter application that combines **Machine Learning** and **Generative AI** to identify food from images and provide personalized recipe recommendations. The app features real-time camera-based food recognition, on-device TensorFlow Lite inference, and AI-powered nutrition facts generation.

> This project is a submission for **[Belajar Penerapan Machine Learning untuk Flutter](https://www.dicoding.com/academies/758-belajar-penerapan-machine-learning-untuk-flutter)** course by Dicoding Indonesia. The course covers Machine Learning fundamentals, Smart Fundamentals, ML Kit, LiteRT (TensorFlow Lite), and Generative AI implementation in Flutter applications.

---

## Features

### Real-Time Food Recognition

- Live camera preview with real-time food classification
- On-device TensorFlow Lite model inference
- High-accuracy food detection with confidence scores
- Hardware acceleration (NNAPI for Android, Metal for iOS)

### Image Capture & Processing

- Capture food images directly from camera
- Gallery image support with cropping functionality
- Multiple camera image format handling (YUV420, NV21, BGRA8888, JPEG)
- Custom image preprocessing pipeline

### Recipe Discovery

- Automatic recipe search based on detected food
- Integration with TheMealDB API
- Beautiful recipe cards with category and origin tags
- Detailed recipe view with ingredients and instructions

### AI-Powered Nutrition Facts

- Generative AI integration using Google Gemini
- Automatic nutrition facts generation (calories, protein, carbs, fat, fiber)
- Structured JSON response for consistent data display

### Modern UI/UX

- Material Design 3 with custom color scheme
- Dark/Light theme support (automatic system detection)
- Smooth animations and Hero transitions
- Responsive and accessible design

---

## Tech Stack

### Core Framework

| Technology        | Purpose                               |
| ----------------- | ------------------------------------- |
| **Flutter 3.10+** | Cross-platform UI framework           |
| **Dart 3.x**      | Programming language with null safety |

### Machine Learning

| Package                          | Purpose                         |
| -------------------------------- | ------------------------------- |
| **tflite_flutter**               | TensorFlow Lite model inference |
| **firebase_ml_model_downloader** | Dynamic ML model downloading    |
| **firebase_core**                | Firebase initialization         |

### Generative AI

| Package                  | Purpose                      |
| ------------------------ | ---------------------------- |
| **google_generative_ai** | Google Gemini AI integration |

### Camera & Image Processing

| Package           | Purpose                           |
| ----------------- | --------------------------------- |
| **camera**        | Camera access and live preview    |
| **image**         | Image processing and manipulation |
| **image_cropper** | Image cropping functionality      |

### State Management

| Package      | Purpose                                       |
| ------------ | --------------------------------------------- |
| **provider** | Reactive state management with ChangeNotifier |

### Networking

| Package          | Purpose                   |
| ---------------- | ------------------------- |
| **http**         | RESTful API communication |
| **url_launcher** | Opening external URLs     |

---

## Architecture

This project follows a **feature-first folder structure** with clean separation of concerns:

```
lib/
|-- main.dart                    # App entry point with MultiProvider setup
|-- firebase_options.dart        # Firebase configuration
|
|-- controllers/                 # State management (ChangeNotifier)
|   |-- image_classification_controller.dart
|   |-- image_crop_controller.dart
|   |-- my_camera_controller.dart
|   |-- recipe_controller.dart
|   |-- content_generator_controller.dart
|   |-- detail_scroll_controller.dart
|
|-- services/                    # Business logic & external services
|   |-- image_classification_service.dart
|   |-- firebase_ml_service.dart
|   |-- isolate_inference.dart
|   |-- gemini_service.dart
|   |-- api_service.dart
|
|-- data/
|   |-- models/                  # Data models & DTOs
|   |   |-- recipe_model.dart
|   |   |-- nutrition_model.dart
|   |   |-- recipe_response.dart
|   |-- exceptions/              # Custom exception classes
|       |-- api_exception.dart
|       |-- app_exception.dart
|
|-- ui/                          # Screen widgets by feature
|   |-- home_screen.dart
|   |-- camera_screen.dart
|   |-- result_screen.dart
|   |-- recipe_detail_screen.dart
|
|-- widgets/                     # Reusable UI components
|   |-- recipe_card.dart
|   |-- nutrition_card.dart
|   |-- ingredient_item.dart
|   |-- instruction_step.dart
|   |-- analysis_preview.dart
|   |-- common_state_widget.dart
|
|-- utils/                       # Utility functions
|   |-- image_utils.dart
|
|-- static/                      # State classes & navigation
|   |-- navigation_route.dart
|   |-- nutrition_result.dart
|   |-- recipe_list_result.dart
|
|-- themes/                      # App theming
    |-- material.dart
```

### Key Patterns Used

- **Provider Pattern** for state management
- **Repository Pattern** for data access
- **Isolate-based Inference** for non-blocking ML processing
- **Sealed Classes** for type-safe state handling
- **Dependency Injection** via Provider

---

## Machine Learning Implementation

### TensorFlow Lite Integration

| Feature                 | Implementation                                         |
| ----------------------- | ------------------------------------------------------ |
| **Model Loading**       | Firebase ML Model Downloader for dynamic model loading |
| **Inference**           | tflite_flutter with isolate-based processing           |
| **Acceleration**        | NNAPI (Android), Metal Delegate (iOS)                  |
| **Image Preprocessing** | Custom conversion for YUV420, NV21, BGRA8888, JPEG     |

### Image Preprocessing Pipeline

The app handles multiple camera image formats with custom conversion algorithms:

```dart
// ImageUtils.dart - Camera image format conversion
static image_lib.Image? convertCameraImage(CameraImage cameraImage) {
  final imageFormatGroup = cameraImage.format.group;
  return switch (imageFormatGroup) {
    ImageFormatGroup.nv21 => convertNV21ToImage(cameraImage),
    ImageFormatGroup.yuv420 => convertYUV420ToImage(cameraImage),
    ImageFormatGroup.bgra8888 => convertBGRA8888ToImage(cameraImage),
    ImageFormatGroup.jpeg => convertJPEGToImage(cameraImage),
    _ => null,
  };
}
```

### Isolate-Based Inference

Non-blocking ML processing using Dart isolates:

```dart
// IsolateInference.dart - Background inference
Future<void> start() async {
  _receivePort = ReceivePort();
  _isolate = await Isolate.spawn<SendPort>(
    entryPoint,
    _receivePort.sendPort,
    debugName: "TFLITE_INFERENCE",
  );
  _sendPort = await _receivePort.first;
}
```

---

## Generative AI Integration

### Google Gemini API

Structured response generation for nutrition facts:

```dart
// GeminiService.dart - AI-powered nutrition generation
Future<String> generateNutritionFact(String foodName) async {
  final generated = await model.generateContent(
    [Content.text('The food name is $foodName')],
    generationConfig: GenerationConfig(
      responseMimeType: 'application/json',
      responseSchema: Schema(.object, properties: {
        'nutrition': Schema(.object, properties: {
          'calories': Schema(.integer),
          'carbs': Schema(.integer),
          'protein': Schema(.integer),
          'fat': Schema(.integer),
          'fiber': Schema(.integer),
        }),
      }),
    ),
  );
  return generated.text!;
}
```

---

## Getting Started

### Prerequisites

- Flutter SDK 3.10.8 or higher
- Dart SDK 3.10.8 or higher
- Android Studio / VS Code
- Firebase project with ML model configured
- Gemini API key

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/foodlens_ai.git
   cd foodlens_ai
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project
   - Add Android and iOS apps to your Firebase project
   - Download and add `google-services.json` to `android/app/`
   - Download and add `GoogleService-Info.plist` to `ios/Runner/`
   - Upload your TensorFlow Lite model to Firebase ML

4. **Configure Gemini API**
   - Create a `.env` file in the project root:
     ```
     GEMINI_API_KEY=your_api_key_here
     ```
   - Run build_runner:
     ```bash
     dart run build_runner build
     ```

5. **Run the app**

   ```bash
   flutter run
   ```

---

## Screenshots

### Home Screen

<div style="display:flex; gap: 16px;">

  <img width="243" height="540" alt="FoodLens AI Home Screen" src="https://github.com/user-attachments/assets/438ad7c2-9bb9-43cb-9887-ae0d40a67658" />
</div>

### Camera Screen

<div style="display:flex; gap: 16px;">

  <img width="243" height="540" alt="FoodLens AI Camera Screen" src="https://github.com/user-attachments/assets/d2fb6fa2-9380-4415-8894-6ce11094c13d" />
  <img width="243" height="540" alt="FoodLens AI Camera Screen - Crop" src="https://github.com/user-attachments/assets/8196cbd7-4d9a-49ce-94a4-97b96735e470" />

</div>

### Preview Screen

<div style="display:flex; gap: 16px;">

  <img width="243" height="540" alt="FoodLens AI Preview Screen" src="https://github.com/user-attachments/assets/488b58de-19eb-429f-877a-36b7669ccb3c" />

</div>

### Result Screen

<div style="display:flex; gap: 16px;">

  <img width="243" height="540" alt="FoodLens AI Result Screen" src="https://github.com/user-attachments/assets/c617f2e2-3875-4137-81e1-d3d2f7c8c082" />

</div>

### Recipe Detail Screen

<div style="display:flex; gap: 16px;">

  <img width="243" height="540" alt="FoodLens AI" src="https://github.com/user-attachments/assets/c58fdd58-72a7-4284-98a7-5f5a4ed43b4f" />
  <img width="243" height="540" alt="FoodLens AI" src="https://github.com/user-attachments/assets/d9d8e20b-8b4c-40a1-9662-e76f29a479ea" />
  <img width="243" height="540" alt="FoodLens AI" src="https://github.com/user-attachments/assets/9ebcf106-b439-4afe-ab27-bcd677431009" />

</div>

---

## API Reference

### TheMealDB API

| Endpoint                | Method | Description              |
| ----------------------- | ------ | ------------------------ |
| `/search.php?s={query}` | GET    | Search recipes by name   |
| `/lookup.php?i={id}`    | GET    | Get recipe details by ID |

Base URL: `https://www.themealdb.com/api/json/v1/1`

---

## Course Completion

This project demonstrates proficiency in the following Dicoding course modules:

| Module                 | Skills Demonstrated                                                        |
| ---------------------- | -------------------------------------------------------------------------- |
| **Machine Learning**   | Understanding ML concepts, image classification model deployment           |
| **Smart Fundamentals** | Camera integration, image preprocessing, format conversion                 |
| **ML Kit**             | Firebase ML Model Downloader integration, dynamic model loading            |
| **LiteRT**             | TensorFlow Lite inference, isolate-based processing, hardware acceleration |
| **Generative AI**      | Google Gemini integration, structured response generation                  |

### Skills Checklist

- Real-time camera image processing
- On-device ML inference with TensorFlow Lite
- Firebase ML model downloading and caching
- Isolate-based non-blocking processing
- Hardware acceleration (NNAPI, Metal)
- Generative AI integration (Gemini)
- REST API integration
- State management with Provider
- Clean architecture with separation of concerns
- Custom image preprocessing pipeline

---

## License

This project is created for educational purposes as part of the Dicoding course.

---

## Author

**Nur Muhammad As** - [GitHub](https://github.com/nurmuhamadas)

---

<p align="center">
  Made with ❤️ and Flutter
</p>
