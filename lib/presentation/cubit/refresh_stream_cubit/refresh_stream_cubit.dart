import 'package:flutter/cupertino.dart';

class RefreshStreamCubit extends ChangeNotifier {
  RefreshStreamCubit(Stream stream) {
    stream.listen((_) {
      print('notify');
      notifyListeners();
    });
  }
}
