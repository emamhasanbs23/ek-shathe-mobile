import 'package:ek_shathe_mobile/core/theme/app_theme.dart';
import 'package:ek_shathe_mobile/features/trips/data/models/trip_invitation_dto.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/riverpod/trip_providers.dart';
import 'package:ek_shathe_mobile/features/trips/presentation/widgets/invite_users_sheet.dart';
import 'package:ek_shathe_mobile/l10n/generated/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('search results render with an Invite button', (tester) async {
    tester.view
      ..physicalSize = const Size(412, 900)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          invitableUsersProvider(7, 'jil').overrideWith(
            (ref) async => const [
              InvitableUserDto(
                id: 41,
                name: 'Jilane Hasan',
                emailMasked: 'j***@yopmail.com',
              ),
            ],
          ),
        ],
        child: ScreenUtilInit(
          designSize: const Size(412, 900),
          builder: (_, _) => MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: InviteUsersSheet(tripId: 7, seatsLeft: 2),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText), 'jil');
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('2 seats left'), findsOneWidget);
    expect(find.text('Jilane Hasan'), findsOneWidget);
    expect(find.text('Invite'), findsOneWidget);
  });
}
