import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

extension MapControllerExtensions on MapController {
  void fitBounds(
    LatLngBounds bounds, {
    FitBoundsOptions options = const FitBoundsOptions(),
  }) {
    final center = bounds.center;
    final zoom = getBoundsZoom(bounds, options);
    move(center, zoom);
  }

  double getBoundsZoom(
  LatLngBounds bounds,
  FitBoundsOptions options,
) {
  final worldSize = 256.0; // Default tile size in pixels

  final latDiff = bounds.northEast.latitude - bounds.southWest.latitude;
  final lngDiff = bounds.northEast.longitude - bounds.southWest.longitude;

  // Padding added to bounds
  final paddedWidth = (options.width ?? 400) - options.padding.horizontal;
  final paddedHeight = (options.height ?? 400) - options.padding.vertical;

  // Calculate zoom for both latitude and longitude
  final zoomLat = log(worldSize / latDiff) / log(2);
  final zoomLng = log(worldSize / lngDiff) / log(2);

  // Calculate final zoom based on the smaller dimension (fit to view)
  double zoom = min(zoomLat, zoomLng);

  // Apply clamping to ensure the zoom stays within valid bounds
  return zoom.clamp(options.minZoom, options.maxZoom);
}

}

class FitBoundsOptions {
  final EdgeInsets padding;
  final double? width;
  final double? height;
  final double minZoom;
  final double maxZoom;

  const FitBoundsOptions({
    this.padding = EdgeInsets.zero,
    this.width,
    this.height,
    this.minZoom = 0.0,
    this.maxZoom = 18.0,
  });
}
