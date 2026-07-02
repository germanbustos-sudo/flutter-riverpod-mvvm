import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_demo_app/features/crypto_list/presentation/views/crypto_list_screen.dart';

void main() {
  testWidgets('CryptoListScreen renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: CryptoListScreen()),
    );

    expect(find.text('Crypto Tracker'), findsOneWidget);
  });
}
