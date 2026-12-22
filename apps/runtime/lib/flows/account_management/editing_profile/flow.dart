// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Your Name

import 'package:material_ui/material_ui.dart';

import 'screens/details_screen.dart';

/// Editing Profile: the first screen of the flow.
///
/// How a flow is built:
/// - Everything for this flow stays in this folder: `screens/` (one widget
///   per screen), `widgets/` (pieces used by several screens), `data/`
///   (mock data) and `assets/` (images, audio — registered automatically).
/// - Don't import from other flows. Copy what you need into this folder.
/// - Move between screens with `Navigator.of(context).push`. The site and
///   the launcher give every flow its own Navigator, so this screen is the
///   first route.
/// - The site runs flows on the web: pick packages that support web
///   (check "Platform" on pub.dev) and add them with `flutter pub add`.
/// - Keep the class name: the flow list finds the flow by it.
class EditingProfileFlow extends StatelessWidget {
  const EditingProfileFlow({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Editing Profile')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Start here', style: theme.textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(
                'Replace this screen with the first screen of your reference. '
                'Edit lib/flows/.../flow.dart and save: the launcher hot-reloads.',
                style: theme.textTheme.bodyMedium,
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const DetailsScreen(),
                  ),
                ),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
