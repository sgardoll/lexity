import '/components/onboarding_tap_walkthrough_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'anon_login_widget.dart' show AnonLoginWidget;
import 'package:flutter/material.dart';

class AnonLoginModel extends FlutterFlowModel<AnonLoginWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for OnboardingTapWalkthrough.
  late OnboardingTapWalkthroughModel onboardingTapWalkthroughModel;

  @override
  void initState(BuildContext context) {
    onboardingTapWalkthroughModel =
        createModel(context, () => OnboardingTapWalkthroughModel());
  }

  @override
  void dispose() {
    onboardingTapWalkthroughModel.dispose();
  }
}
