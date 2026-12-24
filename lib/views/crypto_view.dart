import 'package:flutter_app_session_5/controllers/app_provider_controller.dart';
import 'package:flutter_app_session_5/views/app_routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class CryptoView extends ConsumerStatefulWidget{
  const CryptoView({super.key});
  @override
  ConsumerState<CryptoView> createState() => _CryptoViewState();
}
class _CryptoViewState extends ConsumerState<CryptoView>{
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
     final cryptoController = ref.watch(cryptoProvider);

    final favorites = cryptoController.favorites;

    return  Scaffold(
      appBar: AppBar(
        title: Text("Crypto List"
        ),
        actions: [_FavoriteBadge()],
      ),
      body: ListView.builder(
        itemCount: cryptoList.length,
        itemBuilder: (context, index){
          final crypto = cryptoList[index];
          final isFavorite = favorites.contains(crypto.symbol);
          return ListTile(
            leading: CircleAvatar(
              child: Text(crypto.symbol[0]
              ),
            ),
            title: Text(crypto.name),
            subtitle: Text(crypto.symbol),
            trailing: Row(mainAxisSize: MainAxisSize.min,
              children: [
                Text('\$${crypto.price.toStringAsFixed(2)}'
            ),
            IconButton(
                  onPressed: () {
                    ref.read(cryptoProvider)
                        .toggleFavorite(crypto.symbol);
                  },
                  icon: Icon(
                    isFavorite
                        ? Icons.star
                        : Icons.star_border,
                    color: isFavorite
                        ? Colors.amber
                        : Colors.grey,
                  ),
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

class _FavoriteBadge extends ConsumerWidget{
  const _FavoriteBadge();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cryptoProvider.select((c)=> c.favoriteCount));
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 16),
      child: Badge(label: Text('$count'), child: const Icon(Icons.star)),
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