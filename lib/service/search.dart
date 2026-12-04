import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Search {
  final Box box = Hive.box('recentSearchBox');

  Future<List> queryList() async {
    return box.get('history') ?? [];
  }

  // 搜索历史最多保留条数
  static const int maxHistory = 20;

  Future<List> add(String searchText) async {
    List historyList = box.get('history') ?? [];
    // 统一按 trim 后的内容判重和存储
    final keyword = searchText.trim();
    historyList.remove(keyword);
    historyList.insert(0, keyword);
    // 超出上限删除最旧的
    if (historyList.length > maxHistory) {
      historyList = historyList.take(maxHistory).toList();
    }
    await box.put('history', historyList);
    return historyList;
  }

  void move(String searchText) {
    List historyList = box.get('history') ?? [];
    final index = historyList.indexOf(searchText);
    // 不存在时 indexOf 为 -1，直接 removeAt 会 RangeError
    if (index < 0) return;
    historyList.removeAt(index);
    box.put('history', historyList);
  }

  void clear() {
    box.clear();
  }
}
