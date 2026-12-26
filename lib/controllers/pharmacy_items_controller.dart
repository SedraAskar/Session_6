import 'package:material_ui/material_ui.dart';

class PharmacyItemsController extends ChangeNotifier{
  int _itemCount = 0;
  int get itemCount => _itemCount;
  void addToCart() {
    _itemCount++;
    notifyListeners();
  }
  
}