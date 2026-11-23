import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/planes/plan_card2/plan_card2_widget.dart';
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
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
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
                        onPressed: () {
                          print('IconButton pressed ...');
                        },
                      ),
                      Text(
                        'CÓCTEL MÓVIL',
                        style:
                            FlutterFlowTheme.of(context).titleMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                  lineHeight: 1.4,
                                ),
                      ),
                      Container(
                        width: 36.0,
                        height: 36.0,
                        decoration: BoxDecoration(
                          color: Color(0xFF38383A),
                          shape: BoxShape.circle,
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Text(
                          'AR',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFFE0D23E),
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
            ),
            Container(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 12.0),
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Planes Para Eventos',
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                              color: Color(0xFFE0D23E),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                              lineHeight: 1.4,
                            ),
                      ),
                      Text(
                        'Planes para Bodas',
                        style: FlutterFlowTheme.of(context)
                            .headlineMedium
                            .override(
                              font: GoogleFonts.interTight(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                              color: Colors.white,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .fontStyle,
                              lineHeight: 1.4,
                            ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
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
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              wrapWithModel(
                                model: _model.planCardModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: PlanCard2Widget(
                                  imageDesc:
                                      'https://dimg.dreamflow.cloud/v1/image/Elegant%20wedding%20cocktail%20bar%20with%20white%20flowers',
                                  title: 'Plan Boda #1',
                                  people: '100 Personas',
                                  price: '₡150,000',
                                  shots: '15 shots de cortesía',
                                  duration: '6 horas de servicio',
                                ),
                              ),
                              wrapWithModel(
                                model: _model.planCardModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: PlanCard2Widget(
                                  imageDesc:
                                      'https://dimg.dreamflow.cloud/v1/image/Luxury%20wedding%20bar%20setup%20with%20gold%20accents',
                                  title: 'Plan Boda #2',
                                  people: '150 Personas',
                                  price: '₡185,000',
                                  shots: '30 shots de cortesía',
                                  duration: '6 horas de servicio',
                                ),
                              ),
                              Container(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 8.0, 0.0, 32.0),
                                  child: Container(
                                    child: Container(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Container(
                                        width: 0.0,
                                        height: 0.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(height: 24.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: Color(0xFF38383A),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16.0),
                ),
                shape: BoxShape.rectangle,
              ),
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Container(
                  child: Container(
                    width: 0.0,
                    height: 0.0,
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
