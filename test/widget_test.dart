import 'package:flutter_test/flutter_test.dart';
import 'package:multiverso_explorer/app.dart';

void main() {
  testWidgets('apresenta o título do aplicativo', (tester) async {
    await tester.pumpWidget(const MultiversoExplorerApp());
    expect(find.text('Multiverso Explorer'), findsOneWidget);
  });
}
