//import 'package:flutter_app_session_5/views/counter_view.dart';
import 'package:flutter_app_session_5/views/items_details_view.dart';
import 'package:flutter_app_session_5/views/pharmacy_items_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_app_session_5/views/app_routes.dart';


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
      initialRoute: AppRoutes.pharmacyItems,
      routes:{
        AppRoutes.pharmacyItems :(context) => const PharmacyItemsView(),
        AppRoutes.itemsDetails :(context) => const ItemsDetailsView(),
        
      }
      //home: CounterView(),
      // home: RedToYellowView(),
    );
  }
}
