import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const aqua = Color(0xff65e3ed);
const paper = Color(0xff202329);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final data = jsonDecode(
    await rootBundle.loadString('assets/portfolio/content.json'),
  );
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Paras Shenmare',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: paper,
        colorSchemeSeed: aqua,
      ),
      home: Portfolio(data),
    ),
  );
}

class Portfolio extends StatefulWidget {
  final Map<String, dynamic> data;
  const Portfolio(this.data, {super.key});
  @override
  State<Portfolio> createState() => _PortfolioState();
}

class _PortfolioState extends State<Portfolio> {
  final scroll = ScrollController();
  late final Map<String, dynamic> sections = widget.data['sections'];
  late final names = sections.keys.toList();
  int selected = 0;

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  Widget link(String label, String href) => TextButton(
    style: TextButton.styleFrom(foregroundColor: aqua),
    onPressed: () async {
      if (!await launchUrl(Uri.parse(href)) && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: SelectableText(href)));
      }
    },
    child: Text('$label ↗'),
  );

  Widget entry(Map<String, dynamic> item) {
    final Map<String, dynamic> links = item['links'];
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xff2b2f36),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item['image'] != '')
            Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(
                    'assets/portfolio/${item["image"]}',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          Text(
            item['title'],
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
          ),
          if (item['sub'] != '')
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                item['sub'],
                style: const TextStyle(color: aqua, height: 1.5),
              ),
            ),
          if (item['body'] != '')
            Padding(
              padding: const EdgeInsets.only(top: 14),
              child: SelectableText(
                item['body'],
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.55,
                  color: Color(0xffdae0e6),
                ),
              ),
            ),
          if (links.isNotEmpty)
            Wrap(
              children: [for (final e in links.entries) link(e.key, e.value)],
            ),
        ],
      ),
    );
  }

  Widget intro(bool wide) {
    final profile = widget.data['profile'];
    final portrait = Container(
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(shape: BoxShape.circle, color: aqua),
      child: CircleAvatar(
        radius: wide ? 105 : 60,
        backgroundColor: paper,
        backgroundImage: const AssetImage('assets/portfolio/portrait.webp'),
      ),
    );
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'HELLO, I’M',
          style: TextStyle(
            color: aqua,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          profile['fullName'],
          style: TextStyle(
            fontSize: wide ? 62 : 39,
            height: 1.15,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
          ),
        ),
        Text(
          profile['title'],
          style: const TextStyle(fontSize: 24, color: aqua),
        ),
        const SizedBox(height: 14),
        Text(
          profile['description'],
          style: const TextStyle(fontSize: 17, height: 1.5),
        ),
        Wrap(
          children: [
            link(
              'Résumé',
              'https://shenmareparas.tech${profile["resumeLink"]}',
            ),
            link('Email', 'mailto:${profile["email"]}'),
            link('GitHub', sections['Contact'][0]['links']['GitHub']),
          ],
        ),
      ],
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: wide
          ? Row(
              children: [
                Expanded(child: copy),
                const SizedBox(width: 38),
                portrait,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [portrait, const SizedBox(height: 22), copy],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List items = sections[names[selected]];
    return DefaultTabController(
      length: names.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: paper,
          titleSpacing: 0,
          title: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelColor: aqua,
            indicatorColor: aqua,
            onTap: (index) {
              scroll.jumpTo(0);
              setState(() => selected = index);
            },
            tabs: [for (final name in names) Tab(text: name)],
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1160),
            child: LayoutBuilder(
              builder: (context, bounds) {
                final wide = bounds.maxWidth >= 760;
                final columns = wide && items.length > 1
                    ? (bounds.maxWidth > 1060 && selected == 1 ? 3 : 2)
                    : 1;
                final rows = (items.length / columns).ceil();
                return ListView.builder(
                  controller: scroll,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: rows + 2,
                  itemBuilder: (context, row) {
                    if (row == 0) {
                      return selected == 0
                          ? intro(wide)
                          : Padding(
                              padding: const EdgeInsets.symmetric(vertical: 26),
                              child: Text(
                                names[selected],
                                style: const TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                    }
                    if (row > rows) {
                      return Padding(
                        padding: const EdgeInsets.all(24),
                        child: Wrap(
                          alignment: WrapAlignment.center,
                          children: [
                            link(
                              'Made with Flutter',
                              'https://github.com/shenmareparas/Portfolio_Website_Flutter',
                            ),
                            link(
                              'Main portfolio',
                              'https://shenmareparas.tech',
                            ),
                          ],
                        ),
                      );
                    }
                    final start = (row - 1) * columns;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 18),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (int i = 0; i < columns; i++) ...[
                            if (i > 0) const SizedBox(width: 18),
                            Expanded(
                              child: start + i < items.length
                                  ? entry(items[start + i])
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
