import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toku_app/components/list_item.dart';

void main() {
  testWidgets('failed playback tells the learner and allows retry',
      (tester) async {
    const asset = 'sounds/numbers/number_one_sound.mp3';
    final requests = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: PlaybackButton(
          assetPath: asset,
          playAsset: (path) async {
            requests.add(path);
            if (requests.length == 1) throw StateError('Audio unavailable');
          },
        ),
      ),
    ));
    final play = find.byTooltip('Play pronunciation');
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(find.text('Could not play the audio. Tap play to try again.'),
        findsOneWidget);
    await tester.tap(play);
    await tester.pumpAndSettle();
    expect(requests, [asset, asset]);
    expect(tester.takeException(), isNull);
  });
}
