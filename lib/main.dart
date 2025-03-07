import 'package:and_one/pages/bottom_bar_page.dart';
import 'package:and_one/pages/on_boarding_page.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // Initialize local storage

  runApp(DevicePreview(builder: (context) => const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final List<dynamic> favoriteTeams = box.read<List>('favoriteTeams') ?? [];

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: favoriteTeams.isEmpty ? OnboardingPage() : BottomBarPage(),
    );
  }
}
