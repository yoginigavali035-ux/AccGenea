// Real app screens with a made-up family, for store_assets/apple/build.py.
import 'package:flutter/widgets.dart';

import '../../play/shots/real_screens_test.dart';

void main() => renderScreens(
  out: 'store_assets/apple/shots/iphone',
  size: const Size(1320, 2868),
  dpr: 3,
  top: 62,
  bottom: 34,
  platform: TargetPlatform.iOS,
);
