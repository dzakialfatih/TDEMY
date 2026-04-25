import '../models/certificate_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/errors/app_exception.dart';
import 'api_service.dart';

class CertificateService {
  static final CertificateService _instance = CertificateService._internal();
  final _apiService = ApiService();

  CertificateService._internal();

  factory CertificateService() {
    return _instance;
  }

  Future<List<CertificateModel>> getMyCertificates() async {
    try {
      final response = await _apiService.get(ApiEndpoints.certificates);

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      final certificatesList = response['data'] as List<dynamic>?;
      if (certificatesList == null) return [];

      return certificatesList
          .map((cert) => CertificateModel.fromJson(cert as Map<String, dynamic>))
          .toList();
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch certificates: ${e.toString()}');
    }
  }

  Future<CertificateModel> getCertificateById(int id) async {
    try {
      final response = await _apiService.get(ApiEndpoints.certificateById(id));

      if (response is! Map<String, dynamic>) {
        throw AppException('Invalid response format');
      }

      return CertificateModel.fromJson(response);
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException('Failed to fetch certificate: ${e.toString()}');
    }
  }
}
