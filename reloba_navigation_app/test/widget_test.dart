import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reloba_navigation_app/dashboard_page.dart';
import 'package:reloba_navigation_app/image_upload_page.dart';

void main() {
  testWidgets('Dashboard shows the account and opens image upload', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: DashboardPage(username: 'student@example.com')),
    );

    expect(find.text('Welcome, student@example.com!'), findsOneWidget);
    expect(find.text('Manage Student Records'), findsOneWidget);

    final uploadButton = find.text('Upload Image');
    await tester.scrollUntilVisible(uploadButton, 200);
    await tester.tap(uploadButton);
    await tester.pumpAndSettle();
    expect(find.byType(ImageUploadPage), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(DashboardPage), findsOneWidget);
  });
}
