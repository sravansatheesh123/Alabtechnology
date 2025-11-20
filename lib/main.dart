import 'package:flutter/material.dart';
import 'package:machine_test_app/screens/splash.dart';
import 'package:provider/provider.dart';
import 'package:machine_test_app/providers/post_provider.dart';
import 'package:machine_test_app/services/api_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => PostProvider(apiService: ApiService()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        home: const Splash(),
      ),
    );
  }
}
