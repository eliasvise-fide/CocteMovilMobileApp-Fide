import '/components/nav_menu_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'nav_menu2_widget.dart' show NavMenu2Widget;
import 'package:flutter/material.dart';

class NavMenu2Model extends FlutterFlowModel<NavMenu2Widget> {
  ///  State fields for stateful widgets in this component.

  // Model for NavMenuItem.
  late NavMenuItemModel navMenuItemModel1;
  // Model for NavMenuItem.
  late NavMenuItemModel navMenuItemModel2;
  // Model for NavMenuItem.
  late NavMenuItemModel navMenuItemModel3;
  // Model for NavMenuItem.
  late NavMenuItemModel navMenuItemModel4;
  // Model for NavMenuItem.
  late NavMenuItemModel navMenuItemModel5;
  // Model for NavMenuItem.
  late NavMenuItemModel navMenuItemModel6;

  @override
  void initState(BuildContext context) {
    navMenuItemModel1 = createModel(context, () => NavMenuItemModel());
    navMenuItemModel2 = createModel(context, () => NavMenuItemModel());
    navMenuItemModel3 = createModel(context, () => NavMenuItemModel());
    navMenuItemModel4 = createModel(context, () => NavMenuItemModel());
    navMenuItemModel5 = createModel(context, () => NavMenuItemModel());
    navMenuItemModel6 = createModel(context, () => NavMenuItemModel());
  }

  @override
  void dispose() {
    navMenuItemModel1.dispose();
    navMenuItemModel2.dispose();
    navMenuItemModel3.dispose();
    navMenuItemModel4.dispose();
    navMenuItemModel5.dispose();
    navMenuItemModel6.dispose();
  }
}
