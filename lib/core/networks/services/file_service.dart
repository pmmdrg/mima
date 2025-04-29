import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:mima_flutter/core/configs/env_configs.dart';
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

  Future<List<String>> uploadFiles(List<File> files, String accessToken) async {
    final Dio dio = Dio(BaseOptions(
      baseUrl: EnvConfigs.apiUrl,
      connectTimeout: ApiConstant.connectTimeout,
      receiveTimeout: ApiConstant.receiveTimeout,
    ));
    final FormData formData = FormData();

    for (final file in files) {
      final String fileName = file.path.split('/').last;

      formData.files.add(MapEntry(
        'files',
        await MultipartFile.fromFile(
          file.path,
          filename: fileName,
        ),
      ));
    }

    final Response response = await dio.post(
      ApiEndpoint.upload,
      data: formData,
      options: Options(
        headers: {
          'Content-Type': 'multipart/form-data',
          'Authorization': 'Bearer $accessToken',
        },
      ),
      onSendProgress: (sent, total) {
        if (kDebugMode) {
          print('Uploading: ${(sent / total * 100).toStringAsFixed(0)}%');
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
