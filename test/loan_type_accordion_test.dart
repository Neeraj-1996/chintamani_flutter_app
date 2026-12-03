import 'package:chintamani/screens/loan_type/loan_type_card.dart';
import 'package:chintamani/screens/loan_type/loan_type_screen.dart';
import 'package:chintamani/screens/loan_type/widgets/loan_documents_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Documents Required expands to show its document list', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoanDocumentsCard(
            subtitle: 'Keep these documents ready',
            documents: const [
              LoanDocumentData(
                icon: 'identity.png',
                fallback: Icons.badge_outlined,
                text: 'PAN Card',
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Documents Required'), findsOneWidget);
    expect(find.text('PAN Card'), findsNothing);

    await tester.tap(find.text('Documents Required'));
    await tester.pumpAndSettle();

    expect(find.text('PAN Card'), findsOneWidget);
  });

  testWidgets('both loan types expand using title and badge headers', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: LoanTypeScreen(
          onBack: _noop,
          onPersonalLoan: _noop,
          onPropertyLoan: _noop,
        ),
      ),
    );

    expect(find.byType(ExpansionTile), findsNWidgets(2));
    expect(find.text('Personal Loan'), findsOneWidget);
    expect(find.text('Instant'), findsOneWidget);
    expect(find.text('Loan Against Property'), findsOneWidget);
    expect(find.text('High Value'), findsOneWidget);

    await tester.tap(find.text('Loan Against Property'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Unlock the financial value of your property and get access to funds for your personal or business requirements.',
      ),
      findsOneWidget,
    );
    expect(find.text('Apply for Loan Against Property'), findsOneWidget);
  });

  testWidgets('personal loan title and badge expand the loan details', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoanTypeCard(
            title: 'Personal Loan',
            badge: 'Instant',
            description: 'Personal loan description',
            image: 'missing-image.png',
            benefits: const ['No collateral required'],
            buttonLabel: 'Apply for Personal Loan',
            onPressed: _noop,
            isAccordion: true,
          ),
        ),
      ),
    );

    expect(find.text('Personal Loan'), findsOneWidget);
    expect(find.text('Instant'), findsOneWidget);
    expect(find.text('Personal loan description'), findsNothing);

    await tester.tap(find.text('Personal Loan'));
    await tester.pumpAndSettle();

    expect(find.text('Personal loan description'), findsOneWidget);
    expect(find.text('No collateral required'), findsOneWidget);
    expect(find.text('Apply for Personal Loan'), findsOneWidget);
  });
}

void _noop() {}
