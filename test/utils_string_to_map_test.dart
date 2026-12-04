import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_v2ex/utils/utils.dart';

void main() {
  group('Utils.stringToMap', () {
    test('解析正常的 key:value 片段', () {
      expect(
        Utils.stringToMap('noticeId:3#topicId:42'),
        {'noticeId': '3', 'topicId': '42'},
      );
    });

    test('空 payload 返回空 Map 而不是抛 RangeError', () {
      expect(Utils.stringToMap(''), isEmpty);
    });

    test('缺少冒号的片段被跳过', () {
      expect(
        Utils.stringToMap('noticeId:3#oops'),
        {'noticeId': '3'},
      );
    });
  });
}
