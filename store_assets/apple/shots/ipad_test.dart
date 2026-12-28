// Real app screens with a made-up family, for store_assets/apple/build.py.
import 'package:flutter/widgets.dart';

import '../../play/shots/real_screens_test.dart';

void main() => renderScreens(
  out: 'store_assets/apple/shots/ipad',
  size: const Size(2064, 2752),
  dpr: 2,
  top: 32,
  bottom: 20,
  platform: TargetPlatform.iOS,
);
