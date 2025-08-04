import 'package:flutter/material.dart';
import 'package:appwrite/appwrite.dart';
import 'package:tajpuriya_samaj/route/app_route.dart';

late Client appwriteClient;
late Account appwriteAccount;
late Databases appwriteDatabase;
late Storage appwriteStorage;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Appwrite client and services
  appwriteClient = Client()
    .setEndpoint('https://fra.cloud.appwrite.io/v1')      
    .setProject('687a0f830016cd73dbfd');   

  appwriteAccount = Account(appwriteClient);
  appwriteDatabase = Databases(appwriteClient);
  appwriteStorage = Storage(appwriteClient);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tajpuriya Samaj',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.initial,
      routes: AppRoutes.routes,
    );
  }
}
