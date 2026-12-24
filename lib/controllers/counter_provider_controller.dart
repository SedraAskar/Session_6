
import 'package:flutter_app_session_5/controllers/counter_controller.dart';
import 'package:flutter_riverpod/legacy.dart';
final counterProvider =
    ChangeNotifierProvider<Counter>(
      (ref) => Counter(),
      );