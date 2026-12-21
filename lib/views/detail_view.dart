import 'package:flutter_app_session_5/views/crypto_view.dart';
import 'package:material_ui/material_ui.dart';
class DetailView extends StatelessWidget{
  const DetailView({super.key});
  @override
  Widget build(BuildContext context) {
    final crypto = ModalRoute.of(context)!.settings.arguments as Crypto;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(crypto.symbol,
                style: TextStyle(fontSize: 25),
            ),
            SizedBox(height: 10,),
            Text('\$${crypto.price.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 32),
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