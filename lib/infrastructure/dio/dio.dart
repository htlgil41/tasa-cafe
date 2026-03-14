import 'package:dio/dio.dart';
import 'package:tasa_cafe/domain/entity/tasa.dart';
import 'package:tasa_cafe/infrastructure/exceptions/tasa_api_exception.dart';

class TasaService {
  final Dio _dio = Dio();

  Future<TasaDomain> fetchTasas() async {
    try {
      final response = await _dio.get(
        'https://binance-p2p-api-teal.vercel.app/api/p2p?fiat=VES&asset=USDT&type=BUY',
      );
      if (response.statusCode != 200) {
        throw TasaApiException("Error en el servidor", response.statusCode);
      }

      final data = response.data;
      if (data is! Map<String, dynamic> ||
          !data.containsKey('ads') ||
          !data.containsKey('stats')) {
        throw TasaApiException(
          "El formato de respuesta de la API es inválido o incompleto.",
        );
      }
      if (data['ads'] is! List) {
        throw TasaApiException("La sección 'ads' no es una lista válida.");
      }

      try {
        return TasaDomain.fromJson(data);
      } catch (e) {
        throw TasaApiException(
          "Error de casteo/mapeo interno: ${e.toString()}",
        );
      }
    } on DioException catch (e) {
      throw TasaApiException("Error de red Dio: ${e.message}");
    } catch (e) {
      if (e is TasaApiException) rethrow;
      throw TasaApiException("Error inesperado: $e");
    }
  }
}
