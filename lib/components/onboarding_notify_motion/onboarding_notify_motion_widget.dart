import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'onboarding_notify_motion_model.dart';
export 'onboarding_notify_motion_model.dart';

/// DSL component OnboardingNotifyMotion
class OnboardingNotifyMotionWidget extends StatefulWidget {
  const OnboardingNotifyMotionWidget({
    super.key,
    bool? completed,
  }) : completed = completed ?? false;

  final bool completed;

  @override
  State<OnboardingNotifyMotionWidget> createState() =>
      _OnboardingNotifyMotionWidgetState();
}

class _OnboardingNotifyMotionWidgetState
    extends State<OnboardingNotifyMotionWidget> with TickerProviderStateMixin {
  late OnboardingNotifyMotionModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardingNotifyMotionModel());

    animationsMap.addAll({
      'containerOnPageLoadAnimation1': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 1500.0.ms,
            begin: Offset(0.72, 0.72),
            end: Offset(1.32, 1.32),
          ),
          FadeEffect(
            curve: Curves.easeOut,
            delay: 0.0.ms,
            duration: 1500.0.ms,
            begin: 0.9,
            end: 0.0,
          ),
        ],
      ),
      'containerOnPageLoadAnimation2': AnimationInfo(
        loop: true,
        reverse: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 900.0.ms,
            begin: -0.04,
            end: 0.04,
          ),
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 900.0.ms,
            begin: Offset(0.94, 0.94),
            end: Offset(1.06, 1.06),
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
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).imageryClear,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
        crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24.0),
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 12.0,
                sigmaY: 12.0,
              ),
              child: Container(
                height: 44.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).onboardingGlassDark,
                  borderRadius: BorderRadius.circular(24.0),
                  border: Border.all(
                    color: FlutterFlowTheme.of(context).onboardingGlassBorder,
                    width: 1.0,
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(14.0, 0.0, 16.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment:
                        (FFMainAxisAlignment.center).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.center).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      SizedBox(
                        width: 38.0,
                        height: 38.0,
                        child: Stack(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Container(
                                width: 34.0,
                                height: 34.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context)
                                      .onboardingAmberGlow,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: FlutterFlowTheme.of(context)
                                        .onboardingAmber,
                                    width: 1.5,
                                  ),
                                ),
                              ).animateOnPageLoad(animationsMap[
                                  'containerOnPageLoadAnimation1']!),
                            ),
                            Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Container(
                                width: 26.0,
                                height: 26.0,
                                decoration: BoxDecoration(
                                  color:
                                      FlutterFlowTheme.of(context).imageryMint,
                                  shape: BoxShape.circle,
                                ),
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Icon(
                                  Icons.notifications_active_rounded,
                                  color:
                                      FlutterFlowTheme.of(context).imageryNight,
                                  size: 16.0,
                                ),
                              ).animateOnPageLoad(animationsMap[
                                  'containerOnPageLoadAnimation2']!),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        widget.completed
                            ? 'Daily word alerts enabled'
                            : 'Tap Allow on the next prompt',
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                              fontFamily: 'BlauerNue',
                              color: widget.completed
                                  ? FlutterFlowTheme.of(context).imageryMint
                                  : FlutterFlowTheme.of(context).imageryCream,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
              ),
            ),
          ),
          Text(
            widget.completed
                ? 'You\'ll be notified of the new word every day'
                : 'Accept the request to get the new word every day',
            textAlign: TextAlign.center,
            style: FlutterFlowTheme.of(context).onboardingMicro.override(
                  fontFamily: 'BlauerNue',
                  color: widget.completed
                      ? FlutterFlowTheme.of(context).imageryMint
                      : FlutterFlowTheme.of(context).imageryMuted,
                  fontSize: 11.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ].divide(SizedBox(height: 6.0)),
      ),
    );
  }
}
