enum CaseStudyCategory {
  operational,
  inDevelopment,
  prototype,
  caseStudyAnonymized;

  static CaseStudyCategory fromKey(String key) => switch (key) {
        'operational' => CaseStudyCategory.operational,
        'in_development' => CaseStudyCategory.inDevelopment,
        'prototype' => CaseStudyCategory.prototype,
        'case_study_anonymized' => CaseStudyCategory.caseStudyAnonymized,
        _ => CaseStudyCategory.inDevelopment,
      };

  String get sectionTitle => switch (this) {
        CaseStudyCategory.operational => 'Projets opérationnels',
        CaseStudyCategory.inDevelopment => 'Projets en développement',
        CaseStudyCategory.prototype => 'Prototypes et démonstrateurs',
        CaseStudyCategory.caseStudyAnonymized => 'Études de cas anonymisées',
      };
}

class CaseStudy {
  final String id;
  final String title;
  final String sector;
  final CaseStudyCategory statusType;
  final String statusLabel;
  final String context;
  final String initialProblem;
  final List<String> objectives;
  final String amoaAnalysis;
  final String proposedArchitecture;
  final List<String> technologies;
  final List<String> features;
  final String difficulties;
  final String progressStatus;
  final String lessons;
  final String perspectives;

  const CaseStudy({
    required this.id,
    required this.title,
    required this.sector,
    required this.statusType,
    required this.statusLabel,
    required this.context,
    required this.initialProblem,
    required this.objectives,
    required this.amoaAnalysis,
    required this.proposedArchitecture,
    required this.technologies,
    required this.features,
    required this.difficulties,
    required this.progressStatus,
    required this.lessons,
    required this.perspectives,
  });

  factory CaseStudy.fromJson(Map<String, dynamic> json) {
    return CaseStudy(
      id: json['id'] as String,
      title: json['title'] as String,
      sector: json['sector'] as String,
      statusType: CaseStudyCategory.fromKey(json['statusType'] as String),
      statusLabel: json['statusLabel'] as String,
      context: json['context'] as String,
      initialProblem: json['initialProblem'] as String,
      objectives: List<String>.from(json['objectives'] as List<dynamic>),
      amoaAnalysis: json['amoaAnalysis'] as String,
      proposedArchitecture: json['proposedArchitecture'] as String,
      technologies: List<String>.from(json['technologies'] as List<dynamic>),
      features: List<String>.from(json['features'] as List<dynamic>),
      difficulties: json['difficulties'] as String,
      progressStatus: json['progressStatus'] as String,
      lessons: json['lessons'] as String,
      perspectives: json['perspectives'] as String,
    );
  }
}
