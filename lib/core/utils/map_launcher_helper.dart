import 'package:evently_app_abbas/core/utils/toast_helper.dart';
import 'package:url_launcher/url_launcher.dart';

abstract class MapLauncherHelper {
  static Future<void> openInGoogleMaps({
    required double latitude,
    required double longitude,
    String? label,
  }) async {
    final googleMapsUri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude',
    );
    final geoUri = Uri.parse(
      label != null && label.isNotEmpty
          ? 'geo:$latitude,$longitude?q=$latitude,$longitude(${Uri.encodeComponent(label)})'
          : 'geo:$latitude,$longitude?q=$latitude,$longitude',
    );

    if (await canLaunchUrl(googleMapsUri)) {
      final launched = await launchUrl(
        googleMapsUri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return;
    }

    if (await canLaunchUrl(geoUri)) {
      final launched = await launchUrl(
        geoUri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return;
    }

    ToastHelper.showError('Could not open Google Maps.');
  }
}
