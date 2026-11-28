// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct GNewsResponse
class GNewsResponseStruct extends FFFirebaseStruct {
  GNewsResponseStruct({
    /// GNewsResponse.totalArticles
    int? totalArticles,

    /// GNewsResponse.articles
    List<GNewsArticleStruct>? articles,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _totalArticles = totalArticles,
        _articles = articles,
        super(firestoreUtilData);

  // "totalArticles" field.
  int? _totalArticles;
  int get totalArticles => _totalArticles ?? 0;
  set totalArticles(int? val) => _totalArticles = val;

  void incrementTotalArticles(int amount) =>
      totalArticles = totalArticles + amount;

  bool hasTotalArticles() => _totalArticles != null;

  // "articles" field.
  List<GNewsArticleStruct>? _articles;
  List<GNewsArticleStruct> get articles => _articles ?? const [];
  set articles(List<GNewsArticleStruct>? val) => _articles = val;

  void updateArticles(Function(List<GNewsArticleStruct>) updateFn) {
    updateFn(_articles ??= []);
  }

  bool hasArticles() => _articles != null;

  static GNewsResponseStruct fromMap(Map<String, dynamic> data) =>
      GNewsResponseStruct(
        totalArticles: castToType<int>(data['totalArticles']),
        articles: getStructList(
          data['articles'],
          GNewsArticleStruct.fromMap,
        ),
      );

  static GNewsResponseStruct? maybeFromMap(dynamic data) => data is Map
      ? GNewsResponseStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'totalArticles': _totalArticles,
        'articles': _articles?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'totalArticles': serializeParam(
          _totalArticles,
          ParamType.int,
        ),
        'articles': serializeParam(
          _articles,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static GNewsResponseStruct fromSerializableMap(Map<String, dynamic> data) =>
      GNewsResponseStruct(
        totalArticles: deserializeParam(
          data['totalArticles'],
          ParamType.int,
          false,
        ),
        articles: deserializeStructParam<GNewsArticleStruct>(
          data['articles'],
          ParamType.DataStruct,
          true,
          structBuilder: GNewsArticleStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'GNewsResponseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is GNewsResponseStruct &&
        totalArticles == other.totalArticles &&
        listEquality.equals(articles, other.articles);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([totalArticles, const ListEquality().hash(articles)]);
}

GNewsResponseStruct createGNewsResponseStruct({
  int? totalArticles,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GNewsResponseStruct(
      totalArticles: totalArticles,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GNewsResponseStruct? updateGNewsResponseStruct(
  GNewsResponseStruct? gNewsResponse, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    gNewsResponse
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGNewsResponseStructData(
  Map<String, dynamic> firestoreData,
  GNewsResponseStruct? gNewsResponse,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (gNewsResponse == null) {
    return;
  }
  if (gNewsResponse.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && gNewsResponse.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final gNewsResponseData =
      getGNewsResponseFirestoreData(gNewsResponse, forFieldValue);
  final nestedData =
      gNewsResponseData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = gNewsResponse.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGNewsResponseFirestoreData(
  GNewsResponseStruct? gNewsResponse, [
  bool forFieldValue = false,
]) {
  if (gNewsResponse == null) {
    return {};
  }
  final firestoreData = mapToFirestore(gNewsResponse.toMap());

  // Add any Firestore field values
  mapToFirestore(gNewsResponse.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGNewsResponseListFirestoreData(
  List<GNewsResponseStruct>? gNewsResponses,
) =>
    gNewsResponses
        ?.map((e) => getGNewsResponseFirestoreData(e, true))
        .toList() ??
    [];
