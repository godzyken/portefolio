import 'package:cloudflare_turnstile/cloudflare_turnstile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/affichage/screen_size_detector.dart';
import '../../../../core/provider/tracking_provider.dart';
import '../../../../core/service/tracking_service.dart';
import '../../../../core/service/turnstile_service.dart';
import '../../../../core/ui/widgets/responsive_text.dart';
import '../../model/state/contact_form_state.dart';
import '../../providers/contact_form_provider.dart';
import '../../services/contact_form_service.dart';

class ContactForm extends ConsumerStatefulWidget {
  final GlobalKey<FormState> formKey;
  final ContactFormState formState;
  final ResponsiveInfo info;
  final String? initialProjectType;

  const ContactForm({
    super.key,
    required this.formKey,
    required this.formState,
    required this.info,
    this.initialProjectType,
  });

  @override
  ConsumerState<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends ConsumerState<ContactForm> {
  TurnstileController? _turnstileController;
  String? _captchaToken;
  String? _validationError;

  @override
  void initState() {
    super.initState();
    if (TurnstileService.isConfigured) {
      _turnstileController = TurnstileController();
    }
    if (widget.initialProjectType != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref
            .read(contactFormProvider.notifier)
            .applyInitialProjectType(widget.initialProjectType);
      });
    }
  }

  @override
  void didUpdateWidget(covariant ContactForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialProjectType != oldWidget.initialProjectType &&
        widget.initialProjectType != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref
            .read(contactFormProvider.notifier)
            .applyInitialProjectType(widget.initialProjectType);
      });
    }
  }

  @override
  void dispose() {
    _turnstileController?.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration(
    ThemeData theme, {
    required String label,
    String? hint,
    required IconData icon,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      alignLabelWithHint: alignLabelWithHint,
      prefixIcon: Icon(icon, color: theme.colorScheme.primary),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: theme.colorScheme.primary.withValues(alpha: 0.25),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: theme.colorScheme.primary.withValues(alpha: 0.25),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: theme.colorScheme.primary, width: 2),
      ),
      filled: true,
      fillColor: theme.colorScheme.surface,
    );
  }

  bool _validateBeforeSubmit() {
    if (!widget.formKey.currentState!.validate()) {
      return false;
    }
    if (!widget.formState.rgpdAccepted) {
      setState(() {
        _validationError =
            'Veuillez accepter le traitement de vos données (RGPD) avant l’envoi.';
      });
      return false;
    }
    if (TurnstileService.isConfigured &&
        (_captchaToken == null || _captchaToken!.isEmpty)) {
      setState(() {
        _validationError =
            'Veuillez valider la vérification anti-spam avant d’envoyer.';
      });
      return false;
    }
    setState(() => _validationError = null);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final notifier = ref.read(contactFormProvider.notifier);
    final formState = widget.formState;
    final whatsappService = ref.watch(whatsappServiceProvider);
    final captchaRequired = TurnstileService.isConfigured;

    if (formState.status == SubmitStatus.success) {
      return Container(
        padding: EdgeInsets.all(widget.info.isMobile ? 20 : 28),
        decoration: BoxDecoration(
          color: Colors.green.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green.withValues(alpha: 0.45)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 28),
                SizedBox(width: 12),
                Expanded(
                  child: ResponsiveText.titleLarge(
                    'Votre demande a bien été transmise',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ResponsiveText.bodyMedium(
              'Merci pour ces précisions. J’analyse votre besoin et vous recontacte rapidement pour convenir d’un premier échange.',
              style: TextStyle(
                height: 1.5,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () {
                notifier.reset();
                _turnstileController?.refreshToken();
                setState(() {
                  _captchaToken = null;
                  _validationError = null;
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Envoyer une autre demande'),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(widget.info.isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colorScheme.primary.withValues(alpha: 0.15),
        ),
      ),
      child: Form(
        key: widget.formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Nom (requis)
              TextFormField(
                initialValue: formState.name,
                decoration: _fieldDecoration(
                  theme,
                  label: 'Nom *',
                  hint: 'Ex. Camille Martin',
                  icon: Icons.person_outline,
                ),
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.name],
                onChanged: notifier.updateName,
                validator: (val) =>
                    val == null || val.trim().isEmpty ? 'Nom requis' : null,
              ),
              const SizedBox(height: 16),

              // Entreprise (facultatif)
              TextFormField(
                initialValue: formState.company,
                decoration: _fieldDecoration(
                  theme,
                  label: 'Entreprise / organisation (facultatif)',
                  hint: 'Ex. PME, artisan, association, startup',
                  icon: Icons.business_outlined,
                ),
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.organizationName],
                onChanged: notifier.updateCompany,
              ),
              const SizedBox(height: 16),

              // Email (requis)
              TextFormField(
                initialValue: formState.email,
                decoration: _fieldDecoration(
                  theme,
                  label: 'Adresse e-mail *',
                  hint: 'nom@entreprise.fr',
                  icon: Icons.alternate_email,
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                onChanged: notifier.updateEmail,
                validator: (val) {
                  final trimmed = val?.trim() ?? '';
                  if (trimmed.isEmpty) return 'Adresse e-mail requise';
                  if (!RegExp(r'^[\w.-]+@[\w.-]+\.\w{2,}$').hasMatch(trimmed)) {
                    return 'Format d’e-mail invalide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Type de projet
              DropdownButtonFormField<String>(
                initialValue: formState.projectType,
                isExpanded: true,
                decoration: _fieldDecoration(
                  theme,
                  label: 'Type de projet',
                  icon: Icons.category_outlined,
                ),
                items: [
                  for (final item in ContactFormOptions.projectTypes)
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (val) {
                  if (val != null) notifier.updateProjectType(val);
                },
              ),
              const SizedBox(height: 16),

              // Description du besoin (requis)
              TextFormField(
                initialValue: formState.message,
                decoration: _fieldDecoration(
                  theme,
                  label: 'Description du besoin *',
                  hint:
                      'Contexte métier, problème à résoudre, utilisateurs concernés ou outils existants...',
                  icon: Icons.chat_bubble_outline,
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                textInputAction: TextInputAction.newline,
                onChanged: notifier.updateMessage,
                validator: (val) => val == null || val.trim().isEmpty
                    ? 'Description du besoin requise'
                    : null,
              ),
              const SizedBox(height: 16),

              // Niveau d'avancement
              DropdownButtonFormField<String>(
                initialValue: formState.progressLevel,
                isExpanded: true,
                decoration: _fieldDecoration(
                  theme,
                  label: 'Niveau d’avancement',
                  icon: Icons.flag_outlined,
                ),
                items: [
                  for (final item in ContactFormOptions.progressLevels)
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (val) {
                  if (val != null) notifier.updateProgressLevel(val);
                },
              ),
              const SizedBox(height: 16),

              // Budget indicatif & Délai envisagé (facultatifs)
              LayoutBuilder(
                builder: (context, constraints) {
                  final stack = constraints.maxWidth < 520;
                  final budgetField = DropdownButtonFormField<String>(
                    initialValue: formState.budget,
                    isExpanded: true,
                    decoration: _fieldDecoration(
                      theme,
                      label: 'Budget indicatif (facultatif)',
                      icon: Icons.tune_outlined,
                    ),
                    items: [
                      for (final item in ContactFormOptions.budgetRanges)
                        DropdownMenuItem(value: item, child: Text(item)),
                    ],
                    onChanged: (val) {
                      if (val != null) notifier.updateBudget(val);
                    },
                  );
                  final timelineField = DropdownButtonFormField<String>(
                    initialValue: formState.timeline,
                    isExpanded: true,
                    decoration: _fieldDecoration(
                      theme,
                      label: 'Délai envisagé (facultatif)',
                      icon: Icons.schedule_outlined,
                    ),
                    items: [
                      for (final item in ContactFormOptions.timelines)
                        DropdownMenuItem(value: item, child: Text(item)),
                    ],
                    onChanged: (val) {
                      if (val != null) notifier.updateTimeline(val);
                    },
                  );

                  if (stack) {
                    return Column(
                      children: [
                        budgetField,
                        const SizedBox(height: 16),
                        timelineField,
                      ],
                    );
                  }
                  return Row(
                    children: [
                      Expanded(child: budgetField),
                      const SizedBox(width: 14),
                      Expanded(child: timelineField),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),

              // Consentement RGPD obligatoire
              Material(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: formState.rgpdAccepted
                          ? theme.colorScheme.primary.withValues(alpha: 0.45)
                          : theme.colorScheme.outline.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        value: formState.rgpdAccepted,
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        onChanged: (val) {
                          notifier.updateRgpdAccepted(val ?? false);
                          if (val == true && _validationError != null) {
                            setState(() => _validationError = null);
                          }
                        },
                        title: Text(
                          'J’accepte que mes informations soient utilisées uniquement pour traiter ma demande de contact (RGPD). *',
                          style:
                              theme.textTheme.bodySmall?.copyWith(height: 1.4),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () => context.go('/legal'),
                          icon:
                              const Icon(Icons.privacy_tip_outlined, size: 16),
                          label: const Text('Consulter la politique RGPD'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              if (captchaRequired) ...[
                const SizedBox(height: 16),
                Center(
                  child: CloudflareTurnstile(
                    siteKey: TurnstileService.siteKey!,
                    baseUrl: Uri.base.origin,
                    controller: _turnstileController,
                    options: TurnstileOptions(
                      theme: TurnstileTheme.auto,
                      size: TurnstileSize.normal,
                      retryAutomatically: true,
                    ),
                    onTokenReceived: (token) {
                      setState(() {
                        _captchaToken = token;
                        _validationError = null;
                      });
                    },
                    onTokenExpired: () {
                      setState(() => _captchaToken = null);
                    },
                    onError: (err) {
                      setState(() {
                        _captchaToken = null;
                        _validationError =
                            'Vérification anti-spam indisponible : $err';
                      });
                    },
                  ),
                ),
              ],

              if (_validationError != null) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.red.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    _validationError!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 22),

              if (formState.status == SubmitStatus.loading)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CircularProgressIndicator(
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(height: 10),
                        const Text('Envoi de votre demande en cours...'),
                      ],
                    ),
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: () async {
                          if (!_validateBeforeSubmit()) return;
                          ref.read(trackingServiceProvider).trackInteraction(
                                projectId: 'portfolio',
                                projectName: 'Portfolio',
                                action: TrackingAction.email,
                              );
                          await notifier.submit(Channel.email);
                        },
                        icon: const Icon(Icons.send_rounded),
                        label: const Text('Envoyer ma demande'),
                      ),
                    ),
                    if (whatsappService != null) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 48,
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            if (!_validateBeforeSubmit()) return;
                            ref.read(trackingServiceProvider).trackInteraction(
                                  projectId: 'portfolio',
                                  projectName: 'Portfolio',
                                  action: TrackingAction.whatsapp,
                                );
                            await notifier.submit(Channel.whatsapp);
                          },
                          icon: const Icon(Icons.phone_outlined),
                          label: const Text('Échanger via WhatsApp'),
                        ),
                      ),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
