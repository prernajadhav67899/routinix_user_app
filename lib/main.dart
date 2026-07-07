import 'package:flutter/material.dart';
import 'package:flutter_application_2/screens/user_details_screen.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'screens/user_list_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        title: 'Contact Cloud',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: AppColors.primary,
          scaffoldBackgroundColor: AppColors.pageBg,
          useMaterial3: true,
        ),
        home: const UserListScreen(),
      ),
    );
  }
}