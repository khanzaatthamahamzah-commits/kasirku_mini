import 'package:flutter_test/flutter_test.dart';
import 'package:kasirku_mini/main.dart';

void main() {
  testWidgets('KasirKuMiniApp smoke test', (WidgetTester tester) async {
    // Build app dan jalankan frame.
    await tester.pumpWidget(const KasirKuMiniApp());

    // Memastikan judul KasirKu Mini muncul di layar
    expect(find.text('KasirKu Mini'), findsWidgets);
  });
}
