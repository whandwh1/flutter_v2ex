import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_v2ex/utils/utils.dart';

void main() {
  group('Utils.needUpdate', () {
    test('远端主版本更高返回 true', () {
      expect(Utils.needUpdate('1.3.3', 'v1.4.0'), isTrue);
    });

    test('版本相同返回 false', () {
      expect(Utils.needUpdate('1.3.3', 'v1.3.3'), isFalse);
    });

    test('远端段数少于本地时不应越界', () {
      expect(Utils.needUpdate('1.3.3', 'v1'), isFalse);
    });

    test('远端段数多于本地时不应漏报', () {
      expect(Utils.needUpdate('1.4', 'v1.4.1'), isTrue);
    });

    test('带预发布后缀不应抛 FormatException', () {
      expect(Utils.needUpdate('1.3.3', 'v1.3.3-rc1'), isFalse);
    });
  });
}
