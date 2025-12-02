import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/auth/logic/auth_notifier.dart';
import 'package:frontend/features/auth/logic/auth_providers.dart';
import 'package:frontend/features/auth/pages/login_page.dart';
import 'package:frontend/screens/home_screen.dart';
import 'package:frontend/screens/user.dart';

final dio = Dio();

// Provider Types register
final nameProvider = Provider<String>((ref) => "Akash Choudri Durai");
final nameProvider2 = StateProvider<String?>((ref) => "");
final userProvider = StateNotifierProvider<UserNotifier, User>(
  (ref) => UserNotifier(User(name: "", age: 0)),
);

final fetchUserProvider = FutureProvider((ref) async {
  // dio.options.validateStatus = (status) => true;
  const url = "https://jsonplaceholder.typicode.com/users/1";
  final userData = await dio.get(
    url,
    options: Options(
      headers: {}, // No token
    ),
  );
  print(userData.data);
  final data = userData.data as Map<String, dynamic>;

  print(userData);
  return User.fromJson(data.toString());
});

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final token = ref.watch(tokenStorageProvider).getToken();
    final isLoggedIn = token.toString().trim().isNotEmpty;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: EdgeInsets.all(27),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade300, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade300, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red.shade300, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            minimumSize: Size(double.infinity, 60),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const HomeScreen() : const LoginPage(),
      // home: const HomeScreen(),
    );
  }
}
