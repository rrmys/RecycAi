import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/analysis_result.dart'; // Arkadaşının modeli

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
}

class ApiService {
  // Emülatör kullandığın için 10.0.2.2 kalabilir.
  // Fiziksel telefon için bilgisayarının IP'sini (192.168.x.x) yazmalısın.
  static const String _baseUrl = 'http://192.168.1.7:8000'; // Kendi IP'ni yaz

  Future<AnalysisResult> analyzeImage(File imageFile) async {
    try {
      final url = Uri.parse('$_baseUrl/predict');
      final request = http.MultipartRequest('POST', url);

      // PyCharm backend ile eşleşen anahtar "file"
      request.files.add(
        await http.MultipartFile.fromPath('file', imageFile.path),
      );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        // Sunucudan dönen ham string veriyi map yapısına çeviriyoruz
        final Map<String, dynamic> responseData = json.decode(response.body);

        // Arkadaşının yazdığı fabrikaya veriyi veriyoruz, o her şeyi hallediyor!
        return AnalysisResult.fromJson(responseData);
      } else {
        throw ApiException('Sunucu hata kodu döndü: ${response.statusCode}');
      }
    } catch (e) {
      throw ApiException('Bağlantı kurulamadı: $e');
    }
  }
}