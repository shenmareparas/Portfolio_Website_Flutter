import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/constants/text_styles.dart';
import 'package:url_launcher/url_launcher_string.dart';

class DetailsLinks extends StatelessWidget {
  const DetailsLinks({super.key});

  Widget action(String label, VoidCallback open) => TextButton(
    onPressed: open,
    child: Text(
      label,
      style: TextStyles.body.copyWith(color: const Color(0xffb2ebf2)),
    ),
  );

  Future<void> showSection(BuildContext context, String name) async {
    final data = jsonDecode(
      await rootBundle.loadString('assets/portfolio/content.json'),
    );
    final List entries = data['sections'][name];
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xff1a1a1a),
      builder: (context) => FractionallySizedBox(
        heightFactor: .84,
        child: Column(
          children: [
            ListTile(
              title: Text(name, style: TextStyles.company),
              trailing: CloseButton(color: Colors.white),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(24),
                itemCount: entries.length,
                separatorBuilder: (_, _) =>
                    const Divider(height: 42, color: Colors.white24),
                itemBuilder: (context, index) {
                  final item = entries[index];
                  final Map<String, dynamic> links = item['links'];
                  return Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (item['image'] != '')
                            Image.asset('assets/portfolio/${item["image"]}'),
                          Text(item['title'], style: TextStyles.company),
                          if (item['sub'] != '')
                            Text(
                              item['sub'],
                              style: TextStyles.body.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          if (item['body'] != '')
                            Text(item['body'], style: TextStyles.body),
                          Wrap(
                            children: [
                              for (final link in links.entries)
                                action(
                                  link.key,
                                  () => launchUrlString(link.value),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Wrap(
    children: [
      action(
        'Résumé',
        () => launchUrlString(
          'https://shenmareparas.tech/ParasShenmare_Resume.pdf',
        ),
      ),
      for (final name in [
        'Projects',
        'Experience',
        'Skills',
        'Certifications',
        'Achievements',
        'Reviews',
        'About',
        'Contact',
      ])
        action(
          name == 'About' ? 'Expertise' : name,
          () => showSection(context, name),
        ),
    ],
  );
}
