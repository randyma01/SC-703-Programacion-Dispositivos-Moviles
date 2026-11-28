import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/news_article_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  Local state fields for this page.

  GNewsArticleStruct? featuredArticle;
  void updateFeaturedArticleStruct(Function(GNewsArticleStruct) updateFn) {
    updateFn(featuredArticle ??= GNewsArticleStruct());
  }

  List<GNewsArticleStruct> latestArticles = [];
  void addToLatestArticles(GNewsArticleStruct item) => latestArticles.add(item);
  void removeFromLatestArticles(GNewsArticleStruct item) =>
      latestArticles.remove(item);
  void removeAtIndexFromLatestArticles(int index) =>
      latestArticles.removeAt(index);
  void insertAtIndexInLatestArticles(int index, GNewsArticleStruct item) =>
      latestArticles.insert(index, item);
  void updateLatestArticlesAtIndex(
          int index, Function(GNewsArticleStruct) updateFn) =>
      latestArticles[index] = updateFn(latestArticles[index]);

  bool? isLoading = true;

  bool? hasFailed = false;

  ///  State fields for stateful widgets in this page.

  // Models for NewsArticleCard.
  late FlutterFlowDynamicModels<NewsArticleCardModel> newsArticleCardModels;

  @override
  void initState(BuildContext context) {
    newsArticleCardModels =
        FlutterFlowDynamicModels(() => NewsArticleCardModel());
  }

  @override
  void dispose() {
    newsArticleCardModels.dispose();
  }

  /// Action blocks.
  Future loadFeed(BuildContext context) async {
    ApiCallResponse? newsRes2;

    isLoading = true;
    updatePage(() {});
    hasFailed = false;
    updatePage(() {});
    newsRes2 = await GetTopHeadlinesCall.call(
      category: 'general',
    );

    if ((newsRes2?.succeeded ?? true)) {
      if ((GNewsResponseStruct.maybeFromMap((newsRes2?.jsonBody ?? ''))!
              .articles
              .toList()
              .length >
          0)!) {
        featuredArticle =
            GNewsResponseStruct.maybeFromMap((newsRes2?.jsonBody ?? ''))
                ?.articles
                ?.firstOrNull;
        updatePage(() {});
      }
      latestArticles =
          (GNewsResponseStruct.maybeFromMap((newsRes2?.jsonBody ?? ''))!
                  .articles
                  .toList()
                  .take(5))!
              .toList()
              .cast<GNewsArticleStruct>();
      updatePage(() {});
      isLoading = false;
      updatePage(() {});
    } else {
      isLoading = false;
      updatePage(() {});
      hasFailed = true;
      updatePage(() {});
    }
  }
}
