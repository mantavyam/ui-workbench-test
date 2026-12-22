// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Your Name

import 'package:material_ui/material_ui.dart';

import 'screens/details_screen.dart';

/// Checking Out: the first screen of the flow.
/// File: apps/runtime/lib/flows/commerce/checking_out/flow.dart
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
///
/// Develop with hot reload (the website is a static build that only
/// `bun run dev` refreshes, about 30 s after each save):
///   `cd apps/runtime && flutter run -d <device>`
///   (-d chrome, -d emulator-5554, -d iPhone; `flutter devices` lists IDs)
/// Then save and press r in that terminal (R restarts).
class CheckingOutFlow extends StatelessWidget {
  const CheckingOutFlow({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heading = theme.textTheme.titleMedium;
    final body = theme.textTheme.bodyMedium;
    final code = body?.copyWith(fontFamily: 'monospace');
    Widget gap([double height = 12]) => SizedBox(height: height);
    Widget row(String target, String command) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(target, style: body)),
          Expanded(child: Text(command, style: code)),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Checking Out')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: SelectionArea(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Start here',
                          style: theme.textTheme.headlineSmall,
                        ),
                        gap(8),
                        Text(
                          'Replace this screen with the first screen of your '
                          'reference. Edit:',
                          style: body,
                        ),
                        gap(8),
                        Text(
                          'apps/runtime/lib/flows/commerce/checking_out/flow.dart',
                          style: code,
                        ),
                        gap(8),
                        Text(
                          'Put the other screens in screens/ next to it.',
                          style: body,
                        ),
                        gap(20),
                        Text("What you're looking at", style: heading),
                        gap(8),
                        Text(
                          '• On the website, this is a static web build. It '
                          "doesn't change when you save. `bun run dev` "
                          'rebuilds it about 30 s after each save; then reload '
                          'the page.\n'
                          '• Hot reload (changes in about a second) works only '
                          'in an app started with `flutter run`.',
                          style: body,
                        ),
                        gap(20),
                        Text('Best way to build this flow', style: heading),
                        gap(8),
                        Text(
                          'In a terminal, from the repository root:',
                          style: body,
                        ),
                        gap(8),
                        Text(
                          'cd apps/runtime\nflutter run -d <device>',
                          style: code,
                        ),
                        gap(8),
                        Text(
                          'Pick this flow in the list. Save a file, then press '
                          'r in that terminal to hot reload, or R to restart.',
                          style: body,
                        ),
                        gap(12),
                        Text('<device> picks where it opens:', style: body),
                        gap(8),
                        row(
                          'Android emulator',
                          'flutter emulators --launch <id>\n'
                              'flutter run -d emulator-5554',
                        ),
                        row(
                          'iOS simulator (Mac)',
                          'open -a Simulator\nflutter run -d iPhone',
                        ),
                        row('Chrome', 'flutter run -d chrome'),
                        row('Android phone (USB)', 'flutter run -d <id>'),
                        gap(8),
                        Text(
                          'Tip: Chrome is lighter (about 1 GB of memory, '
                          'against 3–6 GB for an emulator) and fine for '
                          'building screens. Before setting draft: false, '
                          'check the flow on an emulator or phone: the '
                          'keyboard, back gesture, safe areas and platform '
                          'look differ there.',
                          style: body,
                        ),
                        gap(8),
                        Text(
                          '`flutter devices` lists the IDs. Without -d, '
                          'Flutter asks when more than one device is '
                          'connected.\n\n'
                          'Only the Flutter app is built, not the website, so '
                          "it's faster and uses less memory. Look at the "
                          'website when you need to, with `bun run dev`.',
                          style: body,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              gap(16),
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
