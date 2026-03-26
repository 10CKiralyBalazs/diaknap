import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:diaknap/main.dart';

void main() {
  testWidgets('Csapat hozzáadása teszt', (WidgetTester tester) async {
    // 1. App elindítása
    await tester.pumpWidget(const VersenyApp());

    // 2. Ellenőrizzük, hogy megjelenik-e a fejléc
    expect(find.text('Liget Csapatverseny 2026'), findsOneWidget);

    // 3. Írjunk be egy csapatnevet (pl. 10.B)
    await tester.enterText(find.byType(TextField), '10.B');
    
    // 4. Nyomjunk rá a hozzáadás gombra (az ikon alapján keressük)
    await tester.tap(find.byIcon(Icons.add_circle));
    await tester.pump(); // Frissítjük a felületet

    // 5. Ellenőrizzük, hogy a csapat neve megjelent-e a táblázatban
    expect(find.text('10.B'), findsOneWidget);
    
    // 6. Ellenőrizzük, hogy megjelent-e az összesen pontszám (kezdetben 0 / 150)
    expect(find.text('0 / 150'), findsOneWidget);
  });
}