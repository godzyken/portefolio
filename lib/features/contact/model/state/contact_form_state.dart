enum SubmitStatus { idle, loading, success, error }

enum Channel { email, whatsapp }

class ContactFormOptions {
  ContactFormOptions._();

  static const List<String> projectTypes = [
    'Diagnostic et cadrage',
    'AMOA',
    'Architecture logicielle',
    'Développement Flutter',
    'Intégration IA',
    'Automatisation',
    'Pilotage de projet',
    'Autre demande',
  ];

  static const List<String> progressLevels = [
    'Idée',
    'Cahier des charges en cours',
    'Projet lancé / refonte',
    'Besoin urgent',
  ];

  static const List<String> budgetRanges = [
    'À définir',
    'Cadrage / diagnostic initial',
    'Périmètre MVP / ciblé',
    'Projet structuré multi-lots',
    'Accompagnement récurrent',
  ];

  static const List<String> timelines = [
    'À définir',
    'Sous 1 mois',
    '1 à 3 mois',
    '3 à 6 mois',
    'Plus de 6 mois',
  ];

  static String resolveProjectType(String? queryType) {
    if (queryType == null || queryType.trim().isEmpty) {
      return projectTypes.first;
    }
    final normalized = queryType.trim().toLowerCase();
    for (final option in projectTypes) {
      if (option.toLowerCase() == normalized) {
        return option;
      }
    }
    if (normalized.contains('diagnostic') || normalized.contains('cadrage')) {
      return 'Diagnostic et cadrage';
    }
    if (normalized.contains('amoa')) {
      return 'AMOA';
    }
    if (normalized.contains('arch')) {
      return 'Architecture logicielle';
    }
    if (normalized.contains('flutter') ||
        normalized.contains('mobile') ||
        normalized.contains('web') ||
        normalized.contains('desktop')) {
      return 'Développement Flutter';
    }
    if (normalized.contains('ia') || normalized.contains('ai')) {
      return 'Intégration IA';
    }
    if (normalized.contains('auto')) {
      return 'Automatisation';
    }
    if (normalized.contains('pilot')) {
      return 'Pilotage de projet';
    }
    return 'Autre demande';
  }
}

class ContactFormState {
  final String name;
  final String company;
  final String email;
  final String projectType;
  final String message;
  final String progressLevel;
  final String budget;
  final String timeline;
  final bool rgpdAccepted;
  final SubmitStatus status;
  final String? error;

  const ContactFormState({
    this.name = '',
    this.company = '',
    this.email = '',
    this.projectType = 'Diagnostic et cadrage',
    this.message = '',
    this.progressLevel = 'Idée',
    this.budget = 'À définir',
    this.timeline = 'À définir',
    this.rgpdAccepted = false,
    this.status = SubmitStatus.idle,
    this.error,
  });

  ContactFormState copyWith({
    String? name,
    String? company,
    String? email,
    String? projectType,
    String? message,
    String? progressLevel,
    String? budget,
    String? timeline,
    bool? rgpdAccepted,
    SubmitStatus? status,
    String? error,
  }) =>
      ContactFormState(
        name: name ?? this.name,
        company: company ?? this.company,
        email: email ?? this.email,
        projectType: projectType ?? this.projectType,
        message: message ?? this.message,
        progressLevel: progressLevel ?? this.progressLevel,
        budget: budget ?? this.budget,
        timeline: timeline ?? this.timeline,
        rgpdAccepted: rgpdAccepted ?? this.rgpdAccepted,
        status: status ?? this.status,
        error: error,
      );
}
