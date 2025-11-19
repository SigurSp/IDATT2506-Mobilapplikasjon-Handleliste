import 'package:flutter_test/flutter_test.dart';
import 'package:todo_shopping_app/models/todo_item.dart';

void main() {
  test('TodoItem copyWith and JSON roundtrip', () {
    final item = TodoItem(text: 'Milk', order: 0);
    expect(item.text, 'Milk');
    expect(item.done, isFalse);
    expect(item.order, 0);

    final modified = item.copyWith(done: true, order: 1);
    expect(modified.done, isTrue);
    expect(modified.order, 1);
    expect(modified.text, 'Milk');
    expect(modified.id, item.id);

    final json = modified.toJson();
    final fromJson = TodoItem.fromJson(json);
    expect(fromJson.id, modified.id);
    expect(fromJson.text, modified.text);
    expect(fromJson.done, modified.done);
    expect(fromJson.order, modified.order);
  });
}