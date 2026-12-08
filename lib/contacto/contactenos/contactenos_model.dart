import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'contactenos_widget.dart' show ContactenosWidget;
import 'package:flutter/material.dart';

class ContactenosModel extends FlutterFlowModel<ContactenosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldNombre widget.
  FocusNode? textFieldNombreFocusNode;
  TextEditingController? textFieldNombreTextController;
  String? Function(BuildContext, String?)?
      textFieldNombreTextControllerValidator;
  // State field(s) for TextFieldCorreo widget.
  FocusNode? textFieldCorreoFocusNode;
  TextEditingController? textFieldCorreoTextController;
  String? Function(BuildContext, String?)?
      textFieldCorreoTextControllerValidator;
  // State field(s) for TextFieldComentario widget.
  FocusNode? textFieldComentarioFocusNode;
  TextEditingController? textFieldComentarioTextController;
  String? Function(BuildContext, String?)?
      textFieldComentarioTextControllerValidator;
  // State field(s) for CheckboxTerms widget.
  bool? checkboxTermsValue;
  // State field(s) for CheckboxDataUse widget.
  bool? checkboxDataUseValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldNombreFocusNode?.dispose();
    textFieldNombreTextController?.dispose();

    textFieldCorreoFocusNode?.dispose();
    textFieldCorreoTextController?.dispose();

    textFieldComentarioFocusNode?.dispose();
    textFieldComentarioTextController?.dispose();
  }
}
