import 'package:material_ui/material_ui.dart';
import 'package:toku_app/components/category.dart';
import 'package:toku_app/screens/colors_page.dart';
import 'package:toku_app/screens/family_members_page.dart';
import 'package:toku_app/screens/numbers_page.dart';
import 'package:toku_app/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        shadowColor: Colors.white,
        title: const Text(
          'Toku App',
          style: TextStyle(
              color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xff1b1866),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: SizedBox(
                  width: 300,
                  height: 200,
                  child: Image.asset('assets/images/colors/study.png')),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Category(
                  text: 'Numbers',
                  color: const Color(0xffEF9235),
                  iconImage: 'assets/icons/icon_numbers.png',
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (BuildContext context) {
                      return const NumbersPage();
                    }));
                  },
                ),
                Category(
                    text: 'Family Members',
                    color: Colors.green,
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                        return const FamilyMembersPage();
                      }));
                    },
                    iconImage: 'assets/icons/icon_family.png'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Category(
                    text: 'Colors',
                    color: Colors.blue,
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                        return const ColorsPage();
                      }));
                    },
                    iconImage: 'assets/icons/icon_colors.png'),
                Category(
                    text: 'Phrases',
                    color: Colors.purple,
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (BuildContext context) {
                        return const PhrasesPage();
                      }));
                    },
                    iconImage: 'assets/icons/icon_phrase.png'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
