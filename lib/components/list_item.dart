import 'dart:async';
import 'dart:developer' as developer;

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toku_app/models/item.dart';

class ListItem extends StatelessWidget {
  const ListItem({
    super.key,
    required this.number,
    required this.color,
    required this.itemType,
  });

  final Item number;
  final Color color;
  final String itemType;

  @override
  Widget build(BuildContext context) => _VocabularyRow(
        item: number,
        color: color,
        itemType: itemType,
      );
}

class PhraseItem extends StatelessWidget {
  const PhraseItem({
    super.key,
    required this.phrase,
    required this.color,
    required this.itemType,
  });

  final Item phrase;
  final Color color;
  final String itemType;

  @override
  Widget build(BuildContext context) => _VocabularyRow(
        item: phrase,
        color: color,
        itemType: itemType,
      );
}

class _VocabularyRow extends StatelessWidget {
  const _VocabularyRow({
    required this.item,
    required this.color,
    required this.itemType,
  });

  final Item item;
  final Color color;
  final String itemType;

  @override
  Widget build(BuildContext context) {
    final image = item.image;
    return Container(
      color: color,
      constraints: const BoxConstraints(minHeight: 100),
      child: Row(
        children: [
          if (image != null)
            Container(
              color: const Color(0xffFFF6DC),
              child: Image.asset(image, width: 100, height: 100),
            ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: image == null ? 8 : 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(item.jpName,
                      style:
                          const TextStyle(fontSize: 18, color: Colors.white)),
                  Text(item.enName,
                      style:
                          const TextStyle(fontSize: 18, color: Colors.white)),
                ],
              ),
            ),
          ),
          PlaybackButton(assetPath: 'sounds/$itemType/${item.sound}'),
        ],
      ),
    );
  }
}

class PlaybackButton extends StatefulWidget {
  const PlaybackButton({super.key, required this.assetPath, this.playAsset});

  final String assetPath;
  final Future<void> Function(String)? playAsset;

  @override
  State<PlaybackButton> createState() => _PlaybackButtonState();
}

class _PlaybackButtonState extends State<PlaybackButton> {
  AudioPlayer? _player;
  bool _starting = false;

  Future<void> _play() async {
    setState(() => _starting = true);
    try {
      final playAsset = widget.playAsset;
      if (playAsset != null) {
        await playAsset(widget.assetPath);
      } else {
        final player = _player ??= AudioPlayer();
        await player.play(AssetSource(widget.assetPath));
      }
    } catch (error, stackTrace) {
      developer.log('Could not start pronunciation playback',
          name: 'toku.audio', error: error, stackTrace: stackTrace);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(const SnackBar(
            content: Text('Could not play the audio. Tap play to try again.'),
          ));
      }
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  @override
  void dispose() {
    final player = _player;
    if (player != null) unawaited(player.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IconButton(
        onPressed: _starting ? null : _play,
        tooltip: 'Play pronunciation',
        icon: const Icon(Icons.play_arrow_rounded, color: Colors.white),
      );
}
