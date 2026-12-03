import '/components/onboarding_tap_walkthrough_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'onboarding_widget.dart' show OnboardingWidget;
import 'package:flutter/material.dart';

class OnboardingModel extends FlutterFlowModel<OnboardingWidget> {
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
