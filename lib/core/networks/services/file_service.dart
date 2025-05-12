import 'dart:io';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:mima_flutter/core/configs/env_configs.dart';
import 'package:mima_flutter/core/constants/api.dart';
import 'package:mima_flutter/core/errors/api_error.dart';
import 'package:mima_flutter/core/networks/interceptors/base_interceptor.dart';
import 'package:mime/mime.dart';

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

  Future<List<String>> uploadFiles(List<File> files) async {
    final Dio dio = Dio(BaseOptions(
      baseUrl: EnvConfigs.apiUrl,
      connectTimeout: ApiConstant.connectTimeout,
      receiveTimeout: ApiConstant.receiveTimeout,
    ));

    dio.interceptors.add(BaseInterceptor(dio: dio));

    final FormData formData = FormData();

    for (final file in files) {
      final String fileName = file.path.split('/').last;
      final String? mimeType = lookupMimeType(file.path);
      DioMediaType? contentType;

      if (mimeType != null) {
        contentType = DioMediaType.parse(mimeType);
      } else {
        contentType = DioMediaType.parse('application/octet-stream');
      }

      formData.files.add(MapEntry(
        'files',
        await MultipartFile.fromFile(
          file.path,
          filename: fileName,
          contentType: contentType,
        ),
      ));
    }

    final Response response = await dio.post(
      ApiEndpoint.upload,
      data: formData,
      onSendProgress: (sent, total) {
        if (kDebugMode) {
          print('Uploading: ${(sent / total * 100).toStringAsFixed(0)}%');
        }
      },
    );

    if (response.statusCode == 201) {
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
