import 'package:flutter/material.dart';

void main() {
  runApp(const TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF087F5B),
        useMaterial3: true,
      ),
      home: const TasbeehHome(),
    );
  }
}

class TasbeehHome extends StatefulWidget {
  const TasbeehHome({super.key});

  @override
  State<TasbeehHome> createState() => _TasbeehHomeState();
}

class _TasbeehHomeState extends State<TasbeehHome> {
  int count = 0;
  int target = 33;
  int rounds = 0;

  final List<Map<String, String>> tasbeehList = [
    {
      'name': 'SubhanAllah',
      'arabic': 'سُبْحَانَ اللَّهِ',
    },
    {
      'name': 'Alhamdulillah',
      'arabic': 'الْحَمْدُ لِلَّٰهِ',
    },
    {
      'name': 'Allahu Akbar',
      'arabic': 'اللَّهُ أَكْبَرُ',
    },
    {
      'name': 'Kalima Tayyiba',
      'arabic': 'لَا إِلَٰهَ إِلَّا اللَّهُ مُحَمَّدٌ رَسُولُ اللَّهِ',
    },
    {
      'name': 'Astaghfirullah',
      'arabic': 'أَسْتَغْفِرُ اللَّهَ',
    },
    {
      'name': 'Durood Shareef',
      'arabic': 'صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ',
    },
    {
      'name': 'La ilaha illallah',
      'arabic': 'لَا إِلَٰهَ إِلَّا اللَّهُ',
    },
  ];

  String selectedTasbeeh = 'SubhanAllah';

  String get selectedArabic {
    return tasbeehList.firstWhere(
      (item) => item['name'] == selectedTasbeeh,
    )['arabic']!;
  }

  void increment() {
    setState(() {
      count++;

      if (count >= target) {
        count = 0;
        rounds++;
      }
    });
  }

  void reset() {
    setState(() {
      count = 0;
      rounds = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F7F2),

      appBar: AppBar(
        backgroundColor: const Color(0xFF075B43),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Digital Tasbeeh',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.mosque,
                size: 60,
                color: Color(0xFF087F5B),
              ),

              const SizedBox(height: 15),

              const Text(
                'Choose Your Tasbeeh',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              // Tasbeeh Selection
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF087F5B),
                  ),
                ),

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedTasbeeh,
                    isExpanded: true,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xFF087F5B),
                    ),

                    items: tasbeehList.map((item) {
                      return DropdownMenuItem<String>(
                        value: item['name'],
                        child: Text(item['name']!),
                      );
                    }).toList(),

                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          selectedTasbeeh = value;
                          count = 0;
                        });
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Selected Arabic Tasbeeh
              Text(
                selectedArabic,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 27,
                  color: Color(0xFF075B43),
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                selectedTasbeeh,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // Circular Counter
              GestureDetector(
                onTap: increment,
                child: Container(
                  height: 230,
                  width: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF075B43),
                    border: Border.all(
                      color: const Color(0xFFD4AF37),
                      width: 7,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$count',
                        style: const TextStyle(
                          fontSize: 65,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        'Target: $target',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'TAP TO COUNT',
                        style: TextStyle(
                          color: Color(0xFFD4AF37),
                          fontSize: 12,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Select Target',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 10,
                children: [33, 99, 100, 1000].map((value) {
                  return ChoiceChip(
                    label: Text('$value'),
                    selected: target == value,
                    selectedColor: const Color(0xFFB9E4CF),

                    onSelected: (selected) {
                      setState(() {
                        target = value;
                        count = 0;
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              Text(
                'Completed Rounds: $rounds',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF075B43),
                ),
              ),

              const SizedBox(height: 25),

              ElevatedButton.icon(
                onPressed: reset,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset Counter'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 13,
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
