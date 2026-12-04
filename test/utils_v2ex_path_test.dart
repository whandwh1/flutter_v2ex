import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_v2ex/utils/utils.dart';

void main() {
  group('Utils.parseV2exPath', () {
    test('带页码和回复锚点', () {
      expect(Utils.parseV2exPath('/t/919475?p=1#r_12345'), {
        'path': '/t/919475',
        'p': '1',
        'replyId': '12345',
      });
    });

    test('只有回复锚点时不丢 replyId', () {
      expect(Utils.parseV2exPath('/t/919475#r_12345'), {
        'path': '/t/919475',
        'replyId': '12345',
      });
    });

    test('只有页码', () {
      expect(Utils.parseV2exPath('/t/919475?p=2'), {
        'path': '/t/919475',
        'p': '2',
      });
    });

    test('其他查询参数不会被误当成页码', () {
      expect(Utils.parseV2exPath('/t/919475?spam=1'), {
        'path': '/t/919475',
      });
    });

    test('节点链接', () {
      expect(Utils.parseV2exPath('/go/android'), {'path': '/go/android'});
    });
  });
}
