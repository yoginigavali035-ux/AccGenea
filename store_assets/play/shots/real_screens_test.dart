// Renders the real app screens with a made-up family for the Play listing.
//
//   flutter test store_assets/play/shots/real_screens_test.dart
//
// Writes store_assets/play/shots/raw/*.png (1080 x 2400);
// store_assets/play/src/build.mjs then puts each in a phone.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:genealogy_application/app.dart';
import 'package:genealogy_application/core/api_client.dart';
import 'package:genealogy_application/core/theme.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../test/support/memory_session_store.dart';

const _out = 'store_assets/play/shots/raw';
const _dpr = 2.75;

Map<String, Object?> _p(
  String id,
  String name,
  int generation,
  String gender,
  String born,
  String relation, {
  List<String> parents = const [],
  List<String> spouses = const [],
  String? died,
  String? married,
}) => {
  'id': id,
  'name': name,
  'gender': gender,
  'dateOfBirth': born,
  'deathDate': died,
  'marriageDate': married,
  'birthplace': 'Nashik',
  'currentPlace': generation > 2 ? 'Pune' : 'Nashik',
  'nativeVillage': 'Chandori',
  'kul': 'Kulkarni',
  'gotra': 'Kashyap',
  'notes': '',
  'parents': [
    for (final x in parents) {'personId': x, 'type': 'biological'},
  ],
  'spouses': spouses,
  'canEdit': true,
  'canDelete': id != 'self',
  'level': generation - 3,
  'generation': generation,
  'relationToUser': relation,
  'isSelf': id == 'self',
};

ApiClient _api() {
  final people = [
    _p('gf', 'Vasant Kulkarni', 1, 'male', '1938-04-12', 'grandfather',
        spouses: ['gm'], died: '2011-08-03', married: '1960-05-08'),
    _p('gm', 'Sushila Kulkarni', 1, 'female', '1942-09-25', 'grandmother',
        spouses: ['gf'], married: '1960-05-08'),
    _p('f', 'Prakash Kulkarni', 2, 'male', '1964-01-19', 'father',
        parents: ['gf', 'gm'], spouses: ['m'], married: '1990-02-11'),
    _p('m', 'Meena Kulkarni', 2, 'female', '1968-07-30', 'mother',
        spouses: ['f'], married: '1990-02-11'),
    _p('self', 'Rohan Kulkarni', 3, 'male', '1992-11-05', 'self',
        parents: ['f', 'm'], spouses: ['w'], married: '2018-12-02'),
    _p('w', 'Anjali Kulkarni', 3, 'female', '1994-03-17', 'spouse',
        spouses: ['self'], married: '2018-12-02'),
    _p('s', 'Sneha Kulkarni', 3, 'female', '1996-06-21', 'sister',
        parents: ['f', 'm']),
    _p('d', 'Aarohi Kulkarni', 4, 'female', '2021-10-09', 'daughter',
        parents: ['self', 'w']),
  ];
  final replies = <String, Object>{
    '/api/auth/me': {
      'user': {
        'id': 'u',
        'email': 'rohan@example.com',
        'name': 'Rohan Kulkarni',
        'treeId': 't',
        'rootPersonId': 'self',
        'membershipStatus': 'approved',
      },
    },
    '/api/tree': {
      'treeId': 't',
      'rootPersonId': 'self',
      'tree': {
        'id': 't',
        'name': 'Kulkarni Family',
        'kul': 'Kulkarni',
        'gotra': 'Kashyap',
        'district': 'Nashik',
        'taluka': 'Niphad',
        'nativeVillage': 'Chandori',
      },
      'people': people,
    },
    '/api/people': {'people': people},
    for (final p in people) '/api/people/${p['id']}': {'person': p},
    '/api/join-requests': {
      'requests': [
        for (final (i, name) in ['Nikhil Kulkarni', 'Pooja Deshpande'].indexed)
          {
            'id': 'r$i',
            'personId': null,
            'personName': name,
            'requesterEmail': '${name.split(' ').first.toLowerCase()}@example.com',
            'isTreeJoin': true,
            'createdAt': '2026-12-20T09:00:00.000Z',
          },
      ],
    },
  };
  return ApiClient(
    sessionStore: MemorySessionStore('demo'),
    httpClient: MockClient(
      (r) async => http.Response.bytes(
        utf8.encode(jsonEncode(replies[r.url.path] ?? {'ok': true})),
        200,
      ),
    ),
  );
}

Future<void> _loadFonts() async {
  Future<void> load(String family, String file) async {
    final bytes = File(file).readAsBytesSync();
    await (FontLoader(family)..addFont(Future.value(ByteData.sublistView(bytes))))
        .load();
  }

  // Dart runs from <flutter>/bin/cache/..., where the icon font is too.
  final exe = Platform.resolvedExecutable.replaceAll('\\', '/');
  final cache = exe.substring(0, exe.indexOf('/bin/cache/') + 11);
  await load(
    'MaterialIcons',
    '${cache}artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
  await load('PlusJakartaSans', 'assets/fonts/PlusJakartaSans.ttf');
  await load('Fraunces', 'assets/fonts/Fraunces.ttf');
  // Indian scripts on the language screen; Android has its own fonts for them.
  for (final f in Brand.fontFallbacks) {
    await load(f, 'C:/Windows/Fonts/Nirmala.ttc');
  }
}

void main() {
  final screens = <String, Future<void> Function(WidgetTester, _Go)>{
    'tree': (t, go) => go(find.text('Fit All')),
    'member': (t, go) => go(find.textContaining('Prakash').first),
    'add-relative': (t, go) => go(find.text('Add Relative')),
    'vanshavali': (t, go) async {
      await go(find.text('Vanshavali').last);
      await go(find.text('Generation 2 (2)'));
    },
    'pdf': (t, go) async {
      await go(find.text('Vanshavali').last);
      await t.ensureVisible(find.text('Print Options'));
      await t.pumpAndSettle();
      await go(find.text('Print Options'));
      expect(find.text('Select Print Option'), findsOneWidget);
      await t.ensureVisible(find.text('Preview & Print'));
      await t.pumpAndSettle();
    },
    'list': (t, go) => go(find.text('List').last),
    'language': (t, go) async {
      await go(find.byTooltip('Account and options'));
      await go(find.text('Language'));
    },
    'requests': (t, go) => go(find.byTooltip('Join requests')),
  };

  for (final MapEntry(key: name, value: open) in screens.entries) {
    testWidgets(name, (tester) async {
      SharedPreferences.setMockInitialValues({});
      debugDisableShadows = false;
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = _dpr;
      // Room for the status bar that build.mjs draws.
      tester.view.padding = const FakeViewPadding(top: 40 * _dpr);
      addTearDown(tester.view.reset);
      await tester.runAsync(_loadFonts);

      Future<void> settle() async {
        for (var i = 0; i < 12; i++) {
          // Real time, so that pictures get decoded.
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 40)),
          );
          await tester.pump(const Duration(milliseconds: 100));
        }
      }

      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(key: key, child: GenealogyApp(api: _api())),
      );
      await settle();
      await settle();
      await open(tester, (finder) async {
        await tester.tap(finder);
        await settle();
      });
      await tester.runAsync(() async {
        final box =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await box.toImage(pixelRatio: _dpr);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$_out/$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(png!.buffer.asUint8List());
      });
      debugDisableShadows = true;
    });
  }
}

typedef _Go = Future<void> Function(Finder finder);
