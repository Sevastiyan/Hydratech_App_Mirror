import 'dart:io';

abstract class UploadRepo {
  Future<void> uploadFile(File csvFile);
}
