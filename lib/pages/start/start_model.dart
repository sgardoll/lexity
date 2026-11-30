import '/cards/card_back/card_back_widget.dart';
import '/cards/front/front_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'start_widget.dart' show StartWidget;
import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

class StartModel extends FlutterFlowModel<StartWidget> {
  ///  Local state fields for this page.

  int cardIndex = 0;

  Color bgColor = Color(0xffede8df);

  bool frontOfCardShowing = true;

  Color previousBgColor = Color(0xff101518);

  // Bumped to rebuild the swipeable stack from its first card.
  int deckGeneration = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for SwipeableStack widget.
  late CardSwiperController swipeableStackController;
  // Models for CardBack dynamic component.
  late FlutterFlowDynamicModels<CardBackModel> cardBackModels;
  // Models for Front dynamic component.
  late FlutterFlowDynamicModels<FrontModel> frontModels;

  @override
  void initState(BuildContext context) {
    swipeableStackController = CardSwiperController();
    cardBackModels = FlutterFlowDynamicModels(() => CardBackModel());
    frontModels = FlutterFlowDynamicModels(() => FrontModel());
  }

  @override
  void dispose() {
    swipeableStackController.dispose();
    cardBackModels.dispose();
    frontModels.dispose();
  }
}
