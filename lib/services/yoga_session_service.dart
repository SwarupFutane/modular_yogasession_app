import 'package:flutter/services.dart';
import 'dart:convert';
import '../models/yoga_session.dart';

class YogaSessionService {
  static Future<YogaSession> loadSession(String jsonPath) async {
    try {
      final String jsonString = await rootBundle.loadString(jsonPath);
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      return YogaSession.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load session: $e');
    }
  }

  static List<SequenceSegment> expandLoops(
      List<SequenceSegment> sequence, int loopCount) {
    List<SequenceSegment> expandedSequence = [];

    for (var segment in sequence) {
      if (segment.type == 'loop' && segment.iterations != null) {
        int actualLoops = segment.iterations == '{{loopCount}}'
            ? loopCount
            : int.tryParse(segment.iterations!) ?? 1;

        for (int i = 0; i < actualLoops; i++) {
          expandedSequence.add(segment);
        }
      } else {
        expandedSequence.add(segment);
      }
    }

    return expandedSequence;
  }
}