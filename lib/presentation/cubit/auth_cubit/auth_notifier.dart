import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:mima_flutter/presentation/cubit/auth_cubit/auth_cubit.dart';

class AuthNotifier extends ChangeNotifier {
  AuthNotifier(this._authCubit) {
    _authSubscription = _authCubit.stream.listen((state) {
      notifyListeners();
    });
  }

  final AuthCubit _authCubit;
  late StreamSubscription _authSubscription;

  bool get isLoggedIn =>
      _authCubit.state.isLoading == false &&
      _authCubit.state.value.isLoggedIn == true;

  @override
  void dispose() {
    _authSubscription.cancel();

    super.dispose();
  }
}
