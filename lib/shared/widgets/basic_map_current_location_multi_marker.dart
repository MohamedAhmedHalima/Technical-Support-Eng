import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';

import 'package:environment/core/logging/app_logger.dart';

class AppGoogleMap extends StatefulWidget {
  final List<MapLocationItem> locations;

  /// دي بتتنادى أول ما الماب تجيب location
  final Function(double lat, double long)? onCurrentLocationReady;

  final LatLng defaultLocation;
  final double defaultZoom;

  final bool myLocationEnabled;
  final bool myLocationButtonEnabled;

  const AppGoogleMap({
    super.key,
    required this.locations,
    this.onCurrentLocationReady,
    this.defaultLocation = const LatLng(24.7136, 46.6753),
    this.defaultZoom = 10,
    this.myLocationEnabled = true,
    this.myLocationButtonEnabled = true,
  });

  @override
  State<AppGoogleMap> createState() => _AppGoogleMapState();
}

class _AppGoogleMapState extends State<AppGoogleMap> {
  GoogleMapController? _mapController;

  LatLng? _currentLocation;

  bool _sentCurrentLocation = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getCurrentLocation();
    });
  }

  @override
  void didUpdateWidget(covariant AppGoogleMap oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.locations.length != widget.locations.length) {
      _moveCameraToMarkers();
    }
  }

  Future<void> _getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        AppLogger.warning('Location service is disabled');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        AppLogger.warning('Location permission denied');
        return;
      }

      final position = await Geolocator.getCurrentPosition();

      final currentLatLng = LatLng(
        position.latitude,
        position.longitude,
      );

      if (!mounted) return;

      setState(() {
        _currentLocation = currentLatLng;
      });

      await _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          currentLatLng,
          14,
        ),
      );

      if (!_sentCurrentLocation) {
        _sentCurrentLocation = true;

        widget.onCurrentLocationReady?.call(
          position.latitude,
          position.longitude,
        );
      }
    } catch (e) {
      AppLogger.error(
        'Unable to get the current location',
        metadata: {'errorType': e.runtimeType.toString()},
      );
    }
  }

  Set<Marker> _buildMarkers() {
    final Set<Marker> markers = {};

    if (_currentLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId("current_location"),
          position: _currentLocation!,
          infoWindow: const InfoWindow(title: "موقعي"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueAzure,
          ),
        ),
      );
    }

    for (final item in widget.locations) {
      markers.add(
        Marker(
          markerId: MarkerId(item.id),
          position: LatLng(
            item.latitude,
            item.longitude,
          ),
          infoWindow: InfoWindow(
            title:item.organizationCode ?? "",
            snippet:  item.title ?? "",
            onTap: (){}
          ),
        ),
      );
    }

    return markers;
  }

  LatLng _initialTarget() {
    if (_currentLocation != null) {
      return _currentLocation!;
    }

    if (widget.locations.isNotEmpty) {
      return LatLng(
        widget.locations.first.latitude,
        widget.locations.first.longitude,
      );
    }

    return widget.defaultLocation;
  }

  Future<void> _moveCameraToMarkers() async {
    if (_mapController == null) return;

    final allPoints = <LatLng>[];

    if (_currentLocation != null) {
      allPoints.add(_currentLocation!);
    }

    for (final item in widget.locations) {
      allPoints.add(
        LatLng(
          item.latitude,
          item.longitude,
        ),
      );
    }

    if (allPoints.isEmpty) return;

    if (allPoints.length == 1) {
      await _mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(
          allPoints.first,
          14,
        ),
      );
      return;
    }

    final bounds = _getBounds(allPoints);

    await _mapController!.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 70),
    );
  }

  LatLngBounds _getBounds(List<LatLng> points) {
    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;

    for (final point in points) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: _initialTarget(),
        zoom: widget.defaultZoom,
      ),
      onMapCreated: (controller) {
        _mapController = controller;
        _moveCameraToMarkers();
      },
      markers: _buildMarkers(),
      myLocationEnabled: widget.myLocationEnabled,
      myLocationButtonEnabled: widget.myLocationButtonEnabled,
        gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
          Factory<OneSequenceGestureRecognizer>(
                () => EagerGestureRecognizer(),
          ),
        },
    );
  }
}
class MapLocationItem {
  final String id;
  final String? title;
  final String? organizationCode;
  final double latitude;
  final double longitude;

  MapLocationItem({
    required this.id,
    this.title,
    this.organizationCode,
    required this.latitude,
    required this.longitude,
  });
}
