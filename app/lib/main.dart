import 'package:flutter/material.dart';

void main() {
  runApp(const OsrsHelper());
}

class OsrsHelper extends StatefulWidget {
  const OsrsHelper({super.key});

  @override
  State<OsrsHelper> createState() => _OsrsHelperState();
}

class _OsrsHelperState extends State<OsrsHelper> {
  bool hungarian = false;

  final Color gold = const Color(0xFFD6AE52);
  final Color panel = const Color(0xFF29251D);

  @override
  Widget build(BuildContext context) {
    final sections = [
      ['Grand Exchange', 'Nagy börze', Icons.currency_exchange],
      ['Quests', 'Küldetések', Icons.menu_book],
      ['Skills', 'Képességek', Icons.military_tech],
      ['PvM & Bosses', 'PvM és bossok', Icons.shield],
      ['Items & Equipment', 'Tárgyak és felszerelés', Icons.backpack],
      ['Calculators', 'Kalkulátorok', Icons.calculate],
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF17140F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD6AE52),
          surface: Color(0xFF29251D),
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF211C14),
          title: Text(
            'OSRS HELPER',
            style: TextStyle(
              color: gold,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() => hungarian = !hungarian);
              },
              child: Text(
                hungarian ? 'HU' : 'EN',
                style: TextStyle(
                  color: gold,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              const SizedBox(height: 15),
              Icon(
                Icons.castle,
                size: 66,
                color: Color(0xFFD6AE52),
              ),
              const SizedBox(height: 12),
              Text(
                'OSRS HELPER',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: gold,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                hungarian
                    ? 'A TE ULTIMÁT OLD SCHOOL RUNESCAPE SEGÉDED'
                    : 'YOUR ULTIMATE OLD SCHOOL RUNESCAPE COMPANION',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                hungarian ? 'FŐMENÜ' : 'MAIN MENU',
                style: TextStyle(
                  color: gold,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: sections.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) {
                  final item = sections[index];

                  return Card(
                    color: panel,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                      side: BorderSide(
                        color: gold.withOpacity(0.55),
                        width: 1,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(9),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              hungarian
                                  ? '${item[1]} – hamarosan!'
                                  : '${item[0]} – coming soon!',
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              item[2] as IconData,
                              size: 35,
                              color: gold,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              hungarian
                                  ? item[1] as String
                                  : item[0] as String,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),
              Center(
                child: Text(
                  'NOT AN OFFICIAL JAGEX PRODUCT',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
