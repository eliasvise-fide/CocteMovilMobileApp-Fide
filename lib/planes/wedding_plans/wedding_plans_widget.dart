import '/drawer/nav_menu/nav_menu_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/planes/wedding_plan_card2/wedding_plan_card2_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'wedding_plans_model.dart';
export 'wedding_plans_model.dart';

/// Create New Page: WeddingPlansPage
/// General Style
///
/// The page should follow the same visual identity already used in
/// PolishedMobileHomePage:
///
/// Background color: #171719
/// Primary accent color: #E0D23E
/// Cards: dark gray (#38383A)
/// Text: white
/// Modern premium look
/// Mobile-first layout
/// Width responsive for web and mobile
/// Header Section
///
/// Reuse the same header style from PolishedMobileHomePage.
///
/// Header should contain:
///
/// Left: Menu Icon
/// Center: "CÓCTEL MÓVIL"
/// Right: Circular profile avatar with initials "AR"
///
/// Background:
///
/// Color #171719
///
/// Below the header create a title section:
///
/// Title: "Planes Para Eventos"
///
/// Subtitle: "Planes para Bodas"
///
/// Display a gold divider line below the subtitle.
///
/// Main Content
///
/// Add a vertical scrollable Column.
///
/// Create 2 wedding plan cards.
///
/// Plan Card 1
///
/// Card style:
///
/// Background #38383A
/// Border Radius 16
/// Padding 16
/// Elevation subtle
///
/// Image on left side.
///
/// Image category:
///
/// Elegant wedding cocktail bar.
///
/// Right side content:
///
/// Title: Plan Boda #1
///
/// Details:
///
/// 100 Personas
/// ₡150,000
/// 15 shots de cortesía
/// 6 horas de servicio
///
/// Cocktails included:
///
/// Left column:
///
/// Michelada
/// Piña Colada
/// Dirty Margarita
/// Tequila
///
/// Right column:
///
/// Daiquiri
/// Bellini
/// Bloody Mary
/// Espresso Martini
/// Plan Card 2
///
/// Same style as Plan 1.
///
/// Title: Plan Boda #2
///
/// Details:
///
/// 150 Personas
/// ₡185,000
/// 30 shots de cortesía
/// 6 horas de servicio
///
/// Cocktails included:
///
/// Left column:
///
/// Michelada
/// Piña Colada
/// Dirty Margarita
/// Tequila
///
/// Right column:
///
/// Daiquiri
/// Bellini
/// Bloody Mary
/// Espresso Martini
/// Reservation Button
///
/// Below the plan cards add a centered button.
///
/// Properties:
///
/// Text: "Reservar"
/// Background Color: #E0D23E
/// Text Color: #171719
/// Border Radius: 24
///
/// Action:
///
/// Placeholder action only for now.
/// Category Navigation Section
///
/// At the bottom create a container with rounded corners.
///
/// Container:
///
/// Background #38383A
/// Radius 16
///
/// Add three full-width buttons:
///
/// Button 1
///
/// Text: "Planes Boda"
///
/// State: Selected
///
/// Style:
///
/// Background #E0D23E
/// Text #171719
/// Button 2
///
/// Text: "Planes Cumpleaños"
///
/// State: Not selected
///
/// Style:
///
/// Background #171719
/// Text White
///
/// Action: Navigate to BirthdayPlansPage (create placeholder destination if
/// page does not exist).
///
/// Button 3
///
/// Text: "Planes Familiares"
///
/// State: Not selected
///
/// Style:
///
/// Background #171719
/// Text White
///
/// Action: Navigate to FamilyPlansPage (create placeholder destination if
/// page does not exist).
///
/// Page Structure
///
/// Scaffold
///
/// SafeArea
/// Column
/// Header
/// Expanded
/// SingleChildScrollView
/// Title Section
/// Plan Card #1
/// Plan Card #2
/// Reservar Button
/// Navigation Container
///
/// Spacing:
///
/// 16px between card contents
/// 24px page padding
/// 32px between major sections
///
/// Use a reusable component called WeddingPlanCard with parameters:
///
/// planTitle
/// peopleCount
/// price
/// courtesyShots
/// serviceHours
/// imageUrl
/// cocktailList
///
/// so future wedding plans can be added without redesigning the page.
class WeddingPlansWidget extends StatefulWidget {
  const WeddingPlansWidget({super.key});

  static String routeName = 'WeddingPlans';
  static String routePath = '/weddingPlans';

  @override
  State<WeddingPlansWidget> createState() => _WeddingPlansWidgetState();
}

class _WeddingPlansWidgetState extends State<WeddingPlansWidget> {
  late WeddingPlansModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WeddingPlansModel());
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
              decoration: BoxDecoration(
                color: Color(0xFF171719),
                shape: BoxShape.rectangle,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                    child: Container(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            fillColor: Colors.transparent,
                            icon: Icon(
                              Icons.menu_rounded,
                              color: Colors.white,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              scaffoldKey.currentState!.openDrawer();
                            },
                          ),
                          Text(
                            'CÓCTEL MÓVIL',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w800,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                  lineHeight: 1.4,
                                ),
                          ),
                          Container(
                            width: 36.0,
                            height: 36.0,
                            decoration: BoxDecoration(
                              color: Color(0xFFE0D23E),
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
                                    color: Color(0xFF171719),
                                    fontSize: 13.68,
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
                  Container(
                    height: 1.0,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.rectangle,
                    ),
                  ),
                ],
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
                                        .headlineSmall
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                  Text(
                                    'Planes para Bodas',
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFFE0D23E),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 4.0, 0.0, 0.0),
                                    child: Container(
                                      child: Container(
                                        width: 60.0,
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
                                model: _model.weddingPlanCardModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: WeddingPlanCard2Widget(
                                  imageUrl:
                                      'https://dimg.dreamflow.cloud/v1/image/elegant%20wedding%20cocktail%20bar%20gold%20accents',
                                  planTitle: 'Plan Boda #1',
                                  peopleCount: '100 Personas',
                                  price: '₡150,000',
                                  courtesyShots: '15 shots',
                                  serviceHours: '6 horas de servicio',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.weddingPlanCardModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: WeddingPlanCard2Widget(
                                  imageUrl:
                                      'https://dimg.dreamflow.cloud/v1/image/luxury%20wedding%20reception%20bar%20cocktails',
                                  planTitle: 'Plan Boda #2',
                                  peopleCount: '150 Personas',
                                  price: '₡185,000',
                                  courtesyShots: '30 shots',
                                  serviceHours: '6 horas de servicio',
                                ),
                              ),
                              Container(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Container(
                                  width: 0.0,
                                  height: 0.0,
                                ),
                              ),
                            ].divide(SizedBox(height: 24.0)),
                          ),
                        ),
                      ),
                      Container(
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
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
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
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF38383A),
                            borderRadius: BorderRadius.circular(12.0),
                            shape: BoxShape.rectangle,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Container(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  FFButtonWidget(
                                    onPressed: () async {
                                      context.pushNamed(
                                          FamilyPlansWidget.routeName);
                                    },
                                    text: 'Planes Familiares',
                                    options: FFButtonOptions(
                                      height: 48.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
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
                                    onPressed: () {
                                      print('Button pressed ...');
                                    },
                                    text: 'Planes Boda',
                                    options: FFButtonOptions(
                                      height: 48.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          16.0, 0.0, 16.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondary,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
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
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color: FlutterFlowTheme.of(context)
                                          .secondary,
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
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(),
          ],
        ),
      ),
    );
  }
}
