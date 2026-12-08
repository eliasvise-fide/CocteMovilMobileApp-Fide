import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/planes/plan_cumple1/plan_cumple1_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'birthday_plans_model.dart';
export 'birthday_plans_model.dart';

/// Create BirthdayPlansPage
///
/// Create a new page called BirthdayPlansPage for Cócte Móvil.
///
/// DESIGN GOAL
///
/// Create an informational page for birthday event packages.
///
/// The page must closely follow the attached reference design and maintain
/// visual consistency with:
///
/// WeddingPlansPage
/// FamilyPlansPage
///
/// This page is informational only and should not include checkout flows,
/// forms, APIs, databases, or backend logic.
///
/// BRAND AND STYLE
///
/// Use the same visual identity as the rest of the application.
///
/// Colors:
///
/// Background: #171719
/// Secondary background: #38383A
/// Plan cards: #4A4A4A
/// Accent gold: #E0D23E
/// White text
/// Light gray secondary text
///
/// Visual Style:
///
/// Elegant
/// Premium
/// Mobile-first
/// Cocktail service branding
/// Consistent with WeddingPlansPage and FamilyPlansPage
///
/// Do not use:
///
/// Blue accents
/// Purple accents
/// Material Design pricing cards
/// Dashboards
/// Tabs
/// Carousels
/// Accordions
/// PAGE STRUCTURE
///
/// Create a vertically scrollable page.
///
/// Sections in this exact order:
///
/// Header
/// Title Section
/// Birthday Plan Card #1
/// Birthday Plan Card #2
/// Reserve Button
/// Bottom Plan Navigation
/// HEADER
///
/// Reuse the existing application header.
///
/// Top Row:
///
/// Left: Hamburger Menu Icon
///
/// Center: "CÓCTEL MÓVIL"
///
/// Right: Circular Profile Icon
///
/// Background:
///
/// #171719
///
/// The header should match all other plan pages.
///
/// TITLE SECTION
///
/// Display:
///
/// Title:
///
/// "Planes Para Eventos"
///
/// Large typography.
///
/// Color:
///
/// White
///
/// Below:
///
/// "Planes Cumpleaños"
///
/// Color:
///
/// White
///
/// Add a thin divider underneath.
///
/// Divider:
///
/// Color: #E0D23E
///
/// Width: 100%
///
/// BIRTHDAY PLAN CARD #1
///
/// Create a rectangular card.
///
/// Card Style:
///
/// Background #4A4A4A
/// Border radius 4
/// Padding 16
/// Full width
///
/// Top Layout:
///
/// Horizontal Row
///
/// LEFT
///
/// Image:
///
/// Birthday cocktail celebration image.
///
/// Size:
///
/// 100 x 100
///
/// RIGHT
///
/// Information Column
///
/// Title:
///
/// "Plan Cumpleaños #1"
///
/// Details:
///
/// 35 Personas
///
/// ₡50,000
///
/// 5 shots de cortesía
///
/// 5 horas
///
/// Use simple text styling.
///
/// Cocktail List
///
/// Display below information section.
///
/// Two Columns.
///
/// Column One:
///
/// Bloody Mary
/// Piña Colada
/// Clamato
///
/// Column Two:
///
/// Daiquirí
/// Michelada
/// Martini
/// BIRTHDAY PLAN CARD #2
///
/// Repeat the same card design.
///
/// Image:
///
/// Birthday drink celebration image.
///
/// Title:
///
/// "Plan Cumpleaños #2"
///
/// Details:
///
/// 20 Personas
///
/// ₡23,000
///
/// 5 horas
///
/// Cocktail List
///
/// Column One:
///
/// Bloody Mary
/// Piña Colada
/// Clamato
///
/// Column Two:
///
/// Daiquirí
/// Michelada
/// RESERVE BUTTON
///
/// Place below all plan cards.
///
/// Centered horizontally.
///
/// Button Text:
///
/// "Reservar"
///
/// Style:
///
/// Width: 140
///
/// Height: 40
///
/// Background: #E0D23E
///
/// Text Color: #171719
///
/// Border Radius: 20
///
/// Do not make the button full width.
///
/// No backend functionality required.
///
/// Visual prototype only.
///
/// BOTTOM PLAN NAVIGATION
///
/// Create a large rounded container at the bottom.
///
/// Container Style:
///
/// Background: #38383A
///
/// Radius: 12
///
/// Padding: 16
///
/// Width: 100%
///
/// Inside place 3 full-width stacked buttons.
///
/// Spacing: 12px between buttons.
///
/// BUTTON 1
///
/// Text:
///
/// "Planes Boda"
///
/// Background: #171719
///
/// Text: White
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
/// Background: #E0D23E
///
/// Text:
///
/// #171719
///
/// This page is currently selected.
///
/// Action:
///
/// Stay on current page.
///
/// BUTTON 3
///
/// Text:
///
/// "Planes Familiares"
///
/// Background:
///
/// #171719
///
/// Text: White
///
/// Action:
///
/// Navigate to FamilyPlansPage
///
/// SPACING
/// 24px external page padding
/// 16px between cards
/// 24px between sections
/// 24px above Reserve button
/// 24px above bottom navigation
/// IMPORTANT
///
/// Replicate the attached Birthday Plans mockup as closely as possible.
///
/// Keep:
///
/// ✅ Rectangular information cards
///
/// ✅ Small image on the left
///
/// ✅ Information on the right
///
/// ✅ Cocktail list below
///
/// ✅ Centered reserve button
///
/// ✅ Bottom navigation selector
///
/// ✅ Gold highlight only for the active section
///
/// Maintain full visual consistency with WeddingPlansPage and FamilyPlansPage
/// so all three pages feel like part of the same event planning experience.
class BirthdayPlansWidget extends StatefulWidget {
  const BirthdayPlansWidget({super.key});

  static String routeName = 'BirthdayPlans';
  static String routePath = '/birthdayPlans';

  @override
  State<BirthdayPlansWidget> createState() => _BirthdayPlansWidgetState();
}

class _BirthdayPlansWidgetState extends State<BirthdayPlansWidget> {
  late BirthdayPlansModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BirthdayPlansModel());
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
        body: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFF171719),
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(24.0, 12.0, 24.0, 12.0),
                  child: Container(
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
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 18.0,
                                    letterSpacing: 1.2,
                                    fontWeight: FontWeight.bold,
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
                            'AR',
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
              Container(
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 8.0),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Planes Para Eventos',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    fontSize: 28.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                        Text(
                          'Planes Cumpleaños',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 12.0, 0.0, 0.0),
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
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    wrapWithModel(
                      model: _model.planCardModel1,
                      updateCallback: () => safeSetState(() {}),
                      child: PlanCumple1Widget(
                        imageDesc:
                            'https://dimg.dreamflow.cloud/v1/image/Luxury%20birthday%20cocktail%20celebration',
                        title: 'Plan Cumpleaños #1',
                        people: '35 Personas',
                        price: '₡50,000',
                        perks: '5 shots de cortesía',
                        hours: '5 horas',
                        col1: 'Bloody Mary\nPiña Colada\nClamato',
                        col2: 'Daiquirí\nMichelada\nMartini',
                      ),
                    ),
                    wrapWithModel(
                      model: _model.planCardModel2,
                      updateCallback: () => safeSetState(() {}),
                      child: PlanCumple1Widget(
                        imageDesc:
                            'https://dimg.dreamflow.cloud/v1/image/Intimate%20birthday%20drink%20celebration',
                        title: 'Plan Cumpleaños #2',
                        people: '20 Personas',
                        price: '₡23,000',
                        perks: '',
                        hours: '5 horas',
                        col1: 'Bloody Mary\nPiña Colada\nClamato',
                        col2: 'Daiquirí\nMichelada',
                      ),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
              ),
              Container(
                child: Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Container(
                    child: Container(
                      decoration: BoxDecoration(),
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.center).flutterValue,
                        children: [
                          Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: FFButtonWidget(
                              onPressed: () async {
                                context.pushNamed(PlanYFechaWidget.routeName);
                              },
                              text: 'Reservar',
                              options: FFButtonOptions(
                                width: 140.0,
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFFE0D23E),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF171719),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 40.0),
                child: Container(
                  child: Container(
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
                              onPressed: () async {
                                context.pushNamed(FamilyPlansWidget.routeName);
                              },
                              text: 'Planes Familiares',
                              options: FFButtonOptions(
                                height: 48.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).secondary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                context.pushNamed(WeddingPlansWidget.routeName);
                              },
                              text: 'Planes Boda',
                              options: FFButtonOptions(
                                height: 48.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).secondary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () {
                                print('Button pressed ...');
                              },
                              text: 'Planes Cumpleaños',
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
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
