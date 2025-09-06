import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_bloc.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_event.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/core/theme/app_theme.dart';
import 'package:my_college/firebase_notification/local_notification_services.dart';
import 'package:my_college/firebase_notification/push_notification_service.dart';
//import 'package:my_college/firebase_options.dart';
import 'package:my_college/pages/auth/stack_page.dart';
import 'package:my_college/widget/home/home/custom_bottom_navbar.dart';
import 'package:shared_preferences/shared_preferences.dart';

late final SharedPreferences prefs;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  //options: DefaultFirebaseOptions.currentPlatform,
  );
FirebaseMessaging.onBackgroundMessage(
      PushNotificationsService.handlebackgroundMessage);
  await Future.wait([
    PushNotificationsService.init(),
    LocalNotificationService.init(),
  ]);
  prefs = await SharedPreferences.getInstance();
  setup();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeBloc()..add(InitTheme()),
      child: Builder(builder: (context) {
        return BlocBuilder<ThemeBloc, ThemeData>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: state,
              home: const StackPage(),
            );
          },
        );
      }),
    );
    // return  MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   theme:AppTheme.lightTheme,
    //   home: const CustomBottomNavBar(),
    // );
  }
}
