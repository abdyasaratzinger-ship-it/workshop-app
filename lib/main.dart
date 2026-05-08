import 'package:flutter/material.dart';

void main() {
  runApp(const WorkshopApp());
}

class WorkshopApp extends StatelessWidget {
  const WorkshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C6BC0),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> workshops = [
    {
      'title': 'Flutter Fundamental',
      'date': '20 Mei 2024',
      'location': 'Lab. Mobile Programming',
      'quota': '30 / 50',
      'icon': 'phone_android',
    },
    {
      'title': 'UI/UX Design Basics',
      'date': '25 Mei 2024',
      'location': 'Ruang Multimedia',
      'quota': '25 / 40',
      'icon': 'desktop_windows',
    },
    {
      'title': 'Belajar API dengan Dart',
      'date': '28 Mei 2024',
      'location': 'Lab. Pemrograman 2',
      'quota': '20 / 30',
      'icon': 'code',
    },
    {
      'title': 'Cloud & Firebase Workshop',
      'date': '2 Juni 2024',
      'location': 'Ruang Cloud',
      'quota': '20 / 35',
      'icon': 'cloud_queue',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF5C6BC0),
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white),

        title: const Text(
          'Workshop Kampus',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: Colors.white,
            ),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // BANNER
            Padding(
              padding: const EdgeInsets.all(16.0),

              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF5C6BC0),
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: const [
                          Text(
                            'Belajar. Berkarya. Berbagi.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            'Temukan workshop menarik di kampusmu!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.school,
                      size: 60,
                      color: Colors.white24,
                    ),
                  ],
                ),
              ),
            ),

            // HEADER
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [
                  const Text(
                    'Daftar Workshop',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: const Text('Lihat semua'),
                  ),
                ],
              ),
            ),

            // LIST WORKSHOP
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: workshops.length,

              itemBuilder: (context, index) {
                final item = workshops[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  child: Card(
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),

                      side: BorderSide(
                        color: Colors.grey.shade200,
                      ),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(12.0),

                      child: Row(
                        children: [

                          Container(
                            padding: const EdgeInsets.all(12),

                            decoration: BoxDecoration(
                              color: Colors.indigo.shade50,

                              borderRadius:
                                  BorderRadius.circular(8),
                            ),

                            child: Icon(
                              _getIconData(item['icon']!),
                              color: const Color(0xFF5C6BC0),
                            ),
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [
                                Text(
                                  item['title']!,
                                  style: const TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                _buildInfoRow(
                                  Icons.calendar_today,
                                  item['date']!,
                                ),

                                _buildInfoRow(
                                  Icons.location_on_outlined,
                                  item['location']!,
                                ),

                                _buildInfoRow(
                                  Icons.people_outline,
                                  'Kuota: ${item['quota']}',
                                ),
                              ],
                            ),
                          ),

                          ElevatedButton(
                            onPressed: () {},

                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF5C6BC0),

                              foregroundColor:
                                  Colors.white,

                              elevation: 0,

                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(8),
                              ),
                            ),

                            child: const Text('Daftar'),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        selectedItemColor:
            const Color(0xFF5C6BC0),

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'Workshop',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 2.0),

      child: Row(
        children: [
          Icon(
            icon,
            size: 14,
            color: Colors.grey,
          ),

          const SizedBox(width: 4),

          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'phone_android':
        return Icons.phone_android;

      case 'desktop_windows':
        return Icons.desktop_windows;

      case 'code':
        return Icons.code;

      case 'cloud_queue':
        return Icons.cloud_queue;

      default:
        return Icons.help_outline;
    }
  }
}