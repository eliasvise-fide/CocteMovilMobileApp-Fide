import '/backend/backend.dart';
import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'detalle_coctel_widget.dart' show DetalleCoctelWidget;
import 'package:flutter/material.dart';

class DetalleCoctelModel extends FlutterFlowModel<DetalleCoctelWidget> {
  ///  Local state fields for this page.
  /// guarda coctel activo en el dropdown
  CoctelesRecord? coctelActivo;

  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Model for NavMenu component.
  late NavMenuModel navMenuModel;

  @override
  void initState(BuildContext context) {
    navMenuModel = createModel(context, () => NavMenuModel());
  }

  @override
  void dispose() {
    navMenuModel.dispose();
  }
}
