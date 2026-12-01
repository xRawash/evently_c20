import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

class OsmTileLayer extends StatelessWidget {
  const OsmTileLayer({super.key});

  static const ColorFilter _darkModeFilter = ColorFilter.matrix(<double>[
    -0.85, 0, 0, 0, 225,
    0, -0.85, 0, 0, 228,
    0, 0, -0.75, 0, 235,
    0, 0, 0, 1, 0,
  ]);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      userAgentPackageName: 'com.evently.app',
      tileBuilder: isDark
          ? (context, tileWidget, tile) => ColorFiltered(
                colorFilter: _darkModeFilter,
                child: tileWidget,
              )
          : null,
    );
  }
}
