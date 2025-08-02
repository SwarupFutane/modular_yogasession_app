class YogaSessionMetadata {
  final String id;
  final String title;
  final String category;
  final int defaultLoopCount;
  final String tempo;

  YogaSessionMetadata({
    required this.id,
    required this.title,
    required this.category,
    required this.defaultLoopCount,
    required this.tempo,
  });

  factory YogaSessionMetadata.fromJson(Map<String, dynamic> json) {
    return YogaSessionMetadata(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      category: json['category'] ?? '',
      defaultLoopCount: json['defaultLoopCount'] ?? 1,
      tempo: json['tempo'] ?? 'normal',
    );
  }
}

class SessionAssets {
  final Map<String, String> images;
  final Map<String, String> audio;

  SessionAssets({
    required this.images,
    required this.audio,
  });

  factory SessionAssets.fromJson(Map<String, dynamic> json) {
    return SessionAssets(
      images: Map<String, String>.from(json['images'] ?? {}),
      audio: Map<String, String>.from(json['audio'] ?? {}),
    );
  }
}

class ScriptElement {
  final String text;
  final int startSec;
  final int endSec;
  final String imageRef;

  ScriptElement({
    required this.text,
    required this.startSec,
    required this.endSec,
    required this.imageRef,
  });

  factory ScriptElement.fromJson(Map<String, dynamic> json) {
    return ScriptElement(
      text: json['text'] ?? '',
      startSec: json['startSec'] ?? 0,
      endSec: json['endSec'] ?? 0,
      imageRef: json['imageRef'] ?? '',
    );
  }
}

class SequenceSegment {
  final String type;
  final String name;
  final String audioRef;
  final int durationSec;
  final String? iterations;
  final bool? loopable;
  final List<ScriptElement> script;

  SequenceSegment({
    required this.type,
    required this.name,
    required this.audioRef,
    required this.durationSec,
    this.iterations,
    this.loopable,
    required this.script,
  });

  factory SequenceSegment.fromJson(Map<String, dynamic> json) {
    return SequenceSegment(
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      audioRef: json['audioRef'] ?? '',
      durationSec: json['durationSec'] ?? 0,
      iterations: json['iterations']?.toString(),
      loopable: json['loopable'],
      script: (json['script'] as List<dynamic>?)
          ?.map((e) => ScriptElement.fromJson(e))
          .toList() ?? [],
    );
  }
}

class YogaSession {
  final YogaSessionMetadata metadata;
  final SessionAssets assets;
  final List<SequenceSegment> sequence;

  YogaSession({
    required this.metadata,
    required this.assets,
    required this.sequence,
  });

  factory YogaSession.fromJson(Map<String, dynamic> json) {
    return YogaSession(
      metadata: YogaSessionMetadata.fromJson(json['metadata'] ?? {}),
      assets: SessionAssets.fromJson(json['assets'] ?? {}),
      sequence: (json['sequence'] as List<dynamic>?)
          ?.map((e) => SequenceSegment.fromJson(e))
          .toList() ?? [],
    );
  }
}
