import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/service/supabase_service.dart';
import 'analytics_models.dart';

class ProjectAnalyticsRepository {
  final SupabaseClient _client;

  ProjectAnalyticsRepository(this._client);

  /// Récupère uniquement les analytics réelles enregistrées dans Supabase.
  Future<ProjectAnalytics> getProjectAnalytics(String projectId) async {
    final eventMetrics = await _fetchEventMetrics(projectId);

    return ProjectAnalytics(
      projectId: projectId,
      metrics: {
        MetricDomain.event: eventMetrics,
        MetricDomain.kpi: _fetchKpiMetrics(eventMetrics),
      },
      audits: const {},
      history: const [],
    );
  }

  Future<List<ProjectMetric>> _fetchEventMetrics(String projectId) async {
    if (!SupabaseService.isReady) return [];

    try {
      final response = await _client
          .from('app_analytics')
          .select()
          .eq('app_id', projectId)
          .order('created_at', ascending: false)
          .limit(100);

      final List<dynamic> data = response as List<dynamic>;

      // Grouper par type d'événement pour avoir des métriques agrégées
      final Map<String, int> counts = {};
      for (var item in data) {
        final type = item['event_type'] as String;
        counts[type] = (counts[type] ?? 0) + 1;
      }

      return counts.entries.map((e) {
        return ProjectMetric(
          key: 'event_${e.key}',
          label: _formatEventLabel(e.key),
          value: e.value,
          unit: 'actions',
          source: 'Supabase Live',
          status: MetricStatus.real,
          timestamp: DateTime.now(),
        );
      }).toList();
    } catch (e) {
      return [];
    }
  }

  List<ProjectMetric> _fetchKpiMetrics(List<ProjectMetric> events) {
    final phoneClicks = events.where((m) => m.key == 'event_call').firstOrNull;
    final emailClicks = events.where((m) => m.key == 'event_email').firstOrNull;
    final whatsappClicks =
        events.where((m) => m.key == 'event_whatsapp').firstOrNull;
    final formsSubmitted =
        events.where((m) => m.key == 'event_formsubmit').firstOrNull;

    final totalConversions = (phoneClicks?.value as int? ?? 0) +
        (emailClicks?.value as int? ?? 0) +
        (whatsappClicks?.value as int? ?? 0) +
        (formsSubmitted?.value as int? ?? 0);

    if (totalConversions <= 0) {
      return const [];
    }

    return [
      ProjectMetric(
        key: 'total_leads',
        label: 'Leads & Contacts',
        value: totalConversions,
        unit: 'actions',
        source: 'Supabase Live',
        status: MetricStatus.real,
      ),
    ];
  }

  String _formatEventLabel(String key) {
    switch (key.toLowerCase()) {
      case 'call':
        return 'Clics Téléphone';
      case 'email':
        return 'Clics Email';
      case 'whatsapp':
        return 'Clics WhatsApp';
      case 'formsubmit':
        return 'Formulaires';
      default:
        return key[0].toUpperCase() + key.substring(1);
    }
  }
}
