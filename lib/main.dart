import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:week5__tasks/myapp.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      messagingSenderId: "30646727324", // project_info["project_number"]
      projectId: "week-5-task-dd61c", // project_info["project_id"]
      appId:
          "1:30646727324:android:dd0185b53b9e60db05b359", // client[0]["client_info"]["mobilesdk_app_id"]
      apiKey:
          "AIzaSyC_RjapWvKdc4tS-PURUWTC3M-7jHbxFd4", // client[0]["api_key"][0]["current_key"]
    ),
  );
  runApp(const MyApp());
}
