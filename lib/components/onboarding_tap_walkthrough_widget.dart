import '/components/lexity_card_shortcuts/lexity_card_shortcuts_widget.dart';
import '/components/onboarding_card_back_preview/onboarding_card_back_preview_widget.dart';
import '/components/onboarding_hold_motion/onboarding_hold_motion_widget.dart';
import '/components/onboarding_notify_motion/onboarding_notify_motion_widget.dart';
import '/components/onboarding_swipe_motion/onboarding_swipe_motion_widget.dart';
import '/components/onboarding_tap_motion/onboarding_tap_motion_widget.dart';
import '/components/onboarding_word_card/onboarding_word_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_swipeable_stack.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/permissions_util.dart';
import 'dart:math' as math;
import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'onboarding_tap_walkthrough_model.dart';
export 'onboarding_tap_walkthrough_model.dart';

class OnboardingTapWalkthroughWidget extends StatefulWidget {
  const OnboardingTapWalkthroughWidget({
    super.key,
    bool? isReplay,
  }) : isReplay = isReplay ?? false;

  final bool isReplay;

  @override
  State<OnboardingTapWalkthroughWidget> createState() =>
      _OnboardingTapWalkthroughWidgetState();
}

class _OnboardingTapWalkthroughWidgetState
    extends State<OnboardingTapWalkthroughWidget>
    with TickerProviderStateMixin {
  late OnboardingTapWalkthroughModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardingTapWalkthroughModel());

    animationsMap.addAll({
      'containerOnPageLoadAnimation1': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2800.0.ms,
            begin: Offset(0.0, 4.0),
            end: Offset(-4.0, -4.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2800.0.ms,
            begin: Offset(0.0, -4.0),
            end: Offset(4.0, 4.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation3': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2400.0.ms,
            begin: Offset(0.0, 5.0),
            end: Offset(0.0, -6.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation4': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1350.0.ms,
            begin: Offset(10.0, 4.0),
            end: Offset(22.0, 0.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation5': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 1200.0.ms,
            begin: Offset(0.6, 0.6),
            end: Offset(1.75, 1.75),
          ),
          FadeEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 1200.0.ms,
            begin: 0.9,
            end: 0.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation6': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(1.0, 1.0),
            end: Offset(0.82, 0.82),
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.0, -3.0),
            end: Offset(0.0, 3.0),
          ),
        ],
      ),
      'containerOnPageLoadAnimation7': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: Offset(1.0, 1.0),
            end: Offset(0.975, 0.975),
          ),
        ],
      ),
      'containerOnPageLoadAnimation8': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: Offset(0.72, 0.72),
            end: Offset(1.35, 1.35),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: 0.25,
            end: 0.9,
          ),
        ],
      ),
      'containerOnPageLoadAnimation9': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: Offset(0.85, 0.85),
            end: Offset(1.12, 1.12),
          ),
        ],
      ),
      'containerOnPageLoadAnimation10': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: Offset(1.0, 1.0),
            end: Offset(0.86, 0.86),
          ),
        ],
      ),
      'containerOnPageLoadAnimation11': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: Offset(0.0, 14.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1700.0.ms,
            begin: 0.82,
            end: 1.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation12': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 2400.0.ms,
            begin: Offset(0.0, -3.0),
            end: Offset(0.0, 3.0),
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: _model.onboardingPagesController ??=
            PageController(initialPage: 0),
        scrollDirection: Axis.horizontal,
        children: [
          Stack(
            alignment: AlignmentDirectional(0.0, 0.0),
            children: [
              Image.asset(
                'assets/images/onboarding-hero-bg.jpg',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).onboardingVignetteTop,
                      FlutterFlowTheme.of(context).imageryClear,
                      FlutterFlowTheme.of(context).onboardingVignetteMid,
                      FlutterFlowTheme.of(context).onboardingVignetteBottom
                    ],
                    stops: [0.0, 0.25, 0.6, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
              ),
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.spaceBetween).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        0,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        1,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        2,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        3,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        4,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryCream,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(5.0),
                                        child: Image.asset(
                                          'assets/images/5c-transbg.png',
                                          width: 20.0,
                                          height: 20.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      'LEXITY',
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            fontFamily: 'BlauerNue',
                                            color: FlutterFlowTheme.of(context)
                                                .imageryCream,
                                            letterSpacing: 2.2,
                                          ),
                                    ),
                                  ].divide(SizedBox(width: 10.0)),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent('Container_action_block');
                                    await _model.finishOnboarding(context);
                                  },
                                  child: Container(
                                    height: 44.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassDark,
                                      borderRadius: BorderRadius.circular(22.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlassBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          14.0, 0.0, 14.0, 0.0),
                                      child: Text(
                                        widget.isReplay ? 'Close' : 'Skip',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'BlauerNue',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imageryCream,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Stack(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Transform.translate(
                                    offset: Offset(-66.0, 14.0),
                                    child: Transform.rotate(
                                      angle: -9.0 * (math.pi / 180),
                                      child: Opacity(
                                        opacity: 0.88,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                          child: Container(
                                            width: 174.0,
                                            height: 242.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imagerySurface,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .onboardingGlassBorder,
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                Image.asset(
                                                  'assets/images/lexity-word-anomie.png',
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  fit: BoxFit.cover,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ).animateOnPageLoad(animationsMap[
                                            'containerOnPageLoadAnimation1']!),
                                      ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Transform.translate(
                                    offset: Offset(66.0, 14.0),
                                    child: Transform.rotate(
                                      angle: 9.0 * (math.pi / 180),
                                      child: Opacity(
                                        opacity: 0.88,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20.0),
                                          child: Container(
                                            width: 174.0,
                                            height: 242.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imagerySurface,
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .onboardingGlassBorder,
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                Image.asset(
                                                  'assets/images/lexity-petrichor-neon-noir.jpg',
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  fit: BoxFit.cover,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ).animateOnPageLoad(animationsMap[
                                            'containerOnPageLoadAnimation2']!),
                                      ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24.0),
                                    child: Container(
                                      width: 224.0,
                                      height: 304.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imagerySurface,
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 28.0,
                                            color: FlutterFlowTheme.of(context)
                                                .onboardingShadow,
                                            offset: Offset(
                                              0.0,
                                              14.0,
                                            ),
                                          )
                                        ],
                                        borderRadius:
                                            BorderRadius.circular(24.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .onboardingGlassBorder,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Stack(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        children: [
                                          Image.asset(
                                            'assets/images/onboarding-card-yugen.jpg',
                                            width: double.infinity,
                                            height: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                          wrapWithModel(
                                            model:
                                                _model.onboardingWordCardModel1,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: OnboardingWordCardWidget(
                                              term: 'Yūgen',
                                              pronunciation: '/yoo-gen/',
                                              partOfSpeech: 'noun',
                                              definition:
                                                  'A profound, quiet awareness of the beauty of the universe.',
                                              language: 'JAPANESE',
                                              showDefinition: true,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ).animateOnPageLoad(animationsMap[
                                      'containerOnPageLoadAnimation3']!),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingMintSoft,
                                    borderRadius: BorderRadius.circular(16.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingMintGlow,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 5.0, 10.0, 5.0),
                                    child: Text(
                                      'DAILY RARE WORDS',
                                      style: FlutterFlowTheme.of(context)
                                          .onboardingEyebrow
                                          .override(
                                            fontFamily: 'BlauerNue',
                                            color: FlutterFlowTheme.of(context)
                                                .imageryMint,
                                            fontSize: 11.0,
                                            letterSpacing: 1.6,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ),
                                Text(
                                  'Every word is a world.',
                                  style: FlutterFlowTheme.of(context)
                                      .displaySmall
                                      .override(
                                        fontFamily: 'Gendy',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryCream,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.08,
                                      ),
                                ),
                                Text(
                                  'Discover one extraordinary word a day — brought to life with original artwork, audio, and stories.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'BlauerNue',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMuted,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 8.0)),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent(
                                    'ONBOARDING_TAP_WALKTHROUGH_Button_ON_TAP');
                                logFirebaseEvent('Button_page_view');
                                await _model.onboardingPagesController
                                    ?.nextPage(
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.ease,
                                );
                              },
                              text: 'Begin the tour',
                              icon: Icon(
                                Icons.arrow_forward_rounded,
                                size: 19.0,
                              ),
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 52.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconAlignment: IconAlignment.end,
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconColor:
                                    FlutterFlowTheme.of(context).imageryNight,
                                color: FlutterFlowTheme.of(context).imageryMint,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: 'BlauerNue',
                                      color: FlutterFlowTheme.of(context)
                                          .imageryNight,
                                      letterSpacing: 0.0,
                                    ),
                                borderRadius: BorderRadius.circular(26.0),
                              ),
                            ),
                          ].divide(SizedBox(height: 18.0)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Stack(
            alignment: AlignmentDirectional(0.0, 0.0),
            children: [
              Image.asset(
                'assets/images/onboarding-swipe-bg.jpg',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).onboardingVignetteTop,
                      FlutterFlowTheme.of(context).imageryClear,
                      FlutterFlowTheme.of(context).onboardingVignetteMid,
                      FlutterFlowTheme.of(context).onboardingVignetteBottom
                    ],
                    stops: [0.0, 0.25, 0.6, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
              ),
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.spaceBetween).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        0,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        1,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        2,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        3,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        4,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassBorder,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 6.0, 12.0, 6.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.swipe_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .imageryMint,
                                          size: 14.0,
                                        ),
                                        Text(
                                          '01 / 04  ·  SWIPE',
                                          style: FlutterFlowTheme.of(context)
                                              .onboardingEyebrow
                                              .override(
                                                fontFamily: 'BlauerNue',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryCream,
                                                fontSize: 11.0,
                                                letterSpacing: 1.3,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent('Container_action_block');
                                    await _model.finishOnboarding(context);
                                  },
                                  child: Container(
                                    height: 44.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassDark,
                                      borderRadius: BorderRadius.circular(22.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlassBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          14.0, 0.0, 14.0, 0.0),
                                      child: Text(
                                        widget.isReplay ? 'Close' : 'Skip',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'BlauerNue',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imageryCream,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.center).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 306.0,
                                  child: Stack(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    children: [
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Transform.rotate(
                                          angle: 5.0 * (math.pi / 180),
                                          child: Opacity(
                                            opacity: 0.72,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(24.0),
                                              child: Container(
                                                width: 240.0,
                                                height: 244.0,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .imagerySurface,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          24.0),
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .onboardingGlassBorder,
                                                    width: 1.0,
                                                  ),
                                                ),
                                                child: Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  children: [
                                                    Image.asset(
                                                      'assets/images/lexity-petrichor-neon-noir.jpg',
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ).animateOnPageLoad(animationsMap[
                                                'containerOnPageLoadAnimation4']!),
                                          ),
                                        ),
                                      ),
                                      FlutterFlowSwipeableStack(
                                        onSwipeFn: (swipeableStackIndex) async {
                                          logFirebaseEvent(
                                              'ONBOARDING_TAP_WALKTHROUGH_SwipeableStac');
                                          logFirebaseEvent(
                                              'SwipeableStack_haptic_feedback');
                                          HapticFeedback.mediumImpact();
                                          logFirebaseEvent(
                                              'SwipeableStack_update_component_state');
                                          _model.swipesTried =
                                              _model.swipesTried! + 1;
                                          safeSetState(() {});
                                        },
                                        onLeftSwipe: (swipeableStackIndex) {},
                                        onRightSwipe: (swipeableStackIndex) {},
                                        onUpSwipe: (swipeableStackIndex) {},
                                        onDownSwipe: (swipeableStackIndex) {},
                                        itemBuilder: (context, index) {
                                          return [
                                            () => Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            24.0),
                                                    child: Container(
                                                      width: 256.0,
                                                      height: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .imagerySurface,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            blurRadius: 24.0,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .onboardingShadow,
                                                            offset: Offset(
                                                              0.0,
                                                              12.0,
                                                            ),
                                                          )
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(24.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .onboardingGlassBorder,
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                      child: Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/lexity-word-anomie.png',
                                                            width:
                                                                double.infinity,
                                                            height:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                          ),
                                                          wrapWithModel(
                                                            model: _model
                                                                .onboardingWordCardModel2,
                                                            updateCallback: () =>
                                                                safeSetState(
                                                                    () {}),
                                                            child:
                                                                OnboardingWordCardWidget(
                                                              term: 'Anomie',
                                                              pronunciation:
                                                                  '/AN-uh-mee/',
                                                              partOfSpeech:
                                                                  'noun',
                                                              definition:
                                                                  'A sense of drift when familiar social moorings dissolve.',
                                                              language:
                                                                  'FRENCH',
                                                              showDefinition:
                                                                  true,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            () => Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            24.0),
                                                    child: Container(
                                                      width: 256.0,
                                                      height: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .imagerySurface,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            blurRadius: 24.0,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .onboardingShadow,
                                                            offset: Offset(
                                                              0.0,
                                                              12.0,
                                                            ),
                                                          )
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(24.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .onboardingGlassBorder,
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                      child: Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/lexity-petrichor-neon-noir.jpg',
                                                            width:
                                                                double.infinity,
                                                            height:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                          ),
                                                          wrapWithModel(
                                                            model: _model
                                                                .onboardingWordCardModel3,
                                                            updateCallback: () =>
                                                                safeSetState(
                                                                    () {}),
                                                            child:
                                                                OnboardingWordCardWidget(
                                                              term: 'Petrichor',
                                                              pronunciation:
                                                                  '/PET-ri-kor/',
                                                              partOfSpeech:
                                                                  'noun',
                                                              definition:
                                                                  'The warm, earthy scent rising when rain falls on dry stone.',
                                                              language: 'GREEK',
                                                              showDefinition:
                                                                  true,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            () => Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            24.0),
                                                    child: Container(
                                                      width: 256.0,
                                                      height: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .imagerySurface,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            blurRadius: 24.0,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .onboardingShadow,
                                                            offset: Offset(
                                                              0.0,
                                                              12.0,
                                                            ),
                                                          )
                                                        ],
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(24.0),
                                                        border: Border.all(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .onboardingGlassBorder,
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                      child: Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        children: [
                                                          Image.asset(
                                                            'assets/images/lexity-word-tarantism.png',
                                                            width:
                                                                double.infinity,
                                                            height:
                                                                double.infinity,
                                                            fit: BoxFit.cover,
                                                          ),
                                                          wrapWithModel(
                                                            model: _model
                                                                .onboardingWordCardModel4,
                                                            updateCallback: () =>
                                                                safeSetState(
                                                                    () {}),
                                                            child:
                                                                OnboardingWordCardWidget(
                                                              term: 'Tarantism',
                                                              pronunciation:
                                                                  '/TAR-uhn-tiz-uhm/',
                                                              partOfSpeech:
                                                                  'noun',
                                                              definition:
                                                                  'An irresistible, ecstatic urge to dance away melancholy.',
                                                              language:
                                                                  'ITALIAN',
                                                              showDefinition:
                                                                  true,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                          ][index]();
                                        },
                                        itemCount: 3,
                                        controller:
                                            _model.swipeableStackController,
                                        loop: true,
                                        cardDisplayCount: 1,
                                        scale: 0.94,
                                        allowedSwipeDirection:
                                            AllowedSwipeDirection.symmetric(
                                                horizontal: true),
                                      ),
                                    ],
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.onboardingSwipeMotionModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: OnboardingSwipeMotionWidget(
                                    completed: _model.swipesTried! > 0,
                                  ),
                                ),
                              ].divide(SizedBox(height: 14.0)),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Drift to the next word',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .override(
                                        fontFamily: 'Gendy',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryCream,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.1,
                                      ),
                                ),
                                Text(
                                  'Swipe any card left or right to glide effortlessly into another rare word.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'BlauerNue',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMuted,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                MergeSemantics(
                                    child: Semantics(
                                  label: 'Back to welcome',
                                  child: FlutterFlowIconButton(
                                    borderColor: FlutterFlowTheme.of(context)
                                        .onboardingGlassBorder,
                                    borderRadius: 26.0,
                                    borderWidth: 1.0,
                                    buttonSize: 52.0,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    icon: Icon(
                                      Icons.arrow_back,
                                      color: FlutterFlowTheme.of(context)
                                          .imageryCream,
                                      size: 22.0,
                                    ),
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_IconButton_ON');
                                      logFirebaseEvent('IconButton_page_view');
                                      await _model.onboardingPagesController
                                          ?.previousPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    },
                                  ),
                                )),
                                Expanded(
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Button_ON_TAP');
                                      logFirebaseEvent('Button_page_view');
                                      await _model.onboardingPagesController
                                          ?.nextPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    },
                                    text: 'Next',
                                    icon: Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 19.0,
                                    ),
                                    options: FFButtonOptions(
                                      height: 52.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconAlignment: IconAlignment.end,
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: FlutterFlowTheme.of(context)
                                          .imageryNight,
                                      color: FlutterFlowTheme.of(context)
                                          .imageryMint,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'BlauerNue',
                                            color: FlutterFlowTheme.of(context)
                                                .imageryNight,
                                            letterSpacing: 0.0,
                                          ),
                                      borderRadius: BorderRadius.circular(26.0),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Stack(
            alignment: AlignmentDirectional(0.0, 0.0),
            children: [
              Image.asset(
                'assets/images/onboarding-tap-bg.jpg',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).onboardingVignetteTop,
                      FlutterFlowTheme.of(context).imageryClear,
                      FlutterFlowTheme.of(context).onboardingVignetteMid,
                      FlutterFlowTheme.of(context).onboardingVignetteBottom
                    ],
                    stops: [0.0, 0.25, 0.6, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
              ),
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.spaceBetween).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        0,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        1,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        2,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        3,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        4,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassBorder,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 6.0, 12.0, 6.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.touch_app_outlined,
                                          color: FlutterFlowTheme.of(context)
                                              .imageryMint,
                                          size: 14.0,
                                        ),
                                        Text(
                                          '02 / 04  ·  TAP',
                                          style: FlutterFlowTheme.of(context)
                                              .onboardingEyebrow
                                              .override(
                                                fontFamily: 'BlauerNue',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryCream,
                                                fontSize: 11.0,
                                                letterSpacing: 1.3,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent('Container_action_block');
                                    await _model.finishOnboarding(context);
                                  },
                                  child: Container(
                                    height: 44.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassDark,
                                      borderRadius: BorderRadius.circular(22.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlassBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          14.0, 0.0, 14.0, 0.0),
                                      child: Text(
                                        widget.isReplay ? 'Close' : 'Skip',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'BlauerNue',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imageryCream,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.center).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 306.0,
                                  child: Stack(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    children: [
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Container(
                                          width: 256.0,
                                          height: 306.0,
                                          decoration: BoxDecoration(
                                            boxShadow: [
                                              BoxShadow(
                                                blurRadius: 26.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .onboardingShadow,
                                                offset: Offset(
                                                  0.0,
                                                  12.0,
                                                ),
                                              )
                                            ],
                                            borderRadius:
                                                BorderRadius.circular(24.0),
                                          ),
                                          child: FlipCard(
                                            fill: Fill.fillBack,
                                            controller:
                                                _model.flippableCardController,
                                            onFlip: () => _model
                                                    .flippableCardIsFront =
                                                !_model.flippableCardIsFront,
                                            direction: FlipDirection.HORIZONTAL,
                                            speed: 450,
                                            front: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(24.0),
                                              child: Container(
                                                width: double.infinity,
                                                height: double.infinity,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .imagerySurface,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          24.0),
                                                  border: Border.all(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .onboardingGlassBorder,
                                                    width: 1.5,
                                                  ),
                                                ),
                                                child: Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  children: [
                                                    Image.asset(
                                                      'assets/images/onboarding-card-epeolatry.jpg',
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                      fit: BoxFit.cover,
                                                    ),
                                                    wrapWithModel(
                                                      model: _model
                                                          .onboardingWordCardModel5,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          OnboardingWordCardWidget(
                                                        term: 'Epeolatry',
                                                        pronunciation:
                                                            '/ep-ee-OL-uh-tree/',
                                                        partOfSpeech: 'noun',
                                                        definition:
                                                            'The worship, veneration, or deep reverence of words.',
                                                        language: 'GREEK',
                                                        showDefinition: true,
                                                      ),
                                                    ),
                                                    if (!_model.flippedCard!)
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                1.0, 1.0),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      0.0,
                                                                      0.0,
                                                                      12.0,
                                                                      84.0),
                                                          child: SizedBox(
                                                            width: 60.0,
                                                            height: 60.0,
                                                            child: Stack(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              children: [
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      Container(
                                                                    width: 44.0,
                                                                    height:
                                                                        44.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .onboardingMintSoft,
                                                                      shape: BoxShape
                                                                          .circle,
                                                                      border:
                                                                          Border
                                                                              .all(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .imageryMint,
                                                                        width:
                                                                            2.0,
                                                                      ),
                                                                    ),
                                                                  ).animateOnPageLoad(
                                                                          animationsMap[
                                                                              'containerOnPageLoadAnimation5']!),
                                                                ),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child:
                                                                      Container(
                                                                    width: 36.0,
                                                                    height:
                                                                        36.0,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .imageryMint,
                                                                      shape: BoxShape
                                                                          .circle,
                                                                    ),
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                    child: Icon(
                                                                      Icons
                                                                          .touch_app_rounded,
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .imageryNight,
                                                                      size:
                                                                          20.0,
                                                                    ),
                                                                  ).animateOnPageLoad(
                                                                          animationsMap[
                                                                              'containerOnPageLoadAnimation6']!),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            back: wrapWithModel(
                                              model: _model
                                                  .onboardingCardBackPreviewModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child:
                                                  OnboardingCardBackPreviewWidget(),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.onboardingTapMotionModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: OnboardingTapMotionWidget(
                                    completed: _model.flippedCard,
                                  ),
                                ),
                              ].divide(SizedBox(height: 14.0)),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Turn to uncover its story',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .override(
                                        fontFamily: 'Gendy',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryCream,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.1,
                                      ),
                                ),
                                Text(
                                  'Tap any word card to flip for usage, etymology, rarity score, and spoken audio.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'BlauerNue',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMuted,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                MergeSemantics(
                                    child: Semantics(
                                  label: 'Previous step',
                                  child: FlutterFlowIconButton(
                                    borderColor: FlutterFlowTheme.of(context)
                                        .onboardingGlassBorder,
                                    borderRadius: 26.0,
                                    borderWidth: 1.0,
                                    buttonSize: 52.0,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    icon: Icon(
                                      Icons.arrow_back,
                                      color: FlutterFlowTheme.of(context)
                                          .imageryCream,
                                      size: 22.0,
                                    ),
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_IconButton_ON');
                                      logFirebaseEvent('IconButton_page_view');
                                      await _model.onboardingPagesController
                                          ?.previousPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    },
                                  ),
                                )),
                                Expanded(
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Button_ON_TAP');
                                      logFirebaseEvent('Button_page_view');
                                      await _model.onboardingPagesController
                                          ?.nextPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    },
                                    text: 'Next',
                                    icon: Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 19.0,
                                    ),
                                    options: FFButtonOptions(
                                      height: 52.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconAlignment: IconAlignment.end,
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: FlutterFlowTheme.of(context)
                                          .imageryNight,
                                      color: FlutterFlowTheme.of(context)
                                          .imageryMint,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'BlauerNue',
                                            color: FlutterFlowTheme.of(context)
                                                .imageryNight,
                                            letterSpacing: 0.0,
                                          ),
                                      borderRadius: BorderRadius.circular(26.0),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Stack(
            alignment: AlignmentDirectional(0.0, 0.0),
            children: [
              Image.asset(
                'assets/images/onboarding-hold-bg.jpg',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).onboardingVignetteTop,
                      FlutterFlowTheme.of(context).imageryClear,
                      FlutterFlowTheme.of(context).onboardingVignetteMid,
                      FlutterFlowTheme.of(context).onboardingVignetteBottom
                    ],
                    stops: [0.0, 0.25, 0.6, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
              ),
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.spaceBetween).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        0,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        1,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        2,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        3,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        4,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlass,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassBorder,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 6.0, 12.0, 6.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.touch_app_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .imageryMint,
                                          size: 14.0,
                                        ),
                                        Text(
                                          '03 / 04  ·  LONG PRESS',
                                          style: FlutterFlowTheme.of(context)
                                              .onboardingEyebrow
                                              .override(
                                                fontFamily: 'BlauerNue',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryCream,
                                                fontSize: 11.0,
                                                letterSpacing: 1.3,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent('Container_action_block');
                                    await _model.finishOnboarding(context);
                                  },
                                  child: Container(
                                    height: 44.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassDark,
                                      borderRadius: BorderRadius.circular(22.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlassBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          14.0, 0.0, 14.0, 0.0),
                                      child: Text(
                                        widget.isReplay ? 'Close' : 'Skip',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'BlauerNue',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imageryCream,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.center).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onLongPress: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent(
                                        'Container_haptic_feedback');
                                    HapticFeedback.mediumImpact();
                                    logFirebaseEvent(
                                        'Container_update_component_state');
                                    _model.heldCard = true;
                                    safeSetState(() {});
                                    logFirebaseEvent('Container_bottom_sheet');
                                    await showModalBottomSheet(
                                      isScrollControlled: true,
                                      backgroundColor:
                                          FlutterFlowTheme.of(context)
                                              .imageryNight,
                                      useSafeArea: true,
                                      context: context,
                                      builder: (context) {
                                        return Padding(
                                          padding:
                                              MediaQuery.viewInsetsOf(context),
                                          child: LexityCardShortcutsWidget(
                                            practice: true,
                                          ),
                                        );
                                      },
                                    ).then((value) => safeSetState(() {}));
                                  },
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(24.0),
                                    child: Container(
                                      width: 256.0,
                                      height: 306.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imagerySurface,
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 26.0,
                                            color: FlutterFlowTheme.of(context)
                                                .onboardingShadow,
                                            offset: Offset(
                                              0.0,
                                              12.0,
                                            ),
                                          )
                                        ],
                                        borderRadius:
                                            BorderRadius.circular(24.0),
                                        border: Border.all(
                                          color: FlutterFlowTheme.of(context)
                                              .onboardingGlassBorder,
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Stack(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        children: [
                                          Image.asset(
                                            'assets/images/onboarding-card-kefi.jpg',
                                            width: double.infinity,
                                            height: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                          wrapWithModel(
                                            model:
                                                _model.onboardingWordCardModel6,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: OnboardingWordCardWidget(
                                              term: 'Kefi',
                                              pronunciation: '/KEH-fee/',
                                              partOfSpeech: 'noun',
                                              definition:
                                                  'A spirit of exuberant joy, passion, and celebration.',
                                              language: 'GREEK',
                                              showDefinition: false,
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 0.0, 0.0, 36.0),
                                              child: SizedBox(
                                                width: 96.0,
                                                height: 96.0,
                                                child: Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Container(
                                                        width: 68.0,
                                                        height: 68.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .onboardingAmberGlow,
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .onboardingAmber,
                                                            width: 1.5,
                                                          ),
                                                        ),
                                                      ).animateOnPageLoad(
                                                          animationsMap[
                                                              'containerOnPageLoadAnimation8']!),
                                                    ),
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Container(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .onboardingMintSoft,
                                                          shape:
                                                              BoxShape.circle,
                                                          border: Border.all(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .imageryMint,
                                                            width: 2.0,
                                                          ),
                                                        ),
                                                      ).animateOnPageLoad(
                                                          animationsMap[
                                                              'containerOnPageLoadAnimation9']!),
                                                    ),
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                              0.0, 0.0),
                                                      child: Container(
                                                        width: 38.0,
                                                        height: 38.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .imageryMint,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        child: Icon(
                                                          Icons
                                                              .touch_app_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .imageryNight,
                                                          size: 20.0,
                                                        ),
                                                      ).animateOnPageLoad(
                                                          animationsMap[
                                                              'containerOnPageLoadAnimation10']!),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 1.0),
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryOverlay,
                                                borderRadius: BorderRadius.only(
                                                  topLeft:
                                                      Radius.circular(18.0),
                                                  topRight:
                                                      Radius.circular(18.0),
                                                ),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .onboardingGlassBorder,
                                                  width: 1.0,
                                                ),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        12.0, 8.0, 12.0, 10.0),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  crossAxisAlignment:
                                                      (FFCrossAxisAlignment
                                                              .center)
                                                          .flutterValue,
                                                  textBaseline:
                                                      TextBaseline.alphabetic,
                                                  children: [
                                                    Container(
                                                      width: 30.0,
                                                      height: 3.0,
                                                      decoration: BoxDecoration(
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .onboardingGlassBorder,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(2.0),
                                                      ),
                                                    ),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          (FFMainAxisAlignment
                                                                  .start)
                                                              .flutterValue,
                                                      crossAxisAlignment:
                                                          (FFCrossAxisAlignment
                                                                  .center)
                                                              .flutterValue,
                                                      textBaseline: TextBaseline
                                                          .alphabetic,
                                                      children: [
                                                        Expanded(
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .imagerySurface,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              border:
                                                                  Border.all(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .imageryLine,
                                                                width: 1.0,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          8.0,
                                                                          7.0,
                                                                          8.0,
                                                                          7.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .center)
                                                                        .flutterValue,
                                                                crossAxisAlignment:
                                                                    (FFCrossAxisAlignment
                                                                            .center)
                                                                        .flutterValue,
                                                                textBaseline:
                                                                    TextBaseline
                                                                        .alphabetic,
                                                                children: [
                                                                  Icon(
                                                                    Icons
                                                                        .settings_outlined,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .imageryMint,
                                                                    size: 14.0,
                                                                  ),
                                                                  Text(
                                                                    'Settings',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .onboardingMicro
                                                                        .override(
                                                                          fontFamily:
                                                                              'BlauerNue',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).imageryCream,
                                                                          fontSize:
                                                                              11.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        5.0)),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Container(
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .imagerySurface,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10.0),
                                                              border:
                                                                  Border.all(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .imageryLine,
                                                                width: 1.0,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          8.0,
                                                                          7.0,
                                                                          8.0,
                                                                          7.0),
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .center)
                                                                        .flutterValue,
                                                                crossAxisAlignment:
                                                                    (FFCrossAxisAlignment
                                                                            .center)
                                                                        .flutterValue,
                                                                textBaseline:
                                                                    TextBaseline
                                                                        .alphabetic,
                                                                children: [
                                                                  Icon(
                                                                    Icons
                                                                        .favorite_border,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .onboardingAmber,
                                                                    size: 14.0,
                                                                  ),
                                                                  Text(
                                                                    'Saved',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .onboardingMicro
                                                                        .override(
                                                                          fontFamily:
                                                                              'BlauerNue',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).imageryCream,
                                                                          fontSize:
                                                                              11.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        5.0)),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 8.0)),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 8.0)),
                                                ),
                                              ),
                                            ).animateOnPageLoad(animationsMap[
                                                'containerOnPageLoadAnimation11']!),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ).animateOnPageLoad(animationsMap[
                                    'containerOnPageLoadAnimation7']!),
                                wrapWithModel(
                                  model: _model.onboardingHoldMotionModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: OnboardingHoldMotionWidget(
                                    completed: _model.heldCard,
                                  ),
                                ),
                              ].divide(SizedBox(height: 14.0)),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Shortcuts at your fingertips',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .override(
                                        fontFamily: 'Gendy',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryCream,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.1,
                                      ),
                                ),
                                Text(
                                  'Touch and hold any card to jump straight to Saved words and Settings.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'BlauerNue',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMuted,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                MergeSemantics(
                                    child: Semantics(
                                  label: 'Previous step',
                                  child: FlutterFlowIconButton(
                                    borderColor: FlutterFlowTheme.of(context)
                                        .onboardingGlassBorder,
                                    borderRadius: 26.0,
                                    borderWidth: 1.0,
                                    buttonSize: 52.0,
                                    fillColor: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    icon: Icon(
                                      Icons.arrow_back,
                                      color: FlutterFlowTheme.of(context)
                                          .imageryCream,
                                      size: 22.0,
                                    ),
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_IconButton_ON');
                                      logFirebaseEvent('IconButton_page_view');
                                      await _model.onboardingPagesController
                                          ?.previousPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    },
                                  ),
                                )),
                                Expanded(
                                  child: FFButtonWidget(
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Button_ON_TAP');
                                      logFirebaseEvent('Button_page_view');
                                      await _model.onboardingPagesController
                                          ?.nextPage(
                                        duration: Duration(milliseconds: 300),
                                        curve: Curves.ease,
                                      );
                                    },
                                    text: 'Next',
                                    icon: Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 19.0,
                                    ),
                                    options: FFButtonOptions(
                                      height: 52.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconAlignment: IconAlignment.end,
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      iconColor: FlutterFlowTheme.of(context)
                                          .imageryNight,
                                      color: FlutterFlowTheme.of(context)
                                          .imageryMint,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily: 'BlauerNue',
                                            color: FlutterFlowTheme.of(context)
                                                .imageryNight,
                                            letterSpacing: 0.0,
                                          ),
                                      borderRadius: BorderRadius.circular(26.0),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 12.0)),
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Stack(
            alignment: AlignmentDirectional(0.0, 0.0),
            children: [
              Image.asset(
                'assets/images/onboarding-notify-bg.jpg',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      FlutterFlowTheme.of(context).onboardingVignetteTop,
                      FlutterFlowTheme.of(context).imageryClear,
                      FlutterFlowTheme.of(context).onboardingVignetteMid,
                      FlutterFlowTheme.of(context).onboardingVignetteBottom
                    ],
                    stops: [0.0, 0.25, 0.6, 1.0],
                    begin: AlignmentDirectional(0.0, -1.0),
                    end: AlignmentDirectional(0, 1.0),
                  ),
                ),
              ),
              SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 12.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.spaceBetween).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        0,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        1,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        2,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        3,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent('Container_page_view');
                                      await _model.onboardingPagesController
                                          ?.animateToPage(
                                        4,
                                        duration: Duration(milliseconds: 500),
                                        curve: Curves.ease,
                                      );
                                    },
                                    child: Container(
                                      height: 3.0,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMint,
                                        borderRadius:
                                            BorderRadius.circular(3.0),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 6.0)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.spaceBetween)
                                      .flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingGlassDark,
                                    borderRadius: BorderRadius.circular(20.0),
                                    border: Border.all(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassBorder,
                                      width: 1.0,
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 6.0, 12.0, 6.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.notifications_active_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .imageryMint,
                                          size: 14.0,
                                        ),
                                        Text(
                                          '04 / 04  ·  DAILY WORD',
                                          style: FlutterFlowTheme.of(context)
                                              .onboardingEyebrow
                                              .override(
                                                fontFamily: 'BlauerNue',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryCream,
                                                fontSize: 11.0,
                                                letterSpacing: 1.3,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 6.0)),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent('Container_action_block');
                                    await _model.finishOnboarding(context);
                                  },
                                  child: Container(
                                    height: 44.0,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .onboardingGlassDark,
                                      borderRadius: BorderRadius.circular(22.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .onboardingGlassBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          14.0, 0.0, 14.0, 0.0),
                                      child: Text(
                                        widget.isReplay ? 'Close' : 'Skip',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'BlauerNue',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imageryCream,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.center).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                    logFirebaseEvent(
                                        'Container_haptic_feedback');
                                    HapticFeedback.mediumImpact();
                                    logFirebaseEvent(
                                        'Container_request_permissions');
                                    await requestPermission(
                                        notificationsPermission);
                                    logFirebaseEvent(
                                        'Container_update_component_state');
                                    _model.notificationsEnabled = true;
                                    safeSetState(() {});
                                  },
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: 260.0,
                                    child: Stack(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 1.0),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(24.0),
                                            child: Container(
                                              width: 244.0,
                                              height: 208.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imagerySurface,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 26.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .onboardingShadow,
                                                    offset: Offset(
                                                      0.0,
                                                      12.0,
                                                    ),
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(24.0),
                                                border: Border.all(
                                                  color: _model
                                                          .notificationsEnabled!
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .imageryMint
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .onboardingGlassBorder,
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Stack(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                children: [
                                                  Image.asset(
                                                    'assets/images/onboarding-card-apricity.jpg',
                                                    width: double.infinity,
                                                    height: double.infinity,
                                                    fit: BoxFit.cover,
                                                  ),
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 1.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        gradient:
                                                            LinearGradient(
                                                          colors: [
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .imageryClear,
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .onboardingVignetteMid,
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .onboardingVignetteBottom
                                                          ],
                                                          stops: [
                                                            0.0,
                                                            0.35,
                                                            1.0
                                                          ],
                                                          begin:
                                                              AlignmentDirectional(
                                                                  0.0, -1.0),
                                                          end:
                                                              AlignmentDirectional(
                                                                  0, 1.0),
                                                        ),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    44.0,
                                                                    16.0,
                                                                    16.0),
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              (FFMainAxisAlignment
                                                                      .start)
                                                                  .flutterValue,
                                                          crossAxisAlignment:
                                                              (FFCrossAxisAlignment
                                                                      .start)
                                                                  .flutterValue,
                                                          textBaseline:
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: [
                                                            Text(
                                                              'Apricity',
                                                              maxLines: 1,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .onboardingWordMini
                                                                  .override(
                                                                    fontFamily:
                                                                        'Gendy',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .imageryCream,
                                                                    fontSize:
                                                                        28.0,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .normal,
                                                                  ),
                                                            ),
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              mainAxisAlignment:
                                                                  (FFMainAxisAlignment
                                                                          .start)
                                                                      .flutterValue,
                                                              crossAxisAlignment:
                                                                  (FFCrossAxisAlignment
                                                                          .center)
                                                                      .flutterValue,
                                                              textBaseline:
                                                                  TextBaseline
                                                                      .alphabetic,
                                                              children: [
                                                                Text(
                                                                  '/uh-PRIS-ih-tee/',
                                                                  maxLines: 1,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'BlauerNue',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .onboardingAmber,
                                                                        letterSpacing:
                                                                            0.0,
                                                                      ),
                                                                ),
                                                                Text(
                                                                  '·',
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'BlauerNue',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .imageryMuted,
                                                                        letterSpacing:
                                                                            0.0,
                                                                      ),
                                                                ),
                                                                Text(
                                                                  'noun',
                                                                  maxLines: 1,
                                                                  style: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'BlauerNue',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .imageryMint,
                                                                        letterSpacing:
                                                                            0.0,
                                                                      ),
                                                                ),
                                                              ].divide(SizedBox(
                                                                  width: 6.0)),
                                                            ),
                                                            Text(
                                                              'The warmth of the sun felt on a crisp winter morning.',
                                                              maxLines: 2,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodySmall
                                                                  .override(
                                                                    fontFamily:
                                                                        'BlauerNue',
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .imageryCream,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    lineHeight:
                                                                        1.35,
                                                                  ),
                                                            ),
                                                          ].divide(SizedBox(
                                                              height: 4.0)),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        Align(
                                          alignment:
                                              AlignmentDirectional(0.0, -1.0),
                                          child: SizedBox(
                                            width: double.infinity,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              child: BackdropFilter(
                                                filter: ImageFilter.blur(
                                                  sigmaX: 16.0,
                                                  sigmaY: 16.0,
                                                ),
                                                child: Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .imageryOverlay,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        blurRadius: 22.0,
                                                        color: FlutterFlowTheme
                                                                .of(context)
                                                            .onboardingShadow,
                                                        offset: Offset(
                                                          0.0,
                                                          10.0,
                                                        ),
                                                      )
                                                    ],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20.0),
                                                    border: Border.all(
                                                      color: _model
                                                              .notificationsEnabled!
                                                          ? FlutterFlowTheme.of(
                                                                  context)
                                                              .imageryMint
                                                          : FlutterFlowTheme.of(
                                                                  context)
                                                              .onboardingGlassBorder,
                                                      width: 1.2,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(
                                                                12.0,
                                                                10.0,
                                                                12.0,
                                                                10.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          (FFMainAxisAlignment
                                                                  .start)
                                                              .flutterValue,
                                                      crossAxisAlignment:
                                                          (FFCrossAxisAlignment
                                                                  .center)
                                                              .flutterValue,
                                                      textBaseline: TextBaseline
                                                          .alphabetic,
                                                      children: [
                                                        Container(
                                                          width: 36.0,
                                                          height: 36.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .imageryCream,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10.0),
                                                          ),
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.0, 0.0),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.all(
                                                                    6.0),
                                                            child: Image.asset(
                                                              'assets/images/5c-transbg.png',
                                                              width: 22.0,
                                                              height: 22.0,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            mainAxisAlignment:
                                                                (FFMainAxisAlignment
                                                                        .start)
                                                                    .flutterValue,
                                                            crossAxisAlignment:
                                                                (FFCrossAxisAlignment
                                                                        .start)
                                                                    .flutterValue,
                                                            textBaseline:
                                                                TextBaseline
                                                                    .alphabetic,
                                                            children: [
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .spaceBetween)
                                                                        .flutterValue,
                                                                crossAxisAlignment:
                                                                    (FFCrossAxisAlignment
                                                                            .center)
                                                                        .flutterValue,
                                                                textBaseline:
                                                                    TextBaseline
                                                                        .alphabetic,
                                                                children: [
                                                                  Text(
                                                                    'LEXITY',
                                                                    maxLines: 1,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .onboardingEyebrow
                                                                        .override(
                                                                          fontFamily:
                                                                              'BlauerNue',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).imageryMint,
                                                                          fontSize:
                                                                              11.0,
                                                                          letterSpacing:
                                                                              1.4,
                                                                          fontWeight:
                                                                              FontWeight.w600,
                                                                        ),
                                                                  ),
                                                                  Text(
                                                                    '9:00 AM',
                                                                    maxLines: 1,
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .onboardingMicro
                                                                        .override(
                                                                          fontFamily:
                                                                              'BlauerNue',
                                                                          color:
                                                                              FlutterFlowTheme.of(context).imageryMuted,
                                                                          fontSize:
                                                                              11.0,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                        ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        8.0)),
                                                              ),
                                                              Text(
                                                                'Daily word: Apricity',
                                                                maxLines: 1,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'BlauerNue',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .imageryCream,
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                              ),
                                                              Text(
                                                                'Warmth of the sun in winter.',
                                                                maxLines: 2,
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .onboardingMicro
                                                                    .override(
                                                                      fontFamily:
                                                                          'BlauerNue',
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .imageryMuted,
                                                                      fontSize:
                                                                          11.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                height: 2.0)),
                                                          ),
                                                        ),
                                                        Container(
                                                          width: 28.0,
                                                          height: 28.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: _model
                                                                    .notificationsEnabled!
                                                                ? FlutterFlowTheme.of(
                                                                        context)
                                                                    .imageryMint
                                                                : FlutterFlowTheme.of(
                                                                        context)
                                                                    .onboardingAmberGlow,
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                              color: _model
                                                                      .notificationsEnabled!
                                                                  ? FlutterFlowTheme.of(
                                                                          context)
                                                                      .imageryMint
                                                                  : FlutterFlowTheme.of(
                                                                          context)
                                                                      .onboardingAmber,
                                                              width: 1.0,
                                                            ),
                                                          ),
                                                          child: Stack(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    0.0, 0.0),
                                                            children: [
                                                              if (!_model
                                                                  .notificationsEnabled!)
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Icon(
                                                                    Icons
                                                                        .notifications_active_rounded,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .onboardingAmber,
                                                                    size: 15.0,
                                                                  ),
                                                                ),
                                                              if (_model
                                                                      .notificationsEnabled ??
                                                                  true)
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional(
                                                                          0.0,
                                                                          0.0),
                                                                  child: Icon(
                                                                    Icons
                                                                        .check_rounded,
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .imageryNight,
                                                                    size: 16.0,
                                                                  ),
                                                                ),
                                                            ],
                                                          ),
                                                        ),
                                                      ].divide(SizedBox(
                                                          width: 10.0)),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ).animateOnPageLoad(animationsMap[
                                              'containerOnPageLoadAnimation12']!),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                wrapWithModel(
                                  model: _model.onboardingNotifyMotionModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: OnboardingNotifyMotionWidget(
                                    completed: _model.notificationsEnabled,
                                  ),
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Get the new word every day',
                                  style: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .override(
                                        fontFamily: 'Gendy',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryCream,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.1,
                                      ),
                                ),
                                Text(
                                  'You\'ll get a notification request next. Accept it to be notified of the new word every day.',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'BlauerNue',
                                        color: FlutterFlowTheme.of(context)
                                            .imageryMuted,
                                        letterSpacing: 0.0,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(SizedBox(height: 6.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    MergeSemantics(
                                        child: Semantics(
                                      label: 'Previous step',
                                      child: FlutterFlowIconButton(
                                        borderColor:
                                            FlutterFlowTheme.of(context)
                                                .onboardingGlassBorder,
                                        borderRadius: 26.0,
                                        borderWidth: 1.0,
                                        buttonSize: 52.0,
                                        fillColor: FlutterFlowTheme.of(context)
                                            .onboardingGlassDark,
                                        icon: Icon(
                                          Icons.arrow_back,
                                          color: FlutterFlowTheme.of(context)
                                              .imageryCream,
                                          size: 22.0,
                                        ),
                                        onPressed: () async {
                                          logFirebaseEvent(
                                              'ONBOARDING_TAP_WALKTHROUGH_IconButton_ON');
                                          logFirebaseEvent(
                                              'IconButton_page_view');
                                          await _model.onboardingPagesController
                                              ?.previousPage(
                                            duration:
                                                Duration(milliseconds: 300),
                                            curve: Curves.ease,
                                          );
                                        },
                                      ),
                                    )),
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          if (!_model.notificationsEnabled!)
                                            FFButtonWidget(
                                              onPressed: () async {
                                                logFirebaseEvent(
                                                    'ONBOARDING_TAP_WALKTHROUGH_Button_ON_TAP');
                                                logFirebaseEvent(
                                                    'Button_haptic_feedback');
                                                HapticFeedback.mediumImpact();
                                                logFirebaseEvent(
                                                    'Button_request_permissions');
                                                await requestPermission(
                                                    notificationsPermission);
                                                logFirebaseEvent(
                                                    'Button_update_component_state');
                                                _model.notificationsEnabled =
                                                    true;
                                                safeSetState(() {});
                                                logFirebaseEvent(
                                                    'Button_action_block');
                                                await _model
                                                    .finishOnboarding(context);
                                              },
                                              text: 'Allow notifications',
                                              icon: Icon(
                                                Icons
                                                    .notifications_active_rounded,
                                                size: 19.0,
                                              ),
                                              options: FFButtonOptions(
                                                width: double.infinity,
                                                height: 52.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 0.0),
                                                iconAlignment:
                                                    IconAlignment.end,
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                iconColor:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryNight,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryMint,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'BlauerNue',
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .imageryNight,
                                                      letterSpacing: 0.0,
                                                    ),
                                                borderRadius:
                                                    BorderRadius.circular(26.0),
                                              ),
                                            ),
                                          if (_model.notificationsEnabled ??
                                              true)
                                            FFButtonWidget(
                                              onPressed: () async {
                                                logFirebaseEvent(
                                                    'ONBOARDING_TAP_WALKTHROUGH_Button_ON_TAP');
                                                logFirebaseEvent(
                                                    'Button_action_block');
                                                await _model
                                                    .finishOnboarding(context);
                                              },
                                              text: 'Start exploring',
                                              icon: Icon(
                                                Icons.arrow_forward_rounded,
                                                size: 19.0,
                                              ),
                                              options: FFButtonOptions(
                                                width: double.infinity,
                                                height: 52.0,
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 0.0),
                                                iconAlignment:
                                                    IconAlignment.end,
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                iconColor:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryNight,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .imageryMint,
                                                textStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .titleSmall
                                                    .override(
                                                      fontFamily: 'BlauerNue',
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .imageryNight,
                                                      letterSpacing: 0.0,
                                                    ),
                                                borderRadius:
                                                    BorderRadius.circular(26.0),
                                              ),
                                            ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 12.0)),
                                ),
                                if (!_model.notificationsEnabled!)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ONBOARDING_TAP_WALKTHROUGH_Container_ON_');
                                      logFirebaseEvent(
                                          'Container_action_block');
                                      await _model.finishOnboarding(context);
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      height: 44.0,
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        'Maybe later',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              fontFamily: 'BlauerNue',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .imageryMuted,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
