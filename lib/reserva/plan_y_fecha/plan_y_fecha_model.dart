import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_card3/plan_card3_widget.dart';
import '/index.dart';
import 'plan_y_fecha_widget.dart' show PlanYFechaWidget;
import 'package:flutter/material.dart';

class PlanYFechaModel extends FlutterFlowModel<PlanYFechaWidget> {
  ///  Local state fields for this page.

  String? selectedService;

  ///  State fields for stateful widgets in this page.

  // Model for PlanCard.
  late PlanCard3Model planCardModel1;
  // Model for PlanCard.
  late PlanCard3Model planCardModel2;
  // Model for PlanCard.
  late PlanCard3Model planCardModel3;
  // State field(s) for Calendar widget.
  DateTime? calendarSelectedDay;

  @override
  void initState(BuildContext context) {
    planCardModel1 = createModel(context, () => PlanCard3Model());
    planCardModel2 = createModel(context, () => PlanCard3Model());
    planCardModel3 = createModel(context, () => PlanCard3Model());
  }

  @override
  void dispose() {
    planCardModel1.dispose();
    planCardModel2.dispose();
    planCardModel3.dispose();
  }
}
