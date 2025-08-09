import '/flutter_flow/flutter_flow_util.dart';
import 'donate_widget.dart' show DonateWidget;
import 'package:flutter/material.dart';

class DonateModel extends FlutterFlowModel<DonateWidget> {
  ///  Local state fields for this page.

  double? amount = 5.0;

  Color? r5 = Color(4291334168);

  Color? r10 = Color(4291334168);

  Color? r25 = Color(4291334168);

  Color? r50 = Color(4291334168);

  Color? r100 = Color(4291334168);

  Color? custom = Color(4291334168);

  bool isCustomSelected = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Braintree Payment] action in Button widget.
  String? transactionId;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
