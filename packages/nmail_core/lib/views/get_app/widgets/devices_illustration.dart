import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../get_app_device.dart';
import 'devices_painter.dart';

class DevicesIllustration extends StatefulWidget {
  const DevicesIllustration({super.key, required this.selected});

  final GetAppDevice selected;

  @override
  State<DevicesIllustration> createState() => _DevicesIllustrationState();
}

class _DevicesIllustrationState extends State<DevicesIllustration>
    with TickerProviderStateMixin {
  late final _loop = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  );
  late final _selection = AnimationController(
    vsync: this,
    duration: Durations.medium2,
    value: 1,
  );
  late GetAppDevice _previous = widget.selected;

  bool get _still => MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_still) {
      _loop.value = DevicesPainter.stillFrame;
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void didUpdateWidget(DevicesIllustration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected == widget.selected) return;
    _previous = oldWidget.selected;
    if (_still) {
      _selection.value = 1;
    } else {
      _selection.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    _selection.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ExcludeSemantics(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox.fromSize(
          size: DevicesPainter.size,
          child: CustomPaint(
            painter: DevicesPainter(
              loop: _loop,
              selection: _selection,
              selected: widget.selected,
              previous: _previous,
              colorScheme: colorScheme,
            ),
            child: AnimatedBuilder(
              animation: _selection,
              builder: (context, _) => Stack(
                children: [
                  for (final device in GetAppDevice.values)
                    _logo(device, colorScheme),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _logo(GetAppDevice device, ColorScheme colorScheme) {
    final emphasis = DevicesPainter.emphasisOf(
      device,
      selected: widget.selected,
      previous: _previous,
      selection: _selection.value,
    );
    final size = DevicesPainter.tileSize(emphasis) / 2 * device.logoScale;
    final center = DevicesPainter.centerOf(device);

    return Positioned(
      left: center.dx - size / 2,
      top: center.dy - size / 2,
      width: size,
      height: size,
      child: SvgPicture.asset(
        device.logo,
        package: GetAppDevice.packageName,
        colorFilter: ColorFilter.mode(
          Color.lerp(
            colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
            colorScheme.onPrimaryContainer,
            emphasis,
          )!,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}
