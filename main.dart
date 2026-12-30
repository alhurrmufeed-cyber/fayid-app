import 'package:flutter/material.dart';

void main() => runApp(const FayidApp());

class FayidApp extends StatelessWidget {
  const FayidApp({super.key});

  @override
  Widget build(BuildContext context) {
    const brand = Color(0xFF315C50);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fayid',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        fontFamily: 'Arial',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedCategory = 0;
  int selectedTab = 0;

  final categories = ['الكل', 'سيراميك', 'حديد', 'أبواب', 'أخشاب', 'كهربائيات'];
  final listings = const [
    ('بلاط سيراميك فائض', 'بغداد - الكرادة', '١٥,٠٠٠ د.ع', Icons.grid_view),
    ('حديد تسليح متبقّي', 'بغداد - الدورة', 'حسب الكمية', Icons.construction),
    ('أبواب خشبية جديدة', 'بغداد - المنصور', '٧٥,٠٠٠ د.ع', Icons.door_front_door),
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8F7),
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Fayid', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 25)),
              Text('مواد أكثر… هدر أقل', style: TextStyle(fontSize: 12, color: Colors.black54)),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
            const SizedBox(width: 8),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFE5EFEA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ابحث عن فائض مواد البناء', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('اكتشف عروضاً قريبة منك ووفر في تكاليف البناء.'),
                  SizedBox(height: 14),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'ماذا تبحث عنه؟',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('الأقسام', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) => ChoiceChip(
                  label: Text(categories[index]),
                  selected: selectedCategory == index,
                  onSelected: (_) => setState(() => selectedCategory = index),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text('أحدث الإعلانات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ...listings.map((item) => Card(
              color: Colors.white,
              elevation: 0,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: CircleAvatar(
                  radius: 27,
                  backgroundColor: const Color(0xFFE5EFEA),
                  child: Icon(item.$4, color: const Color(0xFF315C50)),
                ),
                title: Text(item.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${item.$2}\n${item.$3}'),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_left),
              ),
            )),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (index) => setState(() => selectedTab = index),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            NavigationDestination(icon: Icon(Icons.search), label: 'بحث'),
            NavigationDestination(icon: Icon(Icons.add_circle_outline), label: 'أضف إعلان'),
            NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'الرسائل'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
          ],
        ),
      ),
    );
  }
}
