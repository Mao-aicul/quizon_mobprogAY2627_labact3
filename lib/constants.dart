import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

const String appName = 'Kweentuhan';
const String profileName = 'Maureen Quizon';

const Color appPrimary = Color(0xFF522C5D);
const Color appBackground = Color(0xFFFFE3D8);
const Color appBanner = Color(0xFF29104A);
const Color appTextDark = Color(0xFF150016);
const Color appTextGrey = Color(0xFF845162);
const Color appBlush = Color(0xFFE3B6B1);

// Links starting with http use NetworkImage, anything else is an asset.
// Empty or null means there is no image.
ImageProvider? _imageProvider(String? path) {
  if (path == null || path.trim().isEmpty) return null;
  if (path.startsWith('http')) {
    // On Chrome, send the link through a free image proxy that allows browsers.
    if (kIsWeb) {
      return NetworkImage('https://wsrv.nl/?url=${Uri.encodeComponent(path)}');
    }
    // On Android, look like a normal browser so Pinterest doesn't block it.
    return NetworkImage(path, headers: {'User-Agent': 'Mozilla/5.0'});
  }
  return AssetImage(path);
}

const Widget _imageFallback = ColoredBox(
  color: appBlush,
  child: Center(child: Icon(Icons.broken_image, color: appPrimary)),
);

// Round picture. Shows a person icon when there is no image.
Widget buildAvatar(String? path, double radius) {
  final image = _imageProvider(path);
  return CircleAvatar(
    radius: radius,
    backgroundColor: appBlush,
    backgroundImage: image,
    child: image == null
        ? Icon(Icons.person, size: radius, color: appPrimary)
        : null,
  );
}

// Rectangle picture. Shows a placeholder when empty or when it fails to load.
Widget buildImage(String? path, {double? height}) {
  final image = _imageProvider(path);
  final fallback = SizedBox(
    height: height ?? 150,
    width: double.infinity,
    child: _imageFallback,
  );
  if (image == null) return fallback;
  return Image(
    image: image,
    width: double.infinity,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) => fallback,
  );
}