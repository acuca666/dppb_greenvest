import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AdopsiPohonApp());

    // Verify that the app starts with the home screen
    expect(find.text('Adopsi Pohon'), findsOneWidget);
    expect(find.text('Selamat datang di aplikasi adopsi pohon!'), findsOneWidget);
    
    // Verify bottom navigation is present
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Kalkulator'), findsOneWidget);
    expect(find.text('Pohon'), findsOneWidget);
    expect(find.text('Peta'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });

  testWidgets('Navigation test', (WidgetTester tester) async {
    await tester.pumpWidget(const AdopsiPohonApp());

    // Tap on calculator tab
    await tester.tap(find.text('Kalkulator'));
    await tester.pumpAndSettle();

    // Verify calculator screen is loaded
    expect(find.text('Kalkulator Emisi'), findsOneWidget);

    // Navigate back to home
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();

    // Tap on tree list tab
    await tester.tap(find.text('Pohon'));
    await tester.pumpAndSettle();

    // Verify tree list screen is loaded
    expect(find.text('Daftar Pohon'), findsOneWidget);

    // Navigate back to home
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();

    // Tap on map tab
    await tester.tap(find.text('Peta'));
    await tester.pumpAndSettle();

    // Verify map screen is loaded
    expect(find.text('Peta Lokasi Pohon'), findsOneWidget);

    // Navigate back to home
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();

    // Tap on profile tab
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();

    // Verify profile screen is loaded
    expect(find.text('Profil Saya'), findsOneWidget);
  });

  testWidgets('Emission calculator test', (WidgetTester tester) async {
    await tester.pumpWidget(const AdopsiPohonApp());

    // Navigate to calculator
    await tester.tap(find.text('Kalkulator'));
    await tester.pumpAndSettle();

    // Verify calculator elements
    expect(find.text('Kalkulator Emisi'), findsOneWidget);
    expect(find.text('Total Emisi CO2'), findsOneWidget);
    expect(find.text('Transportasi'), findsOneWidget);
    expect(find.text('Rumah Tangga'), findsOneWidget);
    expect(find.text('Konsumsi'), findsOneWidget);

    // Find input fields for transportation
    expect(find.text('Mobil Pribadi'), findsOneWidget);
    expect(find.text('Motor'), findsOneWidget);
    expect(find.text('Bus'), findsOneWidget);
    expect(find.text('Pesawat'), findsOneWidget);

    // Enter some emission data
    await tester.tap(find.text('Transportasi')); // Switch to transport tab
    await tester.pumpAndSettle();
    
    await tester.enterText(find.ancestor(of: find.text('Mobil Pribadi'), matching: find.byType(TextField)).first, '100');
    await tester.pumpAndSettle();

    // Check if emission is calculated
    expect(find.text('12.00 kg'), findsOneWidget); // 100 km * 0.12 kg/km

    // Enter more data
    await tester.enterText(find.ancestor(of: find.text('Motor'), matching: find.byType(TextField)).first, '50');
    await tester.pumpAndSettle();

    // Check if total emission is updated
    expect(find.text('15.00 kg'), findsOneWidget); // 12.00 + (50 * 0.06)

    // Test reset button
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    // Verify emissions are reset
    expect(find.text('0.00 kg'), findsOneWidget);
  });

  testWidgets('Emission result dialog test', (WidgetTester tester) async {
    await tester.pumpWidget(const AdopsiPohonApp());

    // Navigate to calculator
    await tester.tap(find.text('Kalkulator'));
    await tester.pumpAndSettle();

    // Enter emission data
    await tester.tap(find.text('Transportasi')); // Switch to transport tab
    await tester.pumpAndSettle();
    
    await tester.enterText(find.ancestor(of: find.text('Mobil Pribadi'), matching: find.byType(TextField)).first, '100');
    await tester.pumpAndSettle();

    // Tap on recommendation button
    await tester.tap(find.text('Lihat Rekomendasi'));
    await tester.pumpAndSettle();

    // Verify dialog appears
    expect(find.text('Hasil Kalkulasi Emisi'), findsOneWidget);
    expect(find.text('Total Emisi CO2'), findsOneWidget);
    expect(find.text('Saran untuk Anda'), findsOneWidget);
    expect(find.text('Rekomendasi Pohon'), findsOneWidget);

    // Verify tree recommendations are displayed
    expect(find.text('Pohon Jati'), findsOneWidget);
    expect(find.text('Tectona grandis'), findsOneWidget);
    expect(find.text('Serap CO2: 22.0 kg/tahun'), findsOneWidget);

    // Test adoption button
    await tester.tap(find.text('Adopsi').first);
    await tester.pumpAndSettle();

    // Verify success message
    expect(find.text('Pohon Pohon Jati berhasil ditambahkan ke keranjang adopsi!'), findsOneWidget);

    // Close the dialog
    await tester.tap(find.text('Tutup'));
    await tester.pumpAndSettle();
  });

  testWidgets('Tree list test', (WidgetTester tester) async {
    await tester.pumpWidget(const AdopsiPohonApp());

    // Navigate to tree list
    await tester.tap(find.text('Pohon'));
    await tester.pumpAndSettle();

    // Verify tree list elements
    expect(find.text('Daftar Pohon'), findsOneWidget);
    expect(find.text('Cari pohon favorit Anda...'), findsOneWidget);
    expect(find.text('Pohon Tersedia'), findsOneWidget);
    expect(find.text('Siap Adopsi'), findsOneWidget);
    expect(find.text('Harga Rata-rata'), findsOneWidget);

    // Verify sample trees are displayed
    expect(find.text('Pohon Jati'), findsOneWidget);
    expect(find.text('Pohon Mahoni'), findsOneWidget);
    expect(find.text('Pohon Sengon'), findsOneWidget);
    expect(find.text('Pohon Cemara'), findsOneWidget);
    expect(find.text('Pohon Trembesi'), findsOneWidget);

    // Test search functionality
    await tester.enterText(find.byType(TextField), 'Jati');
    await tester.pumpAndSettle();

    // Verify search results
    expect(find.text('Pohon Jati'), findsOneWidget);
    expect(find.text('Pohon Mahoni'), findsNothing);

    // Clear search
    await tester.tap(find.byIcon(Icons.clear));
    await tester.pumpAndSettle();

    // Test category filter
    await tester.tap(find.text('Pohon Keras'));
    await tester.pumpAndSettle();

    // Verify filtered results
    expect(find.text('Pohon Jati'), findsOneWidget);
    expect(find.text('Pohon Mahoni'), findsOneWidget);
    expect(find.text('Pohon Sengon'), findsNothing);
  });

  testWidgets('Tree detail dialog test', (WidgetTester tester) async {
    await tester.pumpWidget(const AdopsiPohonApp());

    // Navigate to tree list
    await tester.tap(find.text('Pohon'));
    await tester.pumpAndSettle();

    // Tap on a tree to show details
    await tester.tap(find.text('Pohon Jati'));
    await tester.pumpAndSettle();

    // Verify tree detail dialog
    expect(find.text('Informasi'), findsOneWidget);
    expect(find.text('Tectona grandis'), findsOneWidget);
    expect(find.text('Pohon jati adalah pohon yang kuat dan tahan lama, sangat baik untuk penyerapan CO2.'), findsOneWidget);
    expect(find.text('Informasi'), findsOneWidget);
    expect(find.text('Manfaat'), findsOneWidget);
    expect(find.text('Lokasi'), findsOneWidget);

    // Test adoption button
    await tester.tap(find.text('Adopsi Sekarang'));
    await tester.pumpAndSettle();

    // Verify success message
    expect(find.text('Pohon Pohon Jati berhasil ditambahkan ke keranjang adopsi!'), findsOneWidget);

    // Close the dialog
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
  });
}
