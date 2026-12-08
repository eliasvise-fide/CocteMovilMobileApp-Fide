import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_account_widget.dart' show CreateAccountWidget;
import 'package:flutter/material.dart';

class CreateAccountModel extends FlutterFlowModel<CreateAccountWidget> {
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
  // State field(s) for TextFieldContrasena widget.
  late FocusNode textFieldContrasenaPasswordVisibilityFocusNode;
  FocusNode? textFieldContrasenaFocusNode;
  TextEditingController? textFieldContrasenaTextController;
  late bool textFieldContrasenaVisibility;
  String? Function(BuildContext, String?)?
      textFieldContrasenaTextControllerValidator;
  // State field(s) for TextFieldConfirmarContra widget.
  late FocusNode textFieldConfirmarContraPasswordVisibilityFocusNode;
  FocusNode? textFieldConfirmarContraFocusNode;
  TextEditingController? textFieldConfirmarContraTextController;
  late bool textFieldConfirmarContraVisibility;
  String? Function(BuildContext, String?)?
      textFieldConfirmarContraTextControllerValidator;

  @override
  void initState(BuildContext context) {
    textFieldContrasenaPasswordVisibilityFocusNode = FocusNode();
    textFieldContrasenaVisibility = false;
    textFieldConfirmarContraPasswordVisibilityFocusNode = FocusNode();
    textFieldConfirmarContraVisibility = false;
  }

  @override
  void dispose() {
    textFieldNombreFocusNode?.dispose();
    textFieldNombreTextController?.dispose();

    textFieldCorreoFocusNode?.dispose();
    textFieldCorreoTextController?.dispose();

    textFieldContrasenaFocusNode?.dispose();
    textFieldContrasenaTextController?.dispose();
    textFieldContrasenaPasswordVisibilityFocusNode.dispose();
    textFieldConfirmarContraFocusNode?.dispose();
    textFieldConfirmarContraTextController?.dispose();
    textFieldConfirmarContraPasswordVisibilityFocusNode.dispose();
  }
}
