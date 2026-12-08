import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/planes/plan_familiar1/plan_familiar1_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'family_plans_model.dart';
export 'family_plans_model.dart';

/// Create FamilyPlansPage
///
/// Create a new page called FamilyPlansPage for Cócte Móvil.
///
/// DESIGN GOAL
///
/// This page must be a visual information page focused on Planes Familiares.
///
/// Follow the attached reference layout very closely.
///
/// Do not redesign the page into a modern dashboard, card carousel, tab view,
/// pricing table, or marketplace interface.
///
/// The page should resemble a premium event catalog page with a dark elegant
/// appearance.
///
/// BRAND AND STYLE
///
/// Use the same visual identity already established in the application.
///
/// Colors:
///
/// Background: #171719
/// Panels/Cards: #4A4A4A
/// Secondary surfaces: #38383A
/// Accent Gold: #E0D23E
/// White text
/// Light gray secondary text
///
/// Avoid:
///
/// Blue accents
/// Purple accents
/// Material chips
/// Gradient cards
/// Floating cards
/// Overly modern dashboard layouts
///
/// Maintain a sophisticated cocktail-event aesthetic.
///
/// PAGE STRUCTURE
///
/// Create a vertically scrollable page.
///
/// Structure:
///
/// Header
///
/// Page Title Section
///
/// Family Plan Card #1
///
/// Family Plan Card #2
///
/// Reserve Button
///
/// Bottom Plan Navigation
///
/// HEADER
///
/// Reuse the existing application header style.
///
/// Top Row:
///
/// Left: Hamburger Menu Icon
///
/// Center: "CÓCTEL MÓVIL"
///
/// Right: Circular profile icon
///
/// Background:
///
/// #171719
///
/// Keep consistent with WeddingPlansPage.
///
/// TITLE SECTION
///
/// Display:
///
/// Title: "Planes Para Eventos"
///
/// Large elegant styling using white text.
///
/// Below title:
///
/// "Planes Familiares"
///
/// Text color: White
///
/// Add a thin horizontal gold divider underneath.
///
/// Divider color:
///
/// #E0D23E
///
/// Divider width: 100%
///
/// FAMILY PLAN CARD #1
///
/// Create a rectangular information card.
///
/// Card Style:
///
/// Background #4A4A4A
/// Small corner radius
/// Full width
/// Padding 16
///
/// Top Layout:
///
/// Horizontal Row
///
/// LEFT:
///
/// Family celebration image
///
/// Suggested image: Outdoor family gathering with cocktails.
///
/// Image size:
///
/// 100 x 100
///
/// RIGHT:
///
/// Vertical information section
///
/// Title:
///
/// "Plan Familiar #1"
///
/// Details:
///
/// 25 Personas
///
/// ₡30,000
///
/// 4 horas
///
/// Use simple text rows.
///
/// Cocktail List Section
///
/// Under the information area display 2 columns.
///
/// Left Column:
///
/// Michelada
/// Piña Colada
/// Dirty Margarita
/// Tequila
///
/// Right Column:
///
/// Daiquirí
/// Bellini
/// Bloody Mary
/// Espresso Martini
///
/// Use compact list styling.
///
/// FAMILY PLAN CARD #2
///
/// Same layout and styling as card 1.
///
/// Image:
///
/// Family toast or family cocktail celebration.
///
/// Title:
///
/// "Plan Familiar #2"
///
/// Details:
///
/// 15 Personas
///
/// ₡20,000
///
/// 4 horas
///
/// Cocktail List:
///
/// Left Column:
///
/// Michelada
/// Piña Colada
///
/// Right Column:
///
/// Daiquirí
/// Tequila
/// RESERVE BUTTON
///
/// Below all cards.
///
/// Centered.
///
/// Text:
///
/// "Reservar"
///
/// Style:
///
/// Width: 140
///
/// Height: 40
///
/// Background:
///
/// #E0D23E
///
/// Text Color:
///
/// #171719
///
/// Border Radius:
///
/// 20
///
/// Do not make full width.
///
/// Keep similar to reference.
///
/// Action:
///
/// No backend action required.
///
/// Visual prototype only.
///
/// BOTTOM PLAN NAVIGATION
///
/// Create a large rounded container at the bottom.
///
/// Container Style:
///
/// Background:
///
/// #38383A
///
/// Corner Radius:
///
/// 12
///
/// Padding:
///
/// 16
///
/// Full Width
///
/// Inside place 3 stacked buttons.
///
/// BUTTON 1
///
/// Text:
///
/// "Planes Boda"
///
/// Background:
///
/// #171719
///
/// Text:
///
/// White
///
/// Action:
///
/// Navigate to WeddingPlansPage
///
/// BUTTON 2
///
/// Text:
///
/// "Planes Cumpleaños"
///
/// Background:
///
/// #171719
///
/// Text:
///
/// White
///
/// Action:
///
/// Navigate to BirthdayPlansPage
///
/// BUTTON 3
///
/// Text:
///
/// "Planes Familiares"
///
/// Background:
///
/// #E0D23E
///
/// Text:
///
/// #171719
///
/// This is the currently selected page.
///
/// Action:
///
/// No navigation.
///
/// Stay on current page.
///
/// SPACING
///
/// 24px page padding
///
/// 16px between cards
///
/// 24px between sections
///
/// 24px above Reserve button
///
/// 24px above bottom navigation
///
/// IMPORTANT
///
/// Replicate the attached Family Plans mockup as closely as possible.
///
/// Use stacked rectangular plan cards.
///
/// Keep the Reserve button centered.
///
/// Keep the bottom plan selector visible.
///
/// Do not convert the navigation into tabs, chips, segmented controls,
/// carousels, side menus, accordions, or dropdown menus.
///
/// Maintain the same visual structure used in WeddingPlansPage for
/// consistency across all event categories.
class FamilyPlansWidget extends StatefulWidget {
  const FamilyPlansWidget({super.key});

  static String routeName = 'FamilyPlans';
  static String routePath = '/familyPlans';

  @override
  State<FamilyPlansWidget> createState() => _FamilyPlansWidgetState();
}

class _FamilyPlansWidgetState extends State<FamilyPlansWidget> {
  late FamilyPlansModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FamilyPlansModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFF171719),
        drawer: Drawer(
          elevation: 16.0,
          child: wrapWithModel(
            model: _model.navMenuModel,
            updateCallback: () => safeSetState(() {}),
            child: NavMenuWidget(),
          ),
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 64.0,
              decoration: BoxDecoration(
                color: Color(0xFF171719),
                shape: BoxShape.rectangle,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 12.0, 24.0, 12.0),
                child: Container(
                  child: Container(
                    height: 40.0,
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            scaffoldKey.currentState!.openDrawer();
                          },
                          child: Icon(
                            Icons.menu_rounded,
                            color: Colors.white,
                            size: 28.0,
                          ),
                        ),
                        Text(
                          'CÓCTEL MÓVIL',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                        Container(
                          width: 32.0,
                          height: 32.0,
                          decoration: BoxDecoration(
                            color: Color(0xFF38383A),
                            shape: BoxShape.circle,
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            'JD',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 12.16,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                  lineHeight: 1.4,
                                ),
                            overflow: TextOverflow.clip,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(24.0),
                        child: Container(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Planes Para Eventos',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          fontSize: 32.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                  Text(
                                    'Planes Familiares',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          fontSize: 20.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 8.0, 0.0, 0.0),
                                    child: Container(
                                      child: Container(
                                        height: 2.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFE0D23E),
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                              wrapWithModel(
                                model: _model.planCardModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: PlanFamiliar1Widget(
                                  imgDesc:
                                      'https://dimg.dreamflow.cloud/v1/image/Outdoor%20family%20gathering%20with%20cocktails',
                                  title: 'Plan Familiar #1',
                                  people: '25 Personas',
                                  price: '₡30,000',
                                  time: '4 horas',
                                  listLeft:
                                      'Michelada\nPiña Colada\nDirty Margarita\nTequila',
                                  listRight:
                                      'Daiquirí\nBellini\nBloody Mary\nEspresso Martini',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.planCardModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: PlanFamiliar1Widget(
                                  imgDesc:
                                      'https://dimg.dreamflow.cloud/v1/image/Family%20toast%20celebration',
                                  title: 'Plan Familiar #2',
                                  people: '15 Personas',
                                  price: '₡20,000',
                                  time: '4 horas',
                                  listLeft: 'Michelada\nPiña Colada',
                                  listRight: 'Daiquirí\nTequila',
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 24.0),
                                child: Container(),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 24.0),
                                child: Container(
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.center)
                                              .flutterValue,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              context.pushNamed(
                                                  PlanYFechaWidget.routeName);
                                            },
                                            text: 'Reservar',
                                            options: FFButtonOptions(
                                              width: 140.0,
                                              height: 40.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 0.0, 16.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Color(0xFFE0D23E),
                                              textStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    font:
                                                        GoogleFonts.interTight(
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Color(0xFF171719),
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                              elevation: 0.0,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 24.0)),
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFF38383A),
                          borderRadius: BorderRadius.circular(12.0),
                          shape: BoxShape.rectangle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                FFButtonWidget(
                                  onPressed: () {
                                    print('Button pressed ...');
                                  },
                                  text: 'Planes Familiares',
                                  options: FFButtonOptions(
                                    height: 48.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondary,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                FFButtonWidget(
                                  onPressed: () async {
                                    context.pushNamed(
                                        WeddingPlansWidget.routeName);
                                  },
                                  text: 'Planes Boda',
                                  options: FFButtonOptions(
                                    height: 48.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .tertiary,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                FFButtonWidget(
                                  onPressed: () async {
                                    context.pushNamed(
                                        BirthdayPlansWidget.routeName);
                                  },
                                  text: 'Planes Cumpleaños',
                                  options: FFButtonOptions(
                                    height: 48.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color:
                                        FlutterFlowTheme.of(context).secondary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .tertiary,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 0.0,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
