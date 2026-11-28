import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'article_detail_page_widget.dart' show ArticleDetailPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ArticleDetailPageModel extends FlutterFlowModel<ArticleDetailPageWidget> {
  ///  Local state fields for this page.

  bool? isSaved = false;

  DocumentReference? savedDocRef;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in ArticleDetailPage widget.
  SavedArticlesRecord? existingSaved;
  // Stores action output result for [Backend Call - Create Document] action in IconButton widget.
  SavedArticlesRecord? createdSavedTop;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  SavedArticlesRecord? createdSavedBtn;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
