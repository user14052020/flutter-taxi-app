import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:math';
import 'dart:ui';
import 'payment_methods_widget.dart' show PaymentMethodsWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class PaymentMethodsModel extends FlutterFlowModel<PaymentMethodsWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldCardholdorname widget.
  FocusNode? textFieldCardholdornameFocusNode;
  TextEditingController? textFieldCardholdornameTextController;
  String? Function(BuildContext, String?)?
      textFieldCardholdornameTextControllerValidator;
  // State field(s) for TextFieldCreditcardnumber widget.
  FocusNode? textFieldCreditcardnumberFocusNode;
  TextEditingController? textFieldCreditcardnumberTextController;
  String? Function(BuildContext, String?)?
      textFieldCreditcardnumberTextControllerValidator;
  // State field(s) for TextFieldExpirationDate widget.
  FocusNode? textFieldExpirationDateFocusNode;
  TextEditingController? textFieldExpirationDateTextController;
  String? Function(BuildContext, String?)?
      textFieldExpirationDateTextControllerValidator;
  // State field(s) for TextFieldCVV widget.
  FocusNode? textFieldCVVFocusNode;
  TextEditingController? textFieldCVVTextController;
  String? Function(BuildContext, String?)? textFieldCVVTextControllerValidator;
  // State field(s) for CheckboxListTile widget.
  bool? checkboxListTileValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldCardholdornameFocusNode?.dispose();
    textFieldCardholdornameTextController?.dispose();

    textFieldCreditcardnumberFocusNode?.dispose();
    textFieldCreditcardnumberTextController?.dispose();

    textFieldExpirationDateFocusNode?.dispose();
    textFieldExpirationDateTextController?.dispose();

    textFieldCVVFocusNode?.dispose();
    textFieldCVVTextController?.dispose();
  }
}
