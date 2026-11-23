import '/components/form_field_widget.dart';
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
  // Model for FormField.
  late FormFieldModel formFieldModel1;
  // Model for FormField.
  late FormFieldModel formFieldModel2;
  // Model for FormField.
  late FormFieldModel formFieldModel3;
  // Model for FormField.
  late FormFieldModel formFieldModel4;

  @override
  void initState(BuildContext context) {
    summaryRowModel1 = createModel(context, () => SummaryRowModel());
    summaryRowModel2 = createModel(context, () => SummaryRowModel());
    formFieldModel1 = createModel(context, () => FormFieldModel());
    formFieldModel2 = createModel(context, () => FormFieldModel());
    formFieldModel3 = createModel(context, () => FormFieldModel());
    formFieldModel4 = createModel(context, () => FormFieldModel());
  }

  @override
  void dispose() {
    summaryRowModel1.dispose();
    summaryRowModel2.dispose();
    formFieldModel1.dispose();
    formFieldModel2.dispose();
    formFieldModel3.dispose();
    formFieldModel4.dispose();
  }
}
