import 'package:flutter/widgets.dart';

abstract class Service with ChangeNotifier {
  bool _isLoading;

  Service(this._isLoading);

  get isLoading => _isLoading;
  set isLoading(bool isLoading) => _isLoading = isLoading;
}
