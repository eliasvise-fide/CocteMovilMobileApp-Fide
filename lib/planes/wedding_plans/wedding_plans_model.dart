import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_card2/plan_card2_widget.dart';
import 'wedding_plans_widget.dart' show WeddingPlansWidget;
import 'package:flutter/material.dart';

class WeddingPlansModel extends FlutterFlowModel<WeddingPlansWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PlanCard.
  late PlanCard2Model planCardModel1;
  // Model for PlanCard.
  late PlanCard2Model planCardModel2;

  @override
  void initState(BuildContext context) {
    planCardModel1 = createModel(context, () => PlanCard2Model());
    planCardModel2 = createModel(context, () => PlanCard2Model());
  }

  @override
  void dispose() {
    planCardModel1.dispose();
    planCardModel2.dispose();
  }
}
