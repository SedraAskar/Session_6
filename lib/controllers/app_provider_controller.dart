import 'package:flutter_app_session_5/controllers/crypto_controller.dart';
import 'package:flutter_app_session_5/controllers/pharmacy_items_controller.dart';
import 'package:flutter_riverpod/legacy.dart';

final cryptoProvider = ChangeNotifierProvider<ControllerCrypto> (
  (ref) => ControllerCrypto(),
  );
final pharmacyItemsProvider = ChangeNotifierProvider<PharmacyItemsController>(
    (ref) => PharmacyItemsController(),
    );