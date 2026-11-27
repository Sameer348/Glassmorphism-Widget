import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/glass/glass_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return GlassScaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                size: 56,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.appTitle,
                style: textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.aboutTagline,
                style: textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              GlassCard(
                child: Text(l10n.aboutBody, style: textTheme.bodyMedium),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
