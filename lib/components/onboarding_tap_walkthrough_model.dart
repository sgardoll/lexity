import '/auth/firebase_auth/auth_util.dart';
import '/components/onboarding_card_back_preview/onboarding_card_back_preview_widget.dart';
import '/components/onboarding_hold_motion/onboarding_hold_motion_widget.dart';
import '/components/onboarding_notify_motion/onboarding_notify_motion_widget.dart';
import '/components/onboarding_swipe_motion/onboarding_swipe_motion_widget.dart';
import '/components/onboarding_tap_motion/onboarding_tap_motion_widget.dart';
import '/components/onboarding_word_card/onboarding_word_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding_tap_walkthrough_widget.dart'
    show OnboardingTapWalkthroughWidget;
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class OnboardingTapWalkthroughModel
    extends FlutterFlowModel<OnboardingTapWalkthroughWidget> {
  ///  Local state fields for this component.

  int? swipesTried = 0;

  bool? flippedCard = false;

  bool? heldCard = false;

  bool? notificationsEnabled = false;

  bool? finishing = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for onboardingPages widget.
  PageController? onboardingPagesController;

  int get onboardingPagesCurrentIndex => onboardingPagesController != null &&
          onboardingPagesController!.hasClients &&
          onboardingPagesController!.page != null
      ? onboardingPagesController!.page!.round()
      : 0;
  // Model for OnboardingWordCard.
  late OnboardingWordCardModel onboardingWordCardModel1;
  // State field(s) for SwipeableStack widget.
  late CardSwiperController swipeableStackController;
  // Model for OnboardingWordCard.
  late OnboardingWordCardModel onboardingWordCardModel2;
  // Model for OnboardingWordCard.
  late OnboardingWordCardModel onboardingWordCardModel3;
  // Model for OnboardingWordCard.
  late OnboardingWordCardModel onboardingWordCardModel4;
  // Model for OnboardingSwipeMotion.
  late OnboardingSwipeMotionModel onboardingSwipeMotionModel;
  // State field(s) for FlippableCard widget.
  final flippableCardController = FlipCardController();
  bool flippableCardIsFront = true;
  // Model for OnboardingWordCard.
  late OnboardingWordCardModel onboardingWordCardModel5;
  // Model for OnboardingCardBackPreview.
  late OnboardingCardBackPreviewModel onboardingCardBackPreviewModel;
  // Model for OnboardingTapMotion.
  late OnboardingTapMotionModel onboardingTapMotionModel;
  // Model for OnboardingWordCard.
  late OnboardingWordCardModel onboardingWordCardModel6;
  // Model for OnboardingHoldMotion.
  late OnboardingHoldMotionModel onboardingHoldMotionModel;
  // Model for OnboardingNotifyMotion.
  late OnboardingNotifyMotionModel onboardingNotifyMotionModel;

  @override
  void initState(BuildContext context) {
    onboardingWordCardModel1 =
        createModel(context, () => OnboardingWordCardModel());
    swipeableStackController = CardSwiperController();
    onboardingWordCardModel2 =
        createModel(context, () => OnboardingWordCardModel());
    onboardingWordCardModel3 =
        createModel(context, () => OnboardingWordCardModel());
    onboardingWordCardModel4 =
        createModel(context, () => OnboardingWordCardModel());
    onboardingSwipeMotionModel =
        createModel(context, () => OnboardingSwipeMotionModel());
    onboardingWordCardModel5 =
        createModel(context, () => OnboardingWordCardModel());
    onboardingCardBackPreviewModel =
        createModel(context, () => OnboardingCardBackPreviewModel());
    onboardingTapMotionModel =
        createModel(context, () => OnboardingTapMotionModel());
    onboardingWordCardModel6 =
        createModel(context, () => OnboardingWordCardModel());
    onboardingHoldMotionModel =
        createModel(context, () => OnboardingHoldMotionModel());
    onboardingNotifyMotionModel =
        createModel(context, () => OnboardingNotifyMotionModel());
  }

  @override
  void dispose() {
    onboardingWordCardModel1.dispose();
    swipeableStackController.dispose();
    onboardingWordCardModel2.dispose();
    onboardingWordCardModel3.dispose();
    onboardingWordCardModel4.dispose();
    onboardingSwipeMotionModel.dispose();
    onboardingWordCardModel5.dispose();
    onboardingCardBackPreviewModel.dispose();
    onboardingTapMotionModel.dispose();
    onboardingWordCardModel6.dispose();
    onboardingHoldMotionModel.dispose();
    onboardingNotifyMotionModel.dispose();
  }

  /// Action blocks.
  Future finishOnboarding(BuildContext context) async {
    if (finishing!) {
      return;
    }
    logFirebaseEvent('finishOnboarding_update_component_state');
    finishing = true;
    updatePage(() {});
    if (widget!.isReplay) {
      logFirebaseEvent('finishOnboarding_navigate_back');
      context.pop();
    } else {
      logFirebaseEvent('finishOnboarding_action_block');
      await signInGuest(context);
      if (loggedIn) {
        logFirebaseEvent('finishOnboarding_navigate_to');

        context.goNamed(
          StartWidget.routeName,
          extra: <String, dynamic>{
            '__transition_info__': TransitionInfo(
              hasTransition: true,
              transitionType: PageTransitionType.fade,
            ),
          },
        );
      } else {
        logFirebaseEvent('finishOnboarding_update_component_state');
        finishing = false;
        updatePage(() {});
        logFirebaseEvent('finishOnboarding_show_snack_bar');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Could not start a guest session. Check your connection and try again.',
              style: TextStyle(),
            ),
            duration: Duration(milliseconds: 4000),
          ),
        );
      }
    }
  }

  Future signInGuest(BuildContext context) async {
    logFirebaseEvent('signInGuest_auth');
    GoRouter.of(context).prepareAuthEvent();
    final user = await authManager.signInAnonymously(context);
    if (user == null) {
      return;
    }
  }
}
