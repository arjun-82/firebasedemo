import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_demo/features/products/presentation/provider/product_provider.dart';
import 'package:firebase_demo/features/products/presentation/view/product_screen.dart';
import 'package:firebase_demo/firebase_options.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}
GlobalKey<NavigatorState> navigatorKey = 
  GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ProductProvider())],
      child: MaterialApp(
        title: 'Product Detils',
        navigatorKey:navigatorKey,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: ProductScreen(),
      ),
    );
  }
}
