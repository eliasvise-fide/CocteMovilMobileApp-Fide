import '/flutter_flow/flutter_flow_util.dart';
import '/planes/wedding_plan_card2/wedding_plan_card2_widget.dart';
import 'wedding_plans2_widget.dart' show WeddingPlans2Widget;
import 'package:flutter/material.dart';

class WeddingPlans2Model extends FlutterFlowModel<WeddingPlans2Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for WeddingPlanCard.
  late WeddingPlanCard2Model weddingPlanCardModel1;
  // Model for WeddingPlanCard.
  late WeddingPlanCard2Model weddingPlanCardModel2;

  @override
  void initState(BuildContext context) {
    weddingPlanCardModel1 = createModel(context, () => WeddingPlanCard2Model());
    weddingPlanCardModel2 = createModel(context, () => WeddingPlanCard2Model());
  }

  @override
  void dispose() {
    weddingPlanCardModel1.dispose();
    weddingPlanCardModel2.dispose();
  }
}
