// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:dio/dio.dart';

import 'package:flex_sense/application/exception/base_exception.dart';
import 'package:flex_sense/application/exception/exceptions.dart';
import 'package:flex_sense/data/data_source/network/flexo_client/flexo_network_data_source.dart';
import 'package:flex_sense/data/repository/upload_repo/upload_repo.dart';

class UploadRepoImpl extends UploadRepo {
  final FlexoNetworkDataSource _flexoNetworkDataSource;

  UploadRepoImpl(this._flexoNetworkDataSource);

  @override
  Future<void> uploadFile(File csvFile) async {
    try {
      await _flexoNetworkDataSource.upload(csvFile);
    } on BaseException {
      print('BaseException');
      rethrow;
    } on DioException {
      print('DioException');
      throw UnauthorizedException();
    } catch (e) {
      print('e: $e');
      throw UnknownException(e);
    }
  }
}
