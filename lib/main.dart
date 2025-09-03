import 'package:flutter/material.dart';

void main() {
  runApp(const WhaleGuidesApp());
}

class WhaleGuidesApp extends StatelessWidget {
  const WhaleGuidesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Whale Guides',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF1F4F8),
      ),
      initialRoute: '/',
      routes: {'/': (context) => const GuidesPage()},
      onGenerateRoute: (settings) {
        if (settings.name == '/detail') {
          final args = settings.arguments as Map<String, dynamic>? ?? {};
          return MaterialPageRoute(
            builder: (_) => DetailPage(
              title: args['title'] ?? 'Item',
              subtitle: args['subtitle'] ?? '',
              imageUrl: args['imageUrl'] ?? '',
              duration: args['duration'] ?? '0:00 hrs',
            ),
            settings: settings,
          );
        }
        return null;
      },
    );
  }
}

class GuideItem {
  final String title;
  final String subtitle;
  final String duration;
  final String imageUrl;

  GuideItem({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.imageUrl,
  });
}

final sampleGuides = <GuideItem>[
  GuideItem(
    title: 'Fin whale',
    subtitle: 'Balaenoptera Physalus',
    duration: '2:55 hrs',
    imageUrl: 'asset/images/fin-whale.jpg',
  ),
  GuideItem(
    title: 'North pacific right whale',
    subtitle: 'Eubalaena japonica',
    duration: '1:40 hrs',
    imageUrl: 'asset/images/north_pacific_right_whale.jpg',
  ),
  GuideItem(
    title: 'Killer whale',
    subtitle: 'Orcinus orca',
    duration: '2:20 hrs',
    imageUrl: 'asset/images/killer_whale.png',
  ),
];

class GuidesPage extends StatefulWidget {
  const GuidesPage({super.key});

  @override
  State<GuidesPage> createState() => _GuidesPageState();
}

class _GuidesPageState extends State<GuidesPage> {
  final ScrollController _scrollController = ScrollController();
  bool _showShadow = false;
  bool _checkboxValue = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final show = _scrollController.offset > 5;
      if (show != _showShadow) setState(() => _showShadow = show);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _openDetail(GuideItem item) {
    Navigator.of(context).pushNamed(
      '/detail',
      arguments: {
        'title': item.title,
        'subtitle': item.subtitle,
        'imageUrl': item.imageUrl,
        'duration': item.duration,
      },
    );
  }

  void _openSafetyAnonymous() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SafetyPage()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 18.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Guides',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 10.0,
                ),
                itemCount: sampleGuides.length,
                itemBuilder: (context, index) {
                  final item = sampleGuides[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14.0),
                    child: GestureDetector(
                      onTap: () => _openDetail(item),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: SizedBox(
                          height: 140,
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(14),
                                  bottomLeft: Radius.circular(14),
                                ),
                                child: SizedBox(
                                  width: 160,
                                  height: 140,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Image.asset(
                                        item.imageUrl,
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned(
                                        right: 8,
                                        top: 8,
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            color: Colors.black.withOpacity(
                                              0.5,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0,
                                              vertical: 4.0,
                                            ),
                                            child: Text(
                                              item.duration,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        item.title,
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        item.subtitle,
                                        style: const TextStyle(
                                          color: Colors.black54,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Expanded(
                                        child: Text(
                                          'Short description goes here. This area imitates the design; tap the card to open the full guide with image and player controls.',
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 14.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.grid_view),
                        SizedBox(height: 4),
                        Text('All'),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: _openSafetyAnonymous,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.question_mark),
                        SizedBox(height: 4),
                        Text('About'),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.person_outline),
                        SizedBox(height: 4),
                        Text('Profile'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPage extends StatefulWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String duration;

  const DetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.duration,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  double _progress = 0.5;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _goHome() {
    Navigator.of(context).popUntil(ModalRoute.withName('/'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 280,
                  width: double.infinity,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    child: Image.asset(widget.imageUrl, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  right: 18,
                  top: 18,
                  child: GestureDetector(
                    onTap: _goHome,
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.home_outlined),
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  bottom: 18,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          widget.duration,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.subtitle,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  _infoBubble('5-8 mts'),
                                  const SizedBox(width: 8),
                                  _infoBubble('3-4 tons'),
                                  const SizedBox(width: 8),
                                  _infoBubble('56 km/h'),
                                ],
                              ),
                              const Icon(Icons.bookmark_border),
                            ],
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'The killer whale or orca (Orcinus orca) is a toothed whale belonging to the oceanic dolphin family. This paragraph imitates the layout from the design. Scroll to read more.',
                            style: TextStyle(height: 1.4),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Some feed exclusively on fish, while others hunt marine mammals such as seals and other species of dolphin. They have been known to attack baleen whale calves, and even adult whales.',
                            style: TextStyle(height: 1.4),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: Slider(
                                  value: _progress,
                                  onChanged: (v) =>
                                      setState(() => _progress = v),
                                ),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {},
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoBubble(String text) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
        child: Text(text, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}

class SafetyPage extends StatefulWidget {
  const SafetyPage({super.key});

  @override
  State<SafetyPage> createState() => _SafetyPageState();
}

class _SafetyPageState extends State<SafetyPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _goBackToGuides() {
    Navigator.of(context).popUntil(ModalRoute.withName('/'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 18.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Safety instructions',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  GestureDetector(
                    onTap: _goBackToGuides,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.home_outlined),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Safety Instructions All information and instructions in the present Safety Instruction set have been compiled in consideration of current standards and guidelines, the state of technology and our many years of experience and knowledge.\n\nOperating Instruction & Manual are separate documents to be found on company website for each product, equipment, and devices. The Operating Instructions provide you with all the information necessary to install and operate the products, equipment, and devices.\n\nThe present Safety Instructions informs the operator how to:\n\noperate the device according to safety requirements, maintain the device according to guidelines, clean the device according to guidelines, take appropriate measures should a fault occur. The operator and laboratory responsible is urged to:',
                        style: TextStyle(height: 1.4),
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
