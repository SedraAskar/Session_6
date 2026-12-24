import 'package:flutter_app_session_5/controllers/counter_provider_controller.dart';
import 'package:flutter_app_session_5/views/counter_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


void main() {
  runApp(const ProviderScope(
    child: MyApp(),
  ),
  );
 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: 
      false,
      // initialRoute: AppRoutes.crypto,
      // routes:{
      //   AppRoutes.crypto :(context) => const CryptoView(),
      //   AppRoutes.detail :(context) => const DetailView(),
      // }
      home: CounterView(),
      // home: RedToYellowView(),
    );
  }
}
