import 'package:flutter_test/flutter_test.dart';

import 'package:lab_5_local_storage_in_flutter/main.dart';

void main() {
  testWidgets('Posts manager local app renders main shell', (tester) async {
    await tester.pumpWidget(const PostsManagerLocalApp());

    expect(find.text('Posts Manager Local'), findsOneWidget);
    expect(find.text('Add Post'), findsOneWidget);
  });
}
