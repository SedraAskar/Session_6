import 'package:flutter_app_session_5/views/pharmacy_items_view.dart';
import 'package:material_ui/material_ui.dart';

class ItemsDetailsView extends StatelessWidget{
  const ItemsDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    final pharmacyItems = ModalRoute.of(context)!.settings.arguments as PharmacyItems;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(pharmacyItems.name,
                style: TextStyle(fontSize: 30,),
                
            ),
            SizedBox(height: 10,),
            Text(pharmacyItems.description,
                style: TextStyle(fontSize: 15),
            ),
            SizedBox(height: 10,),
            Text('\$${pharmacyItems.price}',
                style: TextStyle(fontSize: 25),
            ),
            SizedBox(height: 25,),
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context);
              } ,
               child: Text('Back to list'),
               ),
          ],
        ),
      ),
    );
  }
}