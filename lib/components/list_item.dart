import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toku_app/models/item.dart';

class ListItem extends StatefulWidget {
  const ListItem(
      {Key? key,
        required this.number,
        required this.color,
        required this.itemType})
      : super(key: key);

  final Item number;
  final Color color;
  final String itemType;

  @override
  State<ListItem> createState() => _ListItemState();
}

class _ListItemState extends State<ListItem> {
  // One player for the row's lifetime: audioplayers 6 has no AudioCache, and a
  // fresh AudioPlayer per tap would leak a native player every time.
  final AudioPlayer _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Item number = widget.number;
    final Color color = widget.color;
    final String itemType = widget.itemType;
    return Container(
      color: color,
      height: 100,
      child: Row(
        children: [
          Container(
            color: const Color(0xffFFF6DC),
            child: Image.asset(number.image!),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  number.jpName,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
                Text(
                  number.enName,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ],
            ),
          ),
          const Spacer(
            flex: 1,
          ),
          IconButton(
              onPressed: () async {
                try {
                  await _player
                      .play(AssetSource('sounds/$itemType/${number.sound}'));
                } catch (ex) {
                  debugPrint('$ex');
                }
              },
              icon: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
              )),
        ],
      ),
    );
  }
}

class PhraseItem extends StatefulWidget {
  const PhraseItem(
      {Key? key,
        required this.phrase,
        required this.color,
        required this.itemType})
      : super(key: key);
  final Item phrase;
  final Color color;
  final String itemType;

  @override
  State<PhraseItem> createState() => _PhraseItemState();
}

class _PhraseItemState extends State<PhraseItem> {
  final AudioPlayer _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Item phrase = widget.phrase;
    final String itemType = widget.itemType;
    return Container(
      height: 100,
      color: Colors.teal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  phrase.jpName,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
                Text(
                  phrase.enName,
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ],
            ),
          ),
          const Spacer(
            flex: 1,
          ),
          IconButton(
              onPressed: () async {
                try {
                  await _player
                      .play(AssetSource('sounds/$itemType/${phrase.sound}'));
                } catch (ex) {
                  debugPrint('$ex');
                }
              },
              icon: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
              )),
        ],
      ),
    );
  }
}