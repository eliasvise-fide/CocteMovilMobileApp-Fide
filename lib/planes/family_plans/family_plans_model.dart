import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_card4/plan_card4_widget.dart';
import 'family_plans_widget.dart' show FamilyPlansWidget;
import 'package:flutter/material.dart';

class FamilyPlansModel extends FlutterFlowModel<FamilyPlansWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PlanCard.
  late PlanCard4Model planCardModel1;
  // Model for PlanCard.
  late PlanCard4Model planCardModel2;

  @override
  void initState(BuildContext context) {
    planCardModel1 = createModel(context, () => PlanCard4Model());
    planCardModel2 = createModel(context, () => PlanCard4Model());
  }

  @override
  void dispose() {
    planCardModel1.dispose();
    planCardModel2.dispose();
  }
}
