class PharmacyItems{
  const PharmacyItems({
    required this.id,
    required this.name,
    required this.description,
    required this.price
  });
  final int id;
  final String name;
  final String description;
  final double price;

  factory PharmacyItems.fromMap(Map<String, dynamic> map) {

    return PharmacyItems(
      id: (map['id'] as int?) ?? 0,
      name: (map['name'] as String?) ?? '',
      description: (map['name'] as String?) ?? '',
      price: map['price'] is double ? map['price'].toDouble() : 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      
    };
  }

}