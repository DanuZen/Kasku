import 'package:flutter_test/flutter_test.dart';

import 'package:kasku/app.dart';

void main() {
  testWidgets('KasKuApp menampilkan layar Beranda', (tester) async {
    await tester.pumpWidget(const KasKuApp());

    expect(find.text('Beranda'), findsOneWidget);
  });
}
