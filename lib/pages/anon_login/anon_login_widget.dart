import '/components/onboarding_tap_walkthrough_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'anon_login_model.dart';
export 'anon_login_model.dart';

class AnonLoginWidget extends StatefulWidget {
  const AnonLoginWidget({super.key});

  static String routeName = 'anonLogin';
  static String routePath = 'anonLogin';

  @override
  State<AnonLoginWidget> createState() => _AnonLoginWidgetState();
}

class _AnonLoginWidgetState extends State<AnonLoginWidget> {
  late AnonLoginModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AnonLoginModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'anonLogin'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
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
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).onboardingObsidian,
          body: wrapWithModel(
            model: _model.onboardingTapWalkthroughModel,
            updateCallback: () => safeSetState(() {}),
            child: OnboardingTapWalkthroughWidget(
              isReplay: false,
            ),
          ),
        ),
      ),
    );
  }
}
