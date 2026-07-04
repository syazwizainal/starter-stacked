import 'package:flutter_test/flutter_test.dart';
import 'package:uniconfess/app/app.locator.dart';

import '../helpers/test_helpers.dart';

void main() {
  group('CommunitiesViewModel Tests -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());
  });
}
