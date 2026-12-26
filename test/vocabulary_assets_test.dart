import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:toku_app/models/item.dart';
import 'package:toku_app/screens/colors_page.dart';
import 'package:toku_app/screens/family_members_page.dart';
import 'package:toku_app/screens/numbers_page.dart';
import 'package:toku_app/screens/phrases_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every vocabulary entry has its bundled sound and image', () async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final assets = manifest.listAssets().toSet();
    final categories = <String, List<Item>>{
      'colors': const ColorsPage().colors,
      'family_members': const FamilyMembersPage().familyMembers,
      'numbers': const NumbersPage().numbers,
      'phrases': const PhrasesPage().phrases,
    };
    for (final entry in categories.entries) {
      for (final item in entry.value) {
        final sound = 'assets/sounds/${entry.key}/${item.sound}';
        expect(assets, contains(sound),
            reason: 'Missing sound for ${item.enName}');
        final image = item.image;
        if (image != null) {
          expect(assets, contains(image),
              reason: 'Missing image for ${item.enName}');
        }
      }
    }
  });
}
