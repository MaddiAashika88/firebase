import 'package:flutter/material.dart';
import 'fcm_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FCMService _fcmService = FCMService();

  String statusText = "Waiting for message";
  String imagePath = "assets/images/default.png";

  @override
  void initState() {
    super.initState();

    _fcmService.initialize(onData: (message) {
      setState(() {
        statusText =
            message.notification?.title ?? "Payload received";

        imagePath =
            "assets/images/${message.data['asset'] ?? 'default'}.png";
      });
    });

    _fcmService.getToken().then((token) {
      print("FCM TOKEN: $token");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("FCM Demo")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(statusText),
          const SizedBox(height: 20),
          Image.asset(imagePath, height: 150),
        ],
      ),
    );
  }
}