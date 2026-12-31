import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/l10n/app_localizations.dart';
import 'package:genealogy_application/models/auth_user.dart';
import 'package:genealogy_application/models/enums.dart';
import 'package:genealogy_application/models/person.dart';
import 'package:genealogy_application/repositories/admin_repository.dart';
import 'package:genealogy_application/repositories/auth_repository.dart';
import 'package:genealogy_application/screens/admin_blocked_items_screen.dart';
import 'package:genealogy_application/screens/admin_dashboard_screen.dart';
import 'package:genealogy_application/screens/admin_hierarchy_graph_screen.dart';
import 'package:genealogy_application/screens/admin_total_members_screen.dart';
import 'package:genealogy_application/state/auth_controller.dart';
import 'package:genealogy_application/state/tree_layout_controller.dart';
import 'package:genealogy_application/widgets/tree_layout.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/memory_session_store.dart';

class _FakeAdminBackend {
  String currentRole = 'admin';
  bool hierarchy2Blocked = true;
  bool user2Blocked = false;
  int adminRequestsSeen = 0;

  final List<Map<String, Object?>> hierarchies = [
    {
      'id': 'h1',
      'name': "Kumbhare's Vanshavali",
      'kul': 'Kumbhare',
      'gotra': 'Khalap',
      'district': 'Jalgaon',
      'taluka': 'Chalisgaon',
      'nativeVillage': 'Umbarkhede',
      'memberCount': 41,
      'generationCount': 7,
      'userCount': 3,
      'isBlocked': false,
      'createdBy': {'name': 'Gaurav', 'email': 'gauravk@example.com'},
    },
    {
      'id': 'h2',
      'name': "Agarwal's Vanshavali",
      'kul': 'Agarwal',
      'gotra': 'Angiras',
      'district': 'Nashik',
      'taluka': 'Niphad',
      'nativeVillage': 'Kasara',
      'memberCount': 21,
      'generationCount': 6,
      'userCount': 1,
      'isBlocked': true,
      'createdBy': {'name': 'Pooja', 'email': 'pooja@example.com'},
    },
  ];

  final List<Map<String, Object?>> users = [
    {
      'id': 'u-admin',
      'name': 'Administrator',
      'email': 'admin@example.com',
      'mobileE164': '',
      'role': 'admin',
      'hasPassword': true,
      'isBlocked': false,
      'tree': null,
    },
    {
      'id': 'u-2',
      'name': 'Gaurav Kumbhare',
      'email': 'gauravk@example.com',
      'mobileE164': '+919860475121',
      'role': 'user',
      'hasPassword': true,
      'isBlocked': false,
      'tree': {'id': 'h1', 'name': "Kumbhare's Vanshavali", 'kul': 'Kumbhare'},
    },
  ];

  Map<String, Object?> _userPayload(String role) => switch (role) {
    'admin' => {
      'id': 'u-admin',
      'name': 'Administrator',
      'email': 'admin@example.com',
      'treeId': null,
      'rootPersonId': null,
      'membershipStatus': 'none',
      'role': 'admin',
      'isBlocked': false,
    },
    'user_with_tree' => {
      'id': 'u-2',
      'name': 'Gaurav Kumbhare',
      'email': 'gauravk@example.com',
      'treeId': 'h1',
      'rootPersonId': 'p-self',
      'membershipStatus': 'approved',
      'role': 'user',
      'isBlocked': false,
    },
    _ => {
      'id': 'u-new',
      'name': 'New User',
      'email': 'newuser@example.com',
      'treeId': null,
      'rootPersonId': null,
      'membershipStatus': 'none',
      'role': 'user',
      'isBlocked': false,
    },
  };

  ApiClient createApi({MemorySessionStore? store}) => ApiClient(
    sessionStore: store ?? MemorySessionStore(),
    httpClient: MockClient((req) async {
      final path = req.url.path;
      if (path.startsWith('/api/admin')) {
        adminRequestsSeen++;
        if (currentRole != 'admin') {
          return http.Response(
            jsonEncode({'message': 'Admin access required.'}),
            403,
          );
        }
      }

      if (req.method == 'POST' && path == '/api/auth/login/send-otp') {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        final email = (body['email'] as String? ?? '').toLowerCase();
        if (email == 'admin@example.com') {
          currentRole = 'admin';
        } else if (email == 'gauravk@example.com') {
          currentRole = 'user_with_tree';
        } else {
          currentRole = 'user_no_tree';
        }
        return http.Response(
          jsonEncode({
            'message': '6-digit OTP sent to your email.',
            'cooldownSeconds': 30,
          }),
          200,
        );
      }

      if (req.method == 'POST' && path == '/api/auth/otp/verify') {
        return http.Response(
          jsonEncode({'user': _userPayload(currentRole)}),
          200,
          headers: {'set-cookie': 'token=jwt-$currentRole; Path=/; HttpOnly'},
        );
      }

      if (req.method == 'POST' && path == '/api/auth/login') {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        final email = (body['email'] as String? ?? '').toLowerCase();
        if (email == 'admin@example.com') {
          currentRole = 'admin';
        } else if (email == 'gauravk@example.com') {
          currentRole = 'user_with_tree';
        } else {
          currentRole = 'user_no_tree';
        }
        return http.Response(
          jsonEncode({'user': _userPayload(currentRole)}),
          200,
          headers: {'set-cookie': 'token=jwt-$currentRole; Path=/; HttpOnly'},
        );
      }

      if (req.method == 'GET' && path == '/api/auth/me') {
        return http.Response(
          jsonEncode({'user': _userPayload(currentRole)}),
          200,
        );
      }

      if (req.method == 'POST' && path == '/api/auth/logout') {
        return http.Response(jsonEncode({'message': 'Logged out.'}), 200);
      }

      if (req.method == 'GET' && path == '/api/admin/hierarchies') {
        final list = [
          for (final h in hierarchies)
            {
              ...h,
              if (h['id'] == 'h2') 'isBlocked': hierarchy2Blocked,
            },
        ];
        return http.Response(jsonEncode({'hierarchies': list}), 200);
      }

      if (req.method == 'GET' && path == '/api/admin/hierarchies/h1/graph') {
        return http.Response(
          jsonEncode({
            'tree': hierarchies[0],
            'people': [
              {
                'id': 'p-father',
                'name': 'Ramesh Kumbhare',
                'gender': 'male',
                'birthplace': 'Jalgaon',
                'parents': const [],
                'spouses': const ['p-mother'],
                'generation': 1,
              },
              {
                'id': 'p-mother',
                'name': 'Sunita Kumbhare',
                'gender': 'female',
                'birthplace': 'Nashik',
                'parents': const [],
                'spouses': const ['p-father'],
                'generation': 1,
              },
              {
                'id': 'p-self',
                'name': 'Gaurav Kumbhare',
                'gender': 'male',
                'birthplace': 'Dhule',
                'parents': [
                  {'personId': 'p-father', 'type': 'biological'},
                  {'personId': 'p-mother', 'type': 'biological'},
                ],
                'spouses': const [],
                'generation': 2,
              },
            ],
          }),
          200,
        );
      }

      if (req.method == 'GET' && path == '/api/admin/hierarchies/h2/graph') {
        return http.Response(
          jsonEncode({
            'tree': {...hierarchies[1], 'isBlocked': hierarchy2Blocked},
            'people': [
              {
                'id': 'p-pooja',
                'name': 'Pooja Agarwal',
                'gender': 'female',
                'birthplace': 'Nashik',
                'parents': const [],
                'spouses': const [],
                'generation': 1,
                'relationToUser': 'self',
              },
            ],
          }),
          200,
        );
      }

      if (req.method == 'POST' &&
          (path == '/api/admin/hierarchies/h1/block' ||
              path == '/api/admin/hierarchies/h2/block')) {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        final blocked = body['blocked'] as bool;
        if (path.contains('/h2/')) hierarchy2Blocked = blocked;
        return http.Response(jsonEncode({'affectedUsers': 1}), 200);
      }

      if (req.method == 'GET' && path == '/api/admin/users') {
        final list = [
          for (final u in users)
            {
              ...u,
              if (u['id'] == 'u-2') 'isBlocked': user2Blocked,
            },
        ];
        return http.Response(jsonEncode({'users': list}), 200);
      }

      if (req.method == 'POST' && path == '/api/admin/users/u-2/block') {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        user2Blocked = body['blocked'] as bool;
        return http.Response(jsonEncode({'message': 'Updated'}), 200);
      }

      if (req.method == 'POST' &&
          path == '/api/admin/users/u-2/check-password') {
        final body = jsonDecode(req.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({
            'hasPassword': true,
            'matches': body['password'] == 'secret123',
          }),
          200,
        );
      }

      if (req.method == 'POST' &&
          path == '/api/admin/users/u-2/set-password') {
        return http.Response(
          jsonEncode({'message': 'Password updated successfully.'}),
          200,
        );
      }

      if (req.method == 'GET' && path == '/api/tree') {
        return http.Response(
          jsonEncode({
            'treeId': 'h1',
            'rootPersonId': 'p-self',
            'tree': {
              'id': 'h1',
              'name': "Kumbhare's Vanshavali",
              'kul': 'Kumbhare',
              'gotra': 'Khalap',
              'district': 'Jalgaon',
              'taluka': 'Chalisgaon',
              'nativeVillage': 'Umbarkhede',
            },
            'people': [
              {
                'id': 'p-self',
                'name': 'Gaurav Kumbhare',
                'gender': 'male',
                'parents': const [],
                'spouses': const [],
                'generation': 1,
                'relationToUser': 'self',
                'isSelf': true,
              },
            ],
          }),
          200,
        );
      }

      if (req.method == 'GET' && path == '/api/join-requests') {
        return http.Response(jsonEncode({'requests': const []}), 200);
      }

      return http.Response(jsonEncode(const {}), 200);
    }),
  );
}

void main() {
  test('AuthUser parses backend role and distinguishes admin from normal user', () {
    final admin = AuthUser.fromJson({
      'id': '1',
      'email': 'vaibhavfprasad@gmail.com',
      'treeId': null,
      'rootPersonId': null,
      'membershipStatus': 'none',
      'role': 'admin',
    });
    expect(admin.isAdmin, isTrue);
    expect(admin.hasTree, isFalse);

    final normal = AuthUser.fromJson({
      'id': '2',
      'email': 'user@example.com',
      'treeId': null,
      'rootPersonId': null,
      'membershipStatus': 'none',
    });
    expect(normal.role, 'user');
    expect(normal.isAdmin, isFalse);
  });

  testWidgets(
    'admin login opens Admin Control Panel, supports stats/search/filters/graph/block/users/restart/logout, and isolates normal users',
    (tester) async {
      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final backend = _FakeAdminBackend();
      final store = MemorySessionStore();

      await tester.pumpWidget(GenealogyApp(api: backend.createApi(store: store)));
      await tester.pumpAndSettle();

      // 1. Log in as Administrator (without rootPersonId/approved tree) via OTP flow.
      await tester.enterText(find.byType(TextField).at(0), 'admin@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      expect(find.text('Verify OTP & Sign in'), findsOneWidget);
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Verify OTP & Sign in'));
      await tester.pumpAndSettle();

      // Opens Admin Control Panel, NOT Vanshavali setup.
      expect(find.text('Admin Control Panel'), findsOneWidget);
      expect(find.text('Vanshavali setup'), findsNothing);

      // 2. Verify all 4 dynamic overview statistics: 2 hierarchies, 62 members, 2 users, 1 blocked.
      expect(find.text('Family Hierarchies'), findsOneWidget);
      expect(find.text('Total Tree Members'), findsOneWidget);
      expect(find.text('Registered Users'), findsOneWidget);
      expect(find.text('Blocked Items'), findsOneWidget);
      expect(find.text('62'), findsOneWidget);
      expect(find.text('2'), findsNWidgets(2));
      expect(find.text('1'), findsOneWidget);

      // 3. Search hierarchies by kul/gotra/village.
      expect(find.text('Kumbhare Family'), findsOneWidget);
      expect(find.text('Agarwal Family'), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, 'Angiras');
      await tester.pumpAndSettle();
      expect(find.text('Agarwal Family'), findsOneWidget);
      expect(find.text('Kumbhare Family'), findsNothing);
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();

      // 4. Filter All / Active / Blocked.
      await tester.tap(find.widgetWithText(ChoiceChip, 'Blocked'));
      await tester.pumpAndSettle();
      expect(find.text('Agarwal Family'), findsOneWidget);
      expect(find.text('Kumbhare Family'), findsNothing);
      await tester.tap(find.widgetWithText(ChoiceChip, 'Active'));
      await tester.pumpAndSettle();
      expect(find.text('Kumbhare Family'), findsOneWidget);
      expect(find.text('Agarwal Family'), findsNothing);
      await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
      await tester.pumpAndSettle();

      // 5. Unblock blocked hierarchy with confirmation dialog.
      await tester.drag(find.byType(ListView), const Offset(0, -250));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unblock Hierarchy'));
      await tester.pumpAndSettle();
      expect(find.text('Unblock Hierarchy'), findsWidgets);
      await tester.tap(find.text('Unblock').last);
      await tester.pumpAndSettle();
      expect(find.text('Block Hierarchy'), findsNWidgets(2));

      // 6. Open View Graph for Kumbhare Family.
      await tester.tap(find.text('View Graph').first);
      await tester.pumpAndSettle();
      expect(find.text('Ramesh Kumbhare'), findsOneWidget);
      expect(find.text('Sunita Kumbhare'), findsOneWidget);
      expect(find.text('Gaurav Kumbhare'), findsOneWidget);
      expect(find.text('YOU'), findsNothing);
      expect(find.byTooltip('Zoom in'), findsOneWidget);
      expect(find.text('View & Tools'), findsOneWidget);

      // Tap member on graph to inspect details & relationships.
      await tester.tap(find.text('Gaurav Kumbhare'));
      await tester.pumpAndSettle();
      expect(find.text('Relationships'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // Return from graph screen.
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.text('Admin Control Panel'), findsOneWidget);

      // 7. Switch to All Users tab and test Password tools & Block User.
      await tester.tap(find.text('All Users (2)'));
      await tester.pumpAndSettle();
      expect(find.text('admin@example.com'), findsOneWidget);
      expect(find.text('gauravk@example.com'), findsOneWidget);
      // Only 1 Block button (for normal user; admin cannot be blocked).
      expect(find.text('Block'), findsOneWidget);

      // Block normal user.
      await tester.tap(find.text('Block'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Block').last);
      await tester.pumpAndSettle();
      expect(find.text('Unblock'), findsOneWidget);

      // Let the floating SnackBar dismiss before tapping the card button below it.
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Test password check & set dialog.
      await tester.ensureVisible(find.text('Password').last);
      await tester.tap(find.text('Password').last);
      await tester.pumpAndSettle();
      expect(find.text('User Password Tools'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextField, 'Enter password to verify'),
        'secret123',
      );
      await tester.tap(find.text('Check'));
      await tester.pumpAndSettle();
      expect(find.text('Password matches.'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      // 8. Refresh dashboard.
      await tester.tap(find.byTooltip('Refresh'));
      await tester.pumpAndSettle();
      expect(find.text('Admin Control Panel'), findsOneWidget);

      // 9. App restart with valid admin session restores Admin Control Panel.
      await tester.pumpWidget(
        GenealogyApp(
          key: const ValueKey('restarted-admin-app'),
          api: backend.createApi(store: store),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Admin Control Panel'), findsOneWidget);
      expect(find.text('Vanshavali setup'), findsNothing);

      // 10. Sign out and verify normal user login goes to Vanshavali setup (not Admin).
      await tester.tap(find.text('Sign Out'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sign Out').last);
      await tester.pumpAndSettle();
      expect(find.text('Continue & Send OTP'), findsOneWidget);

      await tester.enterText(find.byType(TextField).at(0), 'newuser@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Verify OTP & Sign in'));
      await tester.pumpAndSettle();
      expect(find.text('Vanshavali setup'), findsOneWidget);
      expect(find.text('Admin Control Panel'), findsNothing);

      // Normal user with approved tree goes to HomeScreen, not Admin Control Panel.
      await tester.tap(find.text('Sign Out'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).at(0), 'gauravk@example.com');
      await tester.enterText(find.byType(TextField).at(1), 'secret123');
      await tester.tap(find.text('Continue & Send OTP'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '123456');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Verify OTP & Sign in'));
      await tester.pumpAndSettle();
      expect(find.text('AccGenea'), findsOneWidget);
      expect(find.text('Admin Control Panel'), findsNothing);
    },
  );

  testWidgets(
    'non-admin cannot access AdminDashboardScreen or AdminHierarchyGraphScreen directly',
    (tester) async {
      final backend = _FakeAdminBackend()..currentRole = 'user_with_tree';
      final api = backend.createApi(store: MemorySessionStore('user-token'));
      final auth = AuthController(api, AuthRepository(api));
      await auth.restore();
      expect(auth.user?.isAdmin, isFalse);

      final beforeAdminCalls = backend.adminRequestsSeen;
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(api)),
            ChangeNotifierProvider.value(value: auth),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminDashboardScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Administrator privileges are required.'),
        findsOneWidget,
      );
      expect(backend.adminRequestsSeen, equals(beforeAdminCalls));

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(api)),
            ChangeNotifierProvider.value(value: auth),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminHierarchyGraphScreen(hierarchyId: 'h1'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('Administrator privileges are required to view this page.'),
        findsOneWidget,
      );
      expect(backend.adminRequestsSeen, equals(beforeAdminCalls));
    },
  );

  test(
    'resolveMissingGenerations infers BFS generations and wraps unlinked rows',
    () {
      const link = ParentLink.new;
      final raw = [
        // Missing generation on all connected members (like raw DB docs).
        const Person(id: 'gp1', name: 'GP 1', spouses: ['gp2']),
        const Person(id: 'gp2', name: 'GP 2', spouses: ['gp1']),
        Person(
          id: 'p1',
          name: 'Parent 1',
          spouses: const ['p2'],
          parents: [link(personId: 'gp1', type: ParentType.biological)],
        ),
        const Person(id: 'p2', name: 'Parent 2', spouses: ['p1']),
        Person(
          id: 'c1',
          name: 'Child 1',
          parents: [
            link(personId: 'p1', type: ParentType.biological),
            link(personId: 'p2', type: ParentType.biological),
          ],
        ),
        // Truly unlinked members (6 of them) wrap into rows of 4 instead of 1 wide strip.
        for (var i = 1; i <= 6; i++)
          Person(id: 'u$i', name: 'Unlinked $i'),
      ];

      final resolved = resolveMissingGenerations(raw);
      final byId = {for (final p in resolved) p.id: p};
      expect(byId['gp1']!.generation, 1);
      expect(byId['gp2']!.generation, 1);
      expect(byId['p1']!.generation, 2);
      expect(byId['p2']!.generation, 2);
      expect(byId['c1']!.generation, 3);
      expect(byId['u1']!.generation, isNull);

      final layout = layoutTreeForMode(resolved, TreeLayoutMode.classic);
      // Unlinked row 1 has 4 cards; unlinked row 2 has 2 cards -> width <= 4 cards wide.
      final singleUnlinkedMaxW = 4 * nodeSize.width + 3 * 32.0;
      expect(layout.size.width, lessThanOrEqualTo(singleUnlinkedMaxW + 40));
      expect(layout.rows.where((r) => r.generation == null), hasLength(2));
      expect(
        layout.rows.where((r) => r.generation == null && r.showBanner),
        hasLength(1),
      );
    },
  );

  testWidgets(
    'AdminHierarchyGraphScreen opens large 41-member multi-spouse tree at readable scale, supports Fit All, all 4 layouts, filters, rotation, and member inspection',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      // Build a 41-member, 5-generation family with multi-spouse hub & unlinked members,
      // deliberately omitting `generation` on connected nodes to verify inference too.
      final people41 = <Map<String, Object?>>[
        {
          'id': 'g1_a',
          'name': 'Shantaram Kumbhare',
          'gender': 'male',
          'birthplace': 'Umbarkhede',
          'dateOfBirth': '1930-01-01',
          'parents': const [],
          'spouses': const ['g1_b', 'g1_c'],
        },
        {
          'id': 'g1_b',
          'name': 'Kamal Kumbhare',
          'gender': 'female',
          'parents': const [],
          'spouses': const ['g1_a'],
        },
        {
          'id': 'g1_c',
          'name': 'Saraswati Kumbhare',
          'gender': 'female',
          'parents': const [],
          'spouses': const ['g1_a'],
        },
      ];
      // Gen 2: 6 children (some with spouses).
      for (var i = 1; i <= 6; i++) {
        final pid = 'g2_$i';
        final sid = 'g2_s$i';
        people41.add({
          'id': pid,
          'name': 'Branch $i Elder',
          'gender': 'male',
          'parents': [
            {'personId': 'g1_a', 'type': 'biological'},
            {'personId': i <= 4 ? 'g1_b' : 'g1_c', 'type': 'biological'},
          ],
          'spouses': i <= 4 ? [sid] : const [],
        });
        if (i <= 4) {
          people41.add({
            'id': sid,
            'name': 'Spouse $i Elder',
            'gender': 'female',
            'parents': const [],
            'spouses': [pid],
          });
        }
      }
      // Gen 3: 16 children across branches.
      for (var i = 1; i <= 16; i++) {
        final parentIdx = ((i - 1) % 6) + 1;
        people41.add({
          'id': 'g3_$i',
          'name': 'Member G3-$i',
          'gender': i.isEven ? 'female' : 'male',
          'parents': [
            {'personId': 'g2_$parentIdx', 'type': 'biological'},
          ],
          'spouses': const [],
        });
      }
      // Gen 4: 10 children.
      for (var i = 1; i <= 10; i++) {
        people41.add({
          'id': 'g4_$i',
          'name': 'Member G4-$i',
          'gender': 'male',
          'parents': [
            {'personId': 'g3_$i', 'type': 'biological'},
          ],
          'spouses': const [],
        });
      }
      // 2 unlinked members (missing parent records).
      people41.add({
        'id': 'u_1',
        'name': 'Unlinked Relative A',
        'gender': 'male',
        'parents': const [],
        'spouses': const [],
      });
      people41.add({
        'id': 'u_2',
        'name': 'Unlinked Relative B',
        'gender': 'female',
        'parents': const [],
        'spouses': const [],
      });
      expect(people41, hasLength(41));

      final api = ApiClient(
        sessionStore: MemorySessionStore('admin-jwt'),
        httpClient: MockClient((req) async {
          if (req.url.path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-admin',
                  'email': 'admin@example.com',
                  'role': 'admin',
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                },
              }),
              200,
            );
          }
          if (req.url.path == '/api/admin/hierarchies/h41/graph') {
            return http.Response(
              jsonEncode({
                'tree': {
                  'id': 'h41',
                  'name': 'Kumbhare Family',
                  'kul': 'Kumbhare',
                  'gotra': 'Khalap',
                  'district': 'Jalgaon',
                  'taluka': 'Chalisgaon',
                  'nativeVillage': 'Umbarkhede',
                  'memberCount': 41,
                  'generationCount': 4,
                  'userCount': 3,
                  'isBlocked': false,
                },
                'people': people41,
              }),
              200,
            );
          }
          return http.Response(jsonEncode(const {}), 200);
        }),
      );

      final auth = AuthController(api, AuthRepository(api));
      await auth.restore();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(api)),
            ChangeNotifierProvider.value(value: auth),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminHierarchyGraphScreen(hierarchyId: 'h41'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Header shows family name and 41 members.
      expect(find.text('Kumbhare Family'), findsOneWidget);
      expect(find.text('41 members · Active'), findsOneWidget);

      // Initial scale is readable (>= 48%) rather than a tiny 14-22% strip.
      final initialPctText = tester
          .widgetList<Text>(find.textContaining('%'))
          .first
          .data!;
      final initialPct = int.parse(initialPctText.replaceAll('%', ''));
      expect(initialPct, greaterThanOrEqualTo(48));

      // Root generation cards are visible and readable right away.
      expect(find.text('Shantaram Kumbhare'), findsOneWidget);

      // Fit All scales down to fit the full 41-member hierarchy cleanly.
      await tester.tap(find.text('View & Tools'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fit All'));
      await tester.pumpAndSettle();
      final fittedPctText = tester
          .widgetList<Text>(find.textContaining('%'))
          .first
          .data!;
      final fittedPct = int.parse(fittedPctText.replaceAll('%', ''));
      expect(fittedPct, lessThan(initialPct));
      expect(fittedPct, greaterThanOrEqualTo(42));

      // Zoom In increases scale.
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pumpAndSettle();
      final zoomedInPctText = tester
          .widgetList<Text>(find.textContaining('%'))
          .first
          .data!;
      expect(
        int.parse(zoomedInPctText.replaceAll('%', '')),
        greaterThan(fittedPct),
      );

      // Generation dropdown works even when backend omitted `generation` field.
      await tester.tap(find.text('All Generations'));
      await tester.pumpAndSettle();
      expect(find.text('Generation 1'), findsOneWidget);
      expect(find.text('Generation 2'), findsOneWidget);
      expect(find.text('Generation 3'), findsOneWidget);
      expect(find.text('Generation 4'), findsOneWidget);
      await tester.tap(find.text('Generation 1').last);
      await tester.pumpAndSettle();
      expect(find.text('Shantaram Kumbhare'), findsOneWidget);
      await tester.tap(find.text('Generation 1'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('All Generations').last);
      await tester.pumpAndSettle();

      // Tapping a person opens profile & relationships.
      await tester.tap(find.text('Shantaram Kumbhare'));
      await tester.pumpAndSettle();
      expect(find.text('Relationships'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // All 5 layouts render cleanly on 41-member tree.
      for (final layoutTitle in [
        'Horizontal Family Tree',
        'Radial Family Tree',
        'Compact Hierarchy',
        'Generation Card Tree',
        'Classic Family Tree',
      ]) {
        await tester.tap(find.text('View & Tools'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Layout'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(layoutTitle));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Apply'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }

      // Device rotation to landscape stays clean without overflow.
      tester.view.physicalSize = const Size(844, 390);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'AdminDashboardScreen summary cards render without truncation or overflow across screen sizes and large text scale',
    (tester) async {
      final backend = _FakeAdminBackend();
      final api = backend.createApi(store: MemorySessionStore('admin-jwt'));
      final auth = AuthController(api, AuthRepository(api));
      await auth.restore();

      final cases = [
        (name: 'small phone', size: const Size(320, 640), scale: 1.0),
        (name: 'standard phone', size: const Size(390, 844), scale: 1.0),
        (name: 'phone large text', size: const Size(360, 780), scale: 1.6),
        (name: 'tablet', size: const Size(800, 1024), scale: 1.15),
      ];

      for (final c in cases) {
        tester.view.physicalSize = c.size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(
              size: c.size,
              textScaler: TextScaler.linear(c.scale),
            ),
            child: MultiProvider(
              providers: [
                Provider.value(value: AdminRepository(api)),
                ChangeNotifierProvider.value(value: auth),
              ],
              child: const MaterialApp(
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                home: AdminDashboardScreen(),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull, reason: 'Case: ${c.name}');
        for (final label in [
          'Family Hierarchies',
          'Total Tree Members',
          'Registered Users',
          'Blocked Items',
        ]) {
          final finder = find.text(label);
          expect(finder, findsOneWidget, reason: '${c.name} missing $label');
          final textWidget = tester.widget<Text>(finder);
          expect(
            textWidget.overflow,
            isNot(TextOverflow.ellipsis),
            reason: '${c.name} should not truncate $label',
          );
          expect(
            textWidget.maxLines,
            isNull,
            reason: '${c.name} should allow wrapping on $label',
          );
        }

        expect(find.bySemanticsLabel('Family Hierarchies: 2'), findsOneWidget);
        expect(find.bySemanticsLabel('Total Tree Members: 62'), findsOneWidget);
        expect(find.bySemanticsLabel('Registered Users: 2'), findsOneWidget);
        expect(find.bySemanticsLabel('Blocked Items: 1'), findsOneWidget);
      }
    },
  );

  testWidgets(
    'Admin View Graph supports Generation Card Tree, enforces ID-based YOU badge, and persists admin scope separately',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final layoutController = TreeLayoutController();
      await layoutController.restore();

      final backend = _FakeAdminBackend();
      final api = backend.createApi(store: MemorySessionStore('admin-jwt'));
      final auth = AuthController(api, AuthRepository(api));
      await auth.restore();

      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(api)),
            ChangeNotifierProvider.value(value: auth),
            ChangeNotifierProvider.value(value: layoutController),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminHierarchyGraphScreen(hierarchyId: 'h1'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Open Layout selector and choose Generation Card Tree.
      await tester.tap(find.text('View & Tools'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Layout'));
      await tester.pumpAndSettle();
      expect(find.text('Generation Card Tree'), findsOneWidget);
      expect(
        find.text('Clear, card-based tree with generation-wise members.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Generation Card Tree'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      // Scoped persistence: admin changed without clobbering user preference.
      expect(
        layoutController.modeFor(TreeLayoutScope.admin),
        TreeLayoutMode.generationCard,
      );
      expect(
        layoutController.modeFor(TreeLayoutScope.user),
        TreeLayoutMode.classic,
      );

      // Admin account has null rootPersonId, so YOU must NOT appear.
      expect(find.text('YOU'), findsNothing);
      expect(find.text('Ramesh Kumbhare'), findsOneWidget);
      expect(find.text('Sunita Kumbhare'), findsOneWidget);
      expect(find.text('Gaurav Kumbhare'), findsOneWidget);

      // Controls work in Admin Generation Card Tree.
      await tester.tap(find.text('View & Tools'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Fit All'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ramesh Kumbhare'));
      await tester.pumpAndSettle();
      expect(find.text('Relationships'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // When user scope is updated to Radial and restored cleanly, both scopes remain distinct.
      await layoutController.setMode(
        TreeLayoutMode.radial,
        scope: TreeLayoutScope.user,
      );
      final restored = TreeLayoutController();
      await restored.restore();
      expect(restored.modeFor(TreeLayoutScope.user), TreeLayoutMode.radial);
      expect(
        restored.modeFor(TreeLayoutScope.admin),
        TreeLayoutMode.generationCard,
      );
    },
  );

  testWidgets(
    'All four Admin Dashboard summary cards navigate to their management views, support back navigation, and update dynamic counts',
    (tester) async {
      final backend = _FakeAdminBackend();
      final api = backend.createApi(store: MemorySessionStore('admin-jwt'));
      final auth = AuthController(api, AuthRepository(api));
      await auth.restore();

      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(api)),
            ChangeNotifierProvider.value(value: auth),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminDashboardScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Tap Registered Users card -> switches to All Users tab & shows all users.
      await tester.tap(find.bySemanticsLabel('Registered Users: 2'));
      await tester.pumpAndSettle();
      expect(find.text('Search by name, email, WhatsApp, or family...'), findsOneWidget);
      expect(find.text('Gaurav Kumbhare'), findsOneWidget);

      // Tap a user card to inspect details.
      await tester.tap(find.text('Gaurav Kumbhare'));
      await tester.pumpAndSettle();
      expect(find.text('Account Details'), findsOneWidget);
      expect(find.text('Password Tools'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      // 2. Tap Family Hierarchies card -> switches back to Hierarchies tab with All filter.
      await tester.tap(find.bySemanticsLabel('Family Hierarchies: 2'));
      await tester.pumpAndSettle();
      expect(find.text('Search family, kul, gotra, village...'), findsOneWidget);
      expect(find.text('Kumbhare Family'), findsOneWidget);
      expect(find.text('Agarwal Family'), findsOneWidget);

      // 3. Tap Total Tree Members card -> opens dedicated screen combining both hierarchies.
      await tester.ensureVisible(find.bySemanticsLabel('Total Tree Members: 62'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Total Tree Members: 62'));
      await tester.pumpAndSettle();
      expect(find.text('Total Tree Members'), findsOneWidget);
      expect(find.text('4 members across 2 hierarchies'), findsOneWidget);
      expect(find.text('Ramesh Kumbhare'), findsOneWidget);
      expect(find.text('Pooja Agarwal'), findsOneWidget);

      // Search & hierarchy filter work across all loaded members.
      await tester.enterText(find.byType(TextField), 'Pooja');
      await tester.pumpAndSettle();
      expect(find.text('Pooja Agarwal'), findsOneWidget);
      expect(find.text('Ramesh Kumbhare'), findsNothing);
      await tester.tap(find.text('Pooja Agarwal'));
      await tester.pumpAndSettle();
      expect(find.text('View Hierarchy Graph'), findsOneWidget);
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Clear Filters'));
      await tester.pumpAndSettle();
      expect(find.text('Ramesh Kumbhare'), findsOneWidget);

      // Back button returns cleanly to AdminDashboardScreen.
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Admin Control Panel'), findsOneWidget);

      // 4. Tap Blocked Items card -> shows blocked hierarchy, allows unblock with confirmation & updates count.
      await tester.ensureVisible(find.bySemanticsLabel('Blocked Items: 1'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel('Blocked Items: 1'));
      await tester.pumpAndSettle();
      expect(find.text('Blocked Items'), findsOneWidget);
      expect(find.text('Family Hierarchy'), findsOneWidget);
      expect(find.text('Agarwal Family'), findsOneWidget);

      await tester.tap(find.text('Unblock Hierarchy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Unblock'));
      await tester.pumpAndSettle();

      // Empty state shown after unblocking all items.
      expect(find.text('No blocked items found'), findsOneWidget);

      // Returning via Back updates Blocked Items count to 0 on dashboard.
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel('Blocked Items: 0'), findsOneWidget);
    },
  );

  testWidgets(
    'AdminTotalMembersScreen deduplicates members across hierarchies, paginates large sets, and enforces admin route guard',
    (tester) async {
      final largePeople = [
        for (var i = 1; i <= 35; i++)
          {
            'id': 'p-$i',
            'name': 'Member $i',
            'gender': i.isEven ? 'female' : 'male',
            'birthplace': 'Nashik',
            'parents': i > 1 ? [{'personId': 'p-1', 'type': 'biological'}] : const [],
            'spouses': const [],
            // Omit explicit generation to verify inference works here too.
          },
      ];
      final h1 = {
        'id': 'h1',
        'name': 'Branch A',
        'kul': 'Kumbhare',
        'memberCount': 35,
        'generationCount': 2,
        'userCount': 1,
        'isBlocked': false,
      };
      final h2 = {
        'id': 'h2',
        'name': 'Branch B',
        'kul': 'Patil',
        'memberCount': 2,
        'generationCount': 1,
        'userCount': 1,
        'isBlocked': false,
      };

      final adminApi = ApiClient(
        sessionStore: MemorySessionStore('admin-jwt'),
        httpClient: MockClient((req) async {
          if (req.url.path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-admin',
                  'email': 'admin@example.com',
                  'role': 'admin',
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                },
              }),
              200,
            );
          }
          if (req.url.path == '/api/admin/hierarchies') {
            return http.Response(
              jsonEncode({'hierarchies': [h1, h2]}),
              200,
            );
          }
          if (req.url.path == '/api/admin/hierarchies/h1/graph') {
            return http.Response(
              jsonEncode({'tree': h1, 'people': largePeople}),
              200,
            );
          }
          if (req.url.path == '/api/admin/hierarchies/h2/graph') {
            return http.Response(
              jsonEncode({
                'tree': h2,
                'people': [
                  // Overlapping p-1 should be deduplicated; p-unique stays.
                  largePeople.first,
                  {
                    'id': 'p-unique',
                    'name': 'Unique Patil',
                    'gender': 'male',
                    'birthplace': 'Pune',
                    'parents': const [],
                    'spouses': const [],
                    'generation': 1,
                  },
                ],
              }),
              200,
            );
          }
          return http.Response(jsonEncode(const {}), 200);
        }),
      );

      final adminAuth = AuthController(adminApi, AuthRepository(adminApi));
      await adminAuth.restore();

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(adminApi)),
            ChangeNotifierProvider.value(value: adminAuth),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminTotalMembersScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 35 + 1 unique = 36 members (p-1 not duplicated).
      expect(find.text('36 members across 2 hierarchies'), findsOneWidget);
      // Initial page size is 30 -> Unique Patil (item #36) is loaded only upon scrolling.
      expect(find.text('Unique Patil'), findsNothing);
      await tester.scrollUntilVisible(
        find.text('Unique Patil'),
        350,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('Unique Patil'), findsOneWidget);

      // Non-admin route guard check on both new screens.
      final userBackend = _FakeAdminBackend()..currentRole = 'user_with_tree';
      final userApi = userBackend.createApi(store: MemorySessionStore('user-jwt'));
      final userAuth = AuthController(userApi, AuthRepository(userApi));
      await userAuth.restore();

      for (final screen in const [
        AdminTotalMembersScreen(),
        AdminBlockedItemsScreen(),
      ]) {
        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider.value(value: AdminRepository(userApi)),
              ChangeNotifierProvider.value(value: userAuth),
            ],
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: screen,
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Access Denied'), findsOneWidget);
        expect(
          find.text('Administrator privileges are required to view this page.'),
          findsOneWidget,
        );
      }
    },
  );

  testWidgets(
    'AdminTotalMembersScreen supports Alive/Deceased filtering and AdminMemberDetailsSheet displays Age at death and Last Known Address',
    (tester) async {
      final api = ApiClient(
        sessionStore: MemorySessionStore('admin-jwt'),
        httpClient: MockClient((req) async {
          if (req.url.path == '/api/auth/me') {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u-admin',
                  'email': 'admin@example.com',
                  'role': 'admin',
                  'treeId': null,
                  'rootPersonId': null,
                  'membershipStatus': 'none',
                },
              }),
              200,
            );
          }
          if (req.url.path == '/api/admin/hierarchies') {
            return http.Response(
              jsonEncode({
                'hierarchies': [
                  {
                    'id': 'h1',
                    'name': 'Kumbhare Family',
                    'kul': 'Kumbhare',
                    'gotra': 'Khalap',
                    'district': 'Nashik',
                    'taluka': 'Nashik',
                    'nativeVillage': 'Nashik',
                    'memberCount': 2,
                    'generationCount': 2,
                    'userCount': 1,
                    'isBlocked': false,
                  },
                ],
              }),
              200,
            );
          }
          if (req.url.path == '/api/admin/hierarchies/h1/graph') {
            return http.Response(
              jsonEncode({
                'tree': {
                  'id': 'h1',
                  'name': 'Kumbhare Family',
                  'kul': 'Kumbhare',
                  'gotra': 'Khalap',
                  'district': 'Nashik',
                  'taluka': 'Nashik',
                  'nativeVillage': 'Nashik',
                  'memberCount': 2,
                  'generationCount': 2,
                  'userCount': 1,
                  'isBlocked': false,
                },
                'people': [
                  {
                    'id': 'adm_dead',
                    'name': 'Kamal Kumbhare',
                    'gender': 'female',
                    'dateOfBirth': '1944-05-10',
                    'deathDate': '2018-03-01',
                    'isAlive': false,
                    'birthplace': 'Nashik',
                    'currentAddress': 'Ancestral Home, Nashik',
                    'generation': 1,
                    'parents': const [],
                    'spouses': const [],
                  },
                  {
                    'id': 'adm_alive',
                    'name': 'Shantaram Kumbhare',
                    'gender': 'male',
                    'dateOfBirth': '1950-03-15',
                    'isAlive': true,
                    'birthplace': 'Sinnar',
                    'currentAddress': 'College Road, Nashik',
                    'generation': 2,
                    'parents': [
                      {'personId': 'adm_dead', 'type': 'biological'},
                    ],
                    'spouses': const [],
                  },
                ],
              }),
              200,
            );
          }
          return http.Response(jsonEncode(const {}), 200);
        }),
      );

      final auth = AuthController(api, AuthRepository(api));
      await auth.restore();

      tester.view.physicalSize = const Size(412, 892);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider.value(value: AdminRepository(api)),
            ChangeNotifierProvider.value(value: auth),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AdminTotalMembersScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('All (2)'), findsOneWidget);
      expect(find.text('Alive (1)'), findsOneWidget);
      expect(find.text('Deceased (1)'), findsOneWidget);

      await tester.tap(find.text('Deceased (1)'));
      await tester.pumpAndSettle();
      expect(find.text('Kamal Kumbhare'), findsOneWidget);
      expect(find.text('Shantaram Kumbhare'), findsNothing);

      await tester.tap(find.text('Kamal Kumbhare'));
      await tester.pumpAndSettle();
      expect(find.text('Life Status'), findsOneWidget);
      expect(find.text('Age at death'), findsOneWidget);
      expect(find.text('73 Years'), findsOneWidget);
      expect(find.text('Last Known Address'), findsOneWidget);
      expect(find.text('Ancestral Home, Nashik'), findsOneWidget);
    },
  );
}
