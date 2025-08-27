import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

Future<List<String>> listAssets() async {
  final String manifestContent = await rootBundle.loadString('AssetManifest.json');
  final Map<String, dynamic> manifestMap = json.decode(manifestContent);

  // Filter and extract asset paths as needed
  final List<String> assetPaths = manifestMap.keys.toList();
  return assetPaths;
}

void main() {
  // Ensure the Flutter test binding is initialized so rootBundle is available.
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('includes assets', (tester) async {
    final assets = await listAssets();
    expect(assets.contains('packages/included_package/assets/included.jpg'), isTrue);
    expect(assets.contains('packages/overridden_package/assets/overridden.jpg'), isTrue);
  });
}
