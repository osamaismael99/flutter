import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_starter/main.dart';

void main() {
  testWidgets('الشاشة الرئيسية بتظهر بالعربي والعداد بيزيد', (tester) async {
    await tester.pumpWidget(const StarterApp());

    expect(find.text('تطبيق البداية'), findsOneWidget);
    expect(find.text('أهلاً بيك'), findsOneWidget);
    expect(find.text('عدد الضغطات: 0'), findsOneWidget);

    await tester.tap(find.byType(FilledButton));
    await tester.pump();

    expect(find.text('عدد الضغطات: 1'), findsOneWidget);
  });
}
