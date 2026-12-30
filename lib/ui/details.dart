import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/constants/text_styles.dart';
import 'package:url_launcher/url_launcher_string.dart';

class DetailsLinks extends StatefulWidget {
  const DetailsLinks({super.key});
  @override
  State<DetailsLinks> createState() => _DetailsLinksState();
}

class _DetailsLinksState extends State<DetailsLinks> {
  String? selected;
  int page = 0;
  static const labels = [
    'Projects',
    'Experience',
    'Skills',
    'Certifications',
    'Achievements',
    'Reviews',
    'About',
    'Contact',
  ];
  late final content = rootBundle
      .loadString('assets/portfolio/content.json')
      .then((raw) => jsonDecode(raw)['sections'] as Map<String, dynamic>);

  Widget action(String label, VoidCallback open, {bool active = false}) =>
      TextButton(
        onPressed: open,
        child: Text(
          label,
          style: TextStyles.body.copyWith(
            color: active ? const Color(0xffff5353) : const Color(0xffb2ebf2),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Wrap(
        children: [
          action(
            'Résumé',
            () => launchUrlString(
              'https://shenmareparas.tech/ParasShenmare_Resume.pdf',
            ),
          ),
          for (final name in labels)
            action(
              name == 'About' ? 'Expertise' : name,
              () => setState(() {
                selected = selected == name ? null : name;
                page = 0;
              }),
              active: selected == name,
            ),
        ],
      ),
      if (selected != null)
        FutureBuilder<Map<String, dynamic>>(
          future: content,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Text('Could not load details.', style: TextStyles.body);
            }
            if (!snapshot.hasData) return const LinearProgressIndicator();
            final List entries = snapshot.requireData[selected];
            final count = selected == 'Projects' ? 1 : 3;
            final pages = (entries.length / count).ceil();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Divider(color: Colors.white24),
                Row(
                  children: [
                    if (pages > 1) ...[
                      IconButton(
                        tooltip: 'Previous',
                        color: Colors.white,
                        onPressed: () =>
                            setState(() => page = (page - 1) % pages),
                        icon: const Icon(Icons.arrow_back),
                      ),
                      Text('${page + 1} / $pages', style: TextStyles.body),
                      IconButton(
                        tooltip: 'Next',
                        color: Colors.white,
                        onPressed: () =>
                            setState(() => page = (page + 1) % pages),
                        icon: const Icon(Icons.arrow_forward),
                      ),
                    ],
                    const Spacer(),
                    action('Hide ↑', () => setState(() => selected = null)),
                  ],
                ),
                for (final item in entries.skip(page * count).take(count))
                  entry(item),
              ],
            );
          },
        ),
    ],
  );

  Widget entry(Map<String, dynamic> item) {
    final Map<String, dynamic> links = item['links'];
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (item['image'] != '')
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                'assets/portfolio/${item["image"]}',
                fit: BoxFit.contain,
              ),
            ),
          Text(item['title'], style: TextStyles.company),
          if (item['sub'] != '')
            Text(
              item['sub'],
              style: TextStyles.body.copyWith(color: Colors.white),
            ),
          if (item['body'] != '') Text(item['body'], style: TextStyles.body),
          Wrap(
            children: [
              for (final link in links.entries)
                action(link.key, () => launchUrlString(link.value)),
            ],
          ),
        ],
      ),
    );
  }
}
