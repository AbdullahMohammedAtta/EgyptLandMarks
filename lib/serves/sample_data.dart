import 'dart:convert';

import 'package:ankh_advisor/models/fliter_model.dart';
import 'package:ankh_advisor/models/home_data_model.dart';
import 'package:ankh_advisor/models/land_marks_model.dart';
import 'package:ankh_advisor/models/reviews_model.dart';
import 'package:flutter/services.dart' show rootBundle;

/// The app ships with bundled sample data so every screen renders even when
/// the live backend is unreachable.
///
/// To use the real API instead of the bundled data, run:
///   flutter run --dart-define=USE_LIVE_BACKEND=true
const bool useLiveBackend = bool.fromEnvironment('USE_LIVE_BACKEND');

const String sampleDataPath = 'Assets/sample/sample_data.json';

/// Shown in the chat screen while the app runs on the bundled sample data.
const String sampleChatReply =
    'This build runs on bundled sample data. The AI tour guide needs the live '
    'backend, so it cannot answer questions right now. Run the app with '
    '--dart-define=USE_LIVE_BACKEND=true to talk to the real server.';

Map<String, dynamic>? _cache;

Future<Map<String, dynamic>> _sample() async {
  if (_cache == null) {
    final String raw = await rootBundle.loadString(sampleDataPath);
    _cache = json.decode(raw) as Map<String, dynamic>;
  }
  return _cache!;
}

/// Home lists: recent, recommended, search results and filter results.
Future<HomeLandMarksModel> sampleHomeData({
  String? cityId,
  String? tagId,
  String? search,
}) async {
  final Map<String, dynamic> data = await _sample();
  final Map<String, dynamic> details =
      Map<String, dynamic>.from(data['landmark_details'] as Map);
  List<dynamic> items = List<dynamic>.from(data['landmarks']['data'] as List);

  if (search != null && search.trim().isNotEmpty) {
    final String query = search.trim().toLowerCase();
    items = items
        .where((item) => (item['name'] as String).toLowerCase().contains(query))
        .toList();
  }
  if (cityId != null) {
    items = items
        .where((item) => details[item['_id']]?['city']?['_id'] == cityId)
        .toList();
  }
  if (tagId != null) {
    items = items.where((item) {
      final List<dynamic> tags =
          (details[item['_id']]?['tags'] as List?) ?? <dynamic>[];
      return tags.any((tag) => tag['_id'] == tagId);
    }).toList();
  }

  return HomeLandMarksModel.fromJson({
    'page': 1,
    'totalItems': items.length,
    'pageSize': items.length,
    'totalPages': 1,
    'data': items,
  });
}

/// One landmark with its full details.
Future<LandMarksModel> sampleLandMark(String id) async {
  final Map<String, dynamic> data = await _sample();
  final Map<String, dynamic> details =
      Map<String, dynamic>.from(data['landmark_details'] as Map);
  final Map<String, dynamic> chosen = details.containsKey(id)
      ? Map<String, dynamic>.from(details[id] as Map)
      : Map<String, dynamic>.from(details.values.first as Map);
  return LandMarksModel.fromJson(chosen);
}

Future<List<CityModel>> sampleCities() async {
  final Map<String, dynamic> data = await _sample();
  return (data['cities'] as List)
      .map((item) => CityModel.fromJson(Map<String, dynamic>.from(item as Map)))
      .toList();
}

Future<List<CityModel>> sampleTags() async {
  final Map<String, dynamic> data = await _sample();
  return (data['tags'] as List)
      .map((item) => CityModel.fromJson(Map<String, dynamic>.from(item as Map)))
      .toList();
}

Future<List<Review>> sampleReviews({String? landmarkId}) async {
  final Map<String, dynamic> data = await _sample();
  final List<Review> reviews = (data['reviews'] as List)
      .map((item) => Review.fromJson(Map<String, dynamic>.from(item as Map)))
      .toList();
  if (landmarkId == null) {
    return reviews;
  }
  return reviews
      .where((review) => review.landmark.contains(landmarkId))
      .toList();
}

Future<List<String>> sampleQuestions() async {
  final Map<String, dynamic> data = await _sample();
  return List<String>.from(data['suggested_questions'] as List);
}

Future<List<String>> sampleClasses() async {
  final Map<String, dynamic> data = await _sample();
  return List<String>.from(data['classes'] as List);
}
