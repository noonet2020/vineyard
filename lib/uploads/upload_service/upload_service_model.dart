import '/flutter_flow/flutter_flow_util.dart';
import 'upload_service_widget.dart' show UploadServiceWidget;
import 'package:flutter/material.dart';

class UploadServiceModel extends FlutterFlowModel<UploadServiceWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataLocal = false;
  FFUploadedFile uploadedLocalFile_uploadDataLocal =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool isDataUploading_uploadDataFirebase = false;
  FFUploadedFile uploadedLocalFile_uploadDataFirebase =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataFirebase = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
