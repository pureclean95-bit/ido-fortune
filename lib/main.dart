import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/storage/shared_prefs_provider.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase는 4단계에서 활성화
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SharedPrefsProvider.init();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
  ));

  runApp(const App());
}
