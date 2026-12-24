import 'package:flutter_app_session_5/views/app_routes.dart';
import 'package:material_ui/material_ui.dart';
class CryptoView extends StatefulWidget{
  const CryptoView({super.key});
  @override
  State<StatefulWidget> createState() => _CryptoViewState();
}
class _CryptoViewState extends State<CryptoView>{
  final List <Crypto> cryptoList = [
    Crypto(name: 'Bitcoin', symbol: 'BTC', price: 83423.00),
    Crypto(name: 'Ethereum', symbol: 'ETH', price: 2125.50),
    Crypto(name: 'Tether', symbol: 'USDT', price: 1.00),
    Crypto(name: 'BNB', symbol: 'BNB', price: 590.20),
    Crypto(name: 'Solana', symbol: 'SOL', price: 147.40),
    Crypto(name: 'XRP', symbol: 'XRP', price: 2.71),
    Crypto(name: 'Cardano', symbol: 'ADA', price: 0.71),
    Crypto(name: 'Dogecoin', symbol: 'DOGE', price: 0.18),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Crypto List"
        ),
      ),
      body: ListView.builder(
        itemCount: cryptoList.length,
        itemBuilder: (context, index){
          final crypto = cryptoList[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(crypto.symbol[0]
              ),
            ),
            title: Text(crypto.name),
            subtitle: Text(crypto.symbol),
            trailing: Row(
              children: [
                Text('\$${crypto.price.toStringAsFixed(2)}'
            ),
            Icon(Icons.favorite
            ),
            ],
            ),
            onTap: (){
              Navigator.pushNamed(
                context, AppRoutes.detail,
                arguments: crypto,
                );
            },
          );
        }
        ),
    );
  }
}
class Crypto{
  final String name;
  final String symbol;
  final double price;
  Crypto({required this.name, required this.symbol, required this.price
  });
}