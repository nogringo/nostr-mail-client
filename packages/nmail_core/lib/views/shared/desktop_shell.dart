import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../controllers/settings_controller.dart';
import '../../models/background_preset.dart';
import 'package:nmail_core/utils/platform_helper.dart';
import 'package:nmail_core/utils/responsive_helper.dart';
import 'package:nmail_core/widgets/background_image.dart';
import 'package:nmail_core/widgets/background_preset_visual.dart';
import '../inbox/widgets/app_drawer.dart';
import 'layouts/shell_desktop.dart';
import 'layouts/shell_fold.dart';
import 'layouts/shell_web.dart';

class DesktopShell extends StatelessWidget {
  final Widget body;

  const DesktopShell({super.key, required this.body});

  Widget _buildBackground(BuildContext context) {
    final settings = GetIt.I<SettingsController>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        settings.backgroundImage,
        settings.tiledBackgrounds,
      ]),
      builder: (context, _) {
        final image = settings.backgroundImage.value;
        final preset = BackgroundPreset.resolve(image);

        if (preset != null) {
          return BackgroundPresetVisual(
            variant: preset.variantForBrightness(Theme.of(context).brightness),
          );
        }

        if (BackgroundPreset.isCustomImageValue(image)) {
          return BackgroundImage(
            image: BackgroundPreset.customImage(image!),
            tiled: settings.tiledBackgrounds.value.contains(image),
            errorBuilder: (_, _, _) => Container(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
          );
        }

        return Container(color: Theme.of(context).colorScheme.primaryContainer);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = ResponsiveHelper.isNotMobile(context);

    if (isWide) {
      return Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            _buildBackground(context),
            if (PlatformHelper.isDesktop)
              ShellDesktop(body: body)
            else if (kIsWeb)
              ShellWeb(body: body)
            else
              ShellFold(body: body),
          ],
        ),
      );
    }

    // Mobile layout with drawer
    return Scaffold(drawer: const AppDrawer(), body: body);
  }
}
