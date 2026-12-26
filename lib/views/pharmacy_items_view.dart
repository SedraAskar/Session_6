
import 'package:flutter_app_session_5/controllers/app_provider_controller.dart';
import 'package:flutter_app_session_5/views/app_routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class PharmacyItemsView extends ConsumerStatefulWidget{
  const PharmacyItemsView({super.key});
  @override  
  ConsumerState<PharmacyItemsView> createState() => _PharmacyItemsViewState();
}

class _PharmacyItemsViewState extends ConsumerState<PharmacyItemsView>{
  final List<PharmacyItems> pharmacyItemsList = [
    PharmacyItems(id: 1, name: "Panadol", description: "Pain and fever relief.", price: 3.50),
    PharmacyItems(id: 2, name: "Amlodipine", description: "Helps manage high blood pressure.", price: 5.00),
    PharmacyItems(id: 3, name: "Vitamin D3", description: "Supports bone health.", price: 8.00),
    PharmacyItems(id: 4, name: "Glucophage", description: "Helps control blood sugar levels.", price: 7.50),
    PharmacyItems(id: 5, name: "Magnesium", description: "Supports normal muscle and nerve function.", price: 10.00),
  ];
  final List<String> imageAssets = [
    'assets/images/panadol.jpeg',
    'assets/images/amlodipine.jpeg',
    'assets/images/vitaminD3.png',
    'assets/images/glucophage.png',
    'assets/images/magnesium.jpeg',
];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pharmacy Items'
        ),
        actions: [_CartBadge()
        ],
      ),
      body: ListView.builder(
        itemCount: pharmacyItemsList.length,
        itemBuilder: (context, index){
          final pharmacyItems = pharmacyItemsList[index];
          return Card(  
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context, AppRoutes.itemsDetails,
                  arguments: pharmacyItems,
                );
              },
              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    imageAssets[index],
                    height: 120,
                    width: 120,
                    ),
                    Text('ID: ${pharmacyItems.id}'),

                    Text(pharmacyItems.name),

                    Text('\$${pharmacyItems.price}'),
                    ElevatedButton(
                      onPressed: () {
                       ref.read(pharmacyItemsProvider).addToCart();
                      },
                      style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                      child: const Text('Add to Cart'),
                      
                    ),
                  ],
                ),
              )
           );
          }
        ),
    );
  }
}

class _CartBadge extends ConsumerWidget{
  const _CartBadge();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemCount = ref.watch(pharmacyItemsProvider.select((i)=> i.itemCount));
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 16),
      child: Badge(label: Text('$itemCount'), child: const Icon(Icons.shopping_cart)),
    );
  }
}

class PharmacyItems{
  final int id;
  final String name;
  final String description;
  final double price;
  PharmacyItems({required this.id, required this.name, 
    required this.description, required this.price
  });
}