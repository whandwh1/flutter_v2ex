import 'package:flutter_test/flutter_test.dart';
import 'package:html/parser.dart' as html_parser;

import 'package:flutter_v2ex/http/dio_web.dart';

void main() {
  group('DioRequestWeb.parseTabTopicItems', () {
    test('解析完整的主题 cell', () {
      final doc = html_parser.parse('''
        <div class="cell item">
          <a href="/member/alice"><img src="https://cdn.example.com/a.png"></a>
          <span class="item_title"><a href="/t/123456#reply9">标题一</a></span>
          <span class="topic_info">
            <a class="node" href="/go/tech">技术</a>
            <a href="/member/alice">alice</a>
            <a href="/member/bob">bob</a>
            <span>2 小时前</span>
          </span>
        </div>
      ''');

      final list = DioRequestWeb.parseTabTopicItems(doc);

      expect(list, hasLength(1));
      final item = list.first;
      expect(item.topicId, '123456');
      expect(item.topicTitle, '标题一');
      expect(item.replyCount, 9);
      expect(item.avatar, 'https://cdn.example.com/a.png');
      expect(item.nodeId, 'tech');
      expect(item.nodeName, '技术');
      expect(item.memberId, 'alice');
      expect(item.lastReplyMId, 'bob');
      expect(item.lastReplyTime, '2 小时前');
    });

    test('0 回复主题的 href 不含 #replyN，replyCount 为 0', () {
      final doc = html_parser.parse('''
        <div class="cell item">
          <span class="item_title"><a href="/t/654321">无回复</a></span>
        </div>
      ''');

      final list = DioRequestWeb.parseTabTopicItems(doc);

      expect(list, hasLength(1));
      expect(list.first.topicId, '654321');
      expect(list.first.replyCount, 0);
      expect(list.first.avatar, '');
      expect(list.first.nodeId, '');
    });

    test('缺标题或非主题链接的 cell 被跳过，不抛异常', () {
      final doc = html_parser.parse('''
        <div class="cell item"><span>没有标题链接</span></div>
        <div class="cell item"><span class="item_title"><a href="/about">非主题</a></span></div>
        <div class="cell item"><span class="item_title"><a href="/t/1">正常</a></span></div>
      ''');

      final list = DioRequestWeb.parseTabTopicItems(doc);

      expect(list, hasLength(1));
      expect(list.first.topicId, '1');
    });
  });
}
