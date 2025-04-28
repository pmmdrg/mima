import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/errors/api_error.dart';

class FileService {
  Future<List<PlatformFile>> pickMultiFiles() async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
      type: FileType.custom,
      allowedExtensions: ['jpg', 'jpeg', 'png', 'mp4'],
    );

    if (result != null) {
      return result.files;
    } else {
      return [];
    }
  }

  Future<List<String>> uploadFiles(List<PlatformFile> files) async {
    final Dio dio = Dio();
    final FormData formData = FormData();

    for (final file in files) {
      formData.files.add(MapEntry(
        'files',
        await MultipartFile.fromFile(
          file.path!,
          filename: file.name,
        ),
      ));
    }

    final Response response = await dio.post(
      ApiEndpoint.upload,
      data: formData,
      onSendProgress: (count, total) {
        if (kDebugMode) {
          print('Uploading: ${(count / total * 100).toStringAsFixed(0)}%');
        }
      },
    );

    if (response.statusCode == 200) {
      List<String> urls = List<String>.from(response.data['urls']);

      return urls;
    } else {
      throw ApiError(
        response.statusCode!,
        response.data['code'],
        response.data['message'],
      );
    }
  }
}
