import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'lexity_card_shortcuts_model.dart';
export 'lexity_card_shortcuts_model.dart';

/// DSL component LexityCardShortcuts
class LexityCardShortcutsWidget extends StatefulWidget {
  const LexityCardShortcutsWidget({
    super.key,
    bool? practice,
  }) : practice = practice ?? false;

  final bool practice;

  @override
  State<LexityCardShortcutsWidget> createState() =>
      _LexityCardShortcutsWidgetState();
}

class _LexityCardShortcutsWidgetState extends State<LexityCardShortcutsWidget> {
  late LexityCardShortcutsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LexityCardShortcutsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).imageryClear,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).imageryNight,
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment:
                    (FFMainAxisAlignment.spaceBetween).flutterValue,
                crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    'Card shortcuts',
                    style: FlutterFlowTheme.of(context).titleLarge.override(
                          fontFamily: 'BlauerNue',
                          color: FlutterFlowTheme.of(context).imageryCream,
                          letterSpacing: 0.0,
                        ),
                  ),
                  MergeSemantics(
                      child: Semantics(
                    label: 'Close shortcuts',
                    child: FlutterFlowIconButton(
                      buttonSize: 44.0,
                      icon: Icon(
                        Icons.close,
                        color: FlutterFlowTheme.of(context).imageryCream,
                        size: 24.0,
                      ),
                      onPressed: () async {
                        logFirebaseEvent(
                            'LEXITY_CARD_SHORTCUTS_IconButton_ON_TAP');
                        logFirebaseEvent('IconButton_bottom_sheet');
                        Navigator.pop(context);
                      },
                    ),
                  )),
                ],
              ),
              FFButtonWidget(
                onPressed: () async {
                  logFirebaseEvent('LEXITY_CARD_SHORTCUTS_COMP_Button_ON_TAP');
                  logFirebaseEvent('Button_bottom_sheet');
                  Navigator.pop(context);
                  if (!widget.practice) {
                    logFirebaseEvent('Button_navigate_to');

                    context.pushNamed(SettingsWidget.routeName);
                  }
                },
                text: 'Settings',
                icon: Icon(
                  Icons.settings_outlined,
                  size: 20.0,
                ),
                options: FFButtonOptions(
                  height: 48.0,
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconColor: FlutterFlowTheme.of(context).imageryCream,
                  color: FlutterFlowTheme.of(context).imagerySurface,
                  textStyle: TextStyle(
                    color: FlutterFlowTheme.of(context).imageryCream,
                  ),
                  borderRadius: BorderRadius.circular(14.0),
                ),
              ),
              FFButtonWidget(
                onPressed: () async {
                  logFirebaseEvent('LEXITY_CARD_SHORTCUTS_COMP_Button_ON_TAP');
                  logFirebaseEvent('Button_bottom_sheet');
                  Navigator.pop(context);
                  if (!widget.practice) {
                    logFirebaseEvent('Button_navigate_to');

                    context.pushNamed(LikedWidget.routeName);
                  }
                },
                text: 'Saved words',
                icon: Icon(
                  Icons.favorite_border,
                  size: 20.0,
                ),
                options: FFButtonOptions(
                  height: 48.0,
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  iconColor: FlutterFlowTheme.of(context).imageryCream,
                  color: FlutterFlowTheme.of(context).imagerySurface,
                  textStyle: TextStyle(
                    color: FlutterFlowTheme.of(context).imageryCream,
                  ),
                  borderRadius: BorderRadius.circular(14.0),
                ),
              ),
            ].divide(SizedBox(height: 8.0)),
          ),
        ),
      ),
    );
  }
}
