import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/empty_state_card_widget.dart';
import '/components/news_article_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'category_news_page_widget.dart' show CategoryNewsPageWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CategoryNewsPageModel extends FlutterFlowModel<CategoryNewsPageWidget> {
  ///  Local state fields for this page.

  List<GNewsArticleStruct> articles = [];
  void addToArticles(GNewsArticleStruct item) => articles.add(item);
  void removeFromArticles(GNewsArticleStruct item) => articles.remove(item);
  void removeAtIndexFromArticles(int index) => articles.removeAt(index);
  void insertAtIndexInArticles(int index, GNewsArticleStruct item) =>
      articles.insert(index, item);
  void updateArticlesAtIndex(
          int index, Function(GNewsArticleStruct) updateFn) =>
      articles[index] = updateFn(articles[index]);

  bool? isLoading = true;

  bool? hasFailed = false;

  String? searchQuery = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (GetTopHeadlines)] action in CategoryNewsPage widget.
  ApiCallResponse? feedResponse2;
  // Stores action output result for [Backend Call - API (GetTopHeadlines)] action in IconButton widget.
  ApiCallResponse? refreshResponse2;
  // State field(s) for searchInput widget.
  FocusNode? searchInputFocusNode;
  TextEditingController? searchInputTextController;
  String? Function(BuildContext, String?)? searchInputTextControllerValidator;
  // Stores action output result for [Backend Call - API (GetTopHeadlines)] action in Button widget.
  ApiCallResponse? retryResponse2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchInputFocusNode?.dispose();
    searchInputTextController?.dispose();
  }
}
