import '../../../../core/network/dio_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/presentation_model.dart';

class PresentationRemoteDatasource {
  final DioClient _dioClient;

  PresentationRemoteDatasource(this._dioClient);

  Future<List<PresentationModel>> fetchPresentations() async {
    final response = await _dioClient.dio.get(ApiEndpoints.presentations);
    final items = response.data['items'] as List<dynamic>;
    return items.map((e) => PresentationModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<PresentationModel> uploadDocument({
    required String filePath,
    required String fileName,
  }) async {
    // Multipart file upload implementation placeholder
    final response = await _dioClient.dio.post(
      '${ApiEndpoints.presentations}/import-pdf',
      data: {'file_name': fileName},
    );
    return PresentationModel.fromJson(response.data);
  }
}
