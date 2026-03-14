import 'package:flutter/material.dart';
import 'package:tasa_cafe/domain/entity/tasa.dart';
import 'package:tasa_cafe/infrastructure/dio/dio.dart';
import 'package:tasa_cafe/infrastructure/exceptions/tasa_api_exception.dart';

class TasaProvider extends ChangeNotifier {
  final TasaService _tasaService = TasaService();

  TasaDomain? _tasa;
  TasaDomain? get tasa => _tasa;

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  Future<void> loadTasas() async {
    await Future.delayed(const Duration(seconds: 2));

    if (isLoading == true) return;
    _isLoading = true;
    notifyListeners();

    try {
      _tasa = await _tasaService.fetchTasas();
    } on TasaApiException catch (e) {
      _tasa = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearState() {
    _tasa = null;
    notifyListeners();
  }
}
