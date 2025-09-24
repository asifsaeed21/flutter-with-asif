import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Ch9MapsDetailsScreen extends StatelessWidget {
  const Ch9MapsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Maps & Geo in Flutter'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _header(text, color, Icons.map_rounded, 'Google Maps, Geocoding & Geofencing'),
          const SizedBox(height: 20),
          _card(text, color, 'Packages & Setup', [
            'Use google_maps_flutter for native maps (Android/iOS).',
            'Use flutter_map + OpenStreetMap if you prefer open-source tiles.',
            'Add API keys: AndroidManifest.xml (meta-data) and iOS AppDelegate/Info.plist.',
            'Enable Maps SDK, Geocoding, Directions API in Google Cloud Console if needed.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Rendering & Camera', [
            'Initialize with CameraPosition and target LatLng.',
            'Control camera with animateCamera and newCameraPosition.',
            'Handle onMapCreated for controller references.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Markers, Circles & Polylines', [
            'Add custom markers using BitmapDescriptor.fromAssetImage.',
            'Group many points with marker clustering packages to keep performance smooth.',
            'Draw polylines for routes; cache decoded polylines from Directions API.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Geocoding & Places', [
            'Forward/Reverse Geocoding: address <-> coordinates.',
            'Use geocoding package or Google Geocoding API.',
            'Autocomplete search with Places API and session tokens to reduce billing.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Geolocation & Geofencing', [
            'Get device location with geolocator and permission_handler.',
            'Watch position streams for live tracking; throttle for battery.',
            'Use background_geolocation/geofence packages for region entry/exit events.',
          ]),
          const SizedBox(height: 12),
          _card(text, color, 'Performance & UX Tips', [
            'Debounce network requests on map drag/zoom.',
            'Lazy load markers; avoid rebuilding full map on small changes.',
            'Respect platform permissions flows and provide rationale dialogs.',
          ]),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }

  Widget _header(TextTheme text, ColorScheme color, IconData icon, String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color.primary.withOpacity(0.92), color.primaryContainer.withOpacity(0.75)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(color: color.onPrimary.withOpacity(0.12), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color.onPrimary, size: 24)),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: text.titleLarge?.copyWith(color: color.onPrimary, fontWeight: FontWeight.w800))),
      ]),
    );
  }

  Widget _card(TextTheme text, ColorScheme color, String title, List<String> bullets) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: color.primary)),
          const SizedBox(height: 8),
          ...bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.check_circle, color: color.primary, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(b, style: text.bodyMedium?.copyWith(color: color.onSurface.withOpacity(0.95)))),
                ]),
              )),
        ]),
      ),
    );
  }
}


