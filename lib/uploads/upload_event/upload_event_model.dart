import '/flutter_flow/flutter_flow_util.dart';
import 'upload_event_widget.dart' show UploadEventWidget;
import 'package:flutter/material.dart';

class UploadEventModel extends FlutterFlowModel<UploadEventWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataLlz = false;
  FFUploadedFile uploadedLocalFile_uploadDataLlz =
      FFUploadedFile(bytes: Uint8List.fromList([]));

  bool isDataUploading_uploadDataJvi = false;
  FFUploadedFile uploadedLocalFile_uploadDataJvi =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataJvi = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
