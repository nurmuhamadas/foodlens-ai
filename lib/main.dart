import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:foodlens_ai/controllers/image_classification_controller.dart';
import 'package:foodlens_ai/controllers/image_crop_controller.dart';
import 'package:foodlens_ai/controllers/my_camera_controller.dart';
import 'package:foodlens_ai/firebase_options.dart';
import 'package:foodlens_ai/services/firebase_ml_service.dart';
import 'package:foodlens_ai/services/image_classification_service.dart';
import 'package:foodlens_ai/static/navigation_route.dart';
import 'package:foodlens_ai/themes/material.dart';
import 'package:foodlens_ai/ui/camera_screen.dart';
import 'package:foodlens_ai/ui/home_screen.dart';
import 'package:foodlens_ai/ui/result_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        Provider(create: (context) => FirebaseMlService()),
        Provider(
          create: (context) {
            return ImageClassificationService(
              context.read<FirebaseMlService>(),
            );
          },
        ),
        ChangeNotifierProvider(
          create: (context) => ImageClassificationController(
            context.read<ImageClassificationService>(),
          ),
        ),
        ChangeNotifierProvider(create: (_) => MyCameraController()),
        ChangeNotifierProvider(create: (_) => ImageCropController()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    MaterialTheme theme = MaterialTheme();

    return MaterialApp(
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      initialRoute: NavigationRoute.mainRoute.name,
      debugShowCheckedModeBanner: false,
      routes: {
        NavigationRoute.mainRoute.name: (context) => const HomeScreen(),
        NavigationRoute.cameraRoute.name: (context) => const CameraScreen(),
        NavigationRoute.resultRoute.name: (context) => const ResultScreen(),
      },
    );
  }
}
