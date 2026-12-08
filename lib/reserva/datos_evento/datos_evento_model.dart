import '/components/summary_row_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'datos_evento_widget.dart' show DatosEventoWidget;
import 'package:flutter/material.dart';

class DatosEventoModel extends FlutterFlowModel<DatosEventoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SummaryRow.
  late SummaryRowModel summaryRowModel1;
  // Model for SummaryRow.
  late SummaryRowModel summaryRowModel2;
  // State field(s) for nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  // State field(s) for numero_personas widget.
  FocusNode? numeroPersonasFocusNode;
  TextEditingController? numeroPersonasTextController;
  String? Function(BuildContext, String?)?
      numeroPersonasTextControllerValidator;
  // State field(s) for numero_telefono widget.
  FocusNode? numeroTelefonoFocusNode;
  TextEditingController? numeroTelefonoTextController;
  String? Function(BuildContext, String?)?
      numeroTelefonoTextControllerValidator;
  // State field(s) for correo widget.
  FocusNode? correoFocusNode;
  TextEditingController? correoTextController;
  String? Function(BuildContext, String?)? correoTextControllerValidator;
  // State field(s) for descripcion widget.
  FocusNode? descripcionFocusNode;
  TextEditingController? descripcionTextController;
  String? Function(BuildContext, String?)? descripcionTextControllerValidator;

  @override
  void initState(BuildContext context) {
    summaryRowModel1 = createModel(context, () => SummaryRowModel());
    summaryRowModel2 = createModel(context, () => SummaryRowModel());
  }

  @override
  void dispose() {
    summaryRowModel1.dispose();
    summaryRowModel2.dispose();
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    numeroPersonasFocusNode?.dispose();
    numeroPersonasTextController?.dispose();

    numeroTelefonoFocusNode?.dispose();
    numeroTelefonoTextController?.dispose();

    correoFocusNode?.dispose();
    correoTextController?.dispose();

    descripcionFocusNode?.dispose();
    descripcionTextController?.dispose();
  }
}
