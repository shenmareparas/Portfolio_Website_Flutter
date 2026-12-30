import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/constants/text_styles.dart';
import 'package:portfolio/widgets/circle_widget.dart';
import 'package:url_launcher/url_launcher_string.dart';

late final Map<String, dynamic> sections;
late final List<String> portfolioSkills;
const ice = Color(0xffb2ebf2);
const red = Color(0xffff5353);

Future<void> loadPortfolio() async {
  final raw = await rootBundle.loadString('assets/portfolio/content.json');
  sections = jsonDecode(raw)['sections'];
  portfolioSkills = <String>{
    for (final group in sections['Skills'])
      ...(group['body'] as String).split(' · '),
  }.toList();
}

Widget link(String label, String url) => TextButton(
  onPressed: () => launchUrlString(url),
  style: TextButton.styleFrom(foregroundColor: ice),
  child: Text(
    '$label ↗',
    style: TextStyles.body.copyWith(color: ice, fontSize: 14),
  ),
);

class ResumeLink extends StatelessWidget {
  const ResumeLink({super.key});
  @override
  Widget build(BuildContext context) =>
      link('View résumé', sections['About'][0]['links']['Résumé']);
}

class ContactLinks extends StatelessWidget {
  const ContactLinks({super.key});
  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> links = sections['Contact'][0]['links'];
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 60),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 20,
        children: [for (final e in links.entries.take(2)) link(e.key, e.value)],
      ),
    );
  }
}

Widget title(String text, String label, double size) => Semantics(
  header: true,
  label: label,
  excludeSemantics: true,
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const CircleWidget(
        width: 32,
        height: 32,
        outerRadius: 12,
        innerRadius: 4,
        circleColor: Color(0xff00bcd5),
      ),
      const SizedBox(height: 16),
      Text.rich(
        TextSpan(
          text: text,
          style: TextStyles.subHeading.copyWith(fontSize: size),
          children: const [
            TextSpan(
              text: ':',
              style: TextStyle(color: red),
            ),
          ],
        ),
      ),
    ],
  ),
);

Widget actions(Map<String, dynamic> links) => Wrap(
  spacing: 4,
  children: [for (final e in links.entries) link(e.key, e.value)],
);

class ProjectGallery extends StatefulWidget {
  const ProjectGallery({super.key});
  @override
  State<ProjectGallery> createState() => _ProjectGalleryState();
}

class _ProjectGalleryState extends State<ProjectGallery> {
  int visible = 3;
  @override
  Widget build(BuildContext context) {
    final List items = sections['Projects'];
    final width = MediaQuery.sizeOf(context).width;
    final columns = width > 1125
        ? 3
        : width > 767
        ? 2
        : 1;
    final space = width * (columns == 1 ? 0.8 : .76);
    final cell = (space - 28 * (columns - 1)) / columns;
    return SizedBox(
      width: space,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 72),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            title(
              'Pro_\njects',
              'Projects',
              width * (columns == 1 ? 0.17 : .082),
            ),
            const SizedBox(height: 42),
            Wrap(
              spacing: 28,
              runSpacing: 48,
              children: [
                for (final item in items.take(visible))
                  SizedBox(
                    width: cell,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () =>
                              launchUrlString(item['links']['Details']),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: AspectRatio(
                              aspectRatio: 16 / 9,
                              child: Image.asset(
                                'assets/portfolio/${item["image"]}',
                                fit: BoxFit.cover,
                                semanticLabel: item['title'],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          item['title'],
                          style: TextStyles.subHeading.copyWith(
                            fontSize: 23,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item['body'],
                          style: TextStyles.body.copyWith(fontSize: 14),
                        ),
                        actions(item['links']),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 26),
            TextButton(
              onPressed: () => setState(
                () => visible = visible >= items.length ? 3 : visible + 6,
              ),
              child: Text(
                visible >= items.length
                    ? 'Show fewer projects ↑'
                    : 'More projects ↓   $visible / ${items.length}',
                style: TextStyles.menuItem.copyWith(color: ice),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileSection extends StatefulWidget {
  final String name, heading;
  final bool reverse;
  const ProfileSection(this.name, this.heading, this.reverse, {super.key});
  @override
  State<ProfileSection> createState() => _ProfileSectionState();
}

class _ProfileSectionState extends State<ProfileSection> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    final name = widget.name;
    final List items = name == 'About'
        ? (sections[name] as List).skip(1).toList()
        : sections[name];
    final width = MediaQuery.sizeOf(context).width;
    final wide = width > 960;
    final limit = name == 'Reviews'
        ? 3
        : name == 'Certifications'
        ? 5
        : 6;
    final heading = title(
      widget.heading,
      name == 'About' ? 'Expertise' : name,
      width * (wide ? 0.072 : .15),
    );
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items.take(expanded ? items.length : limit))
          entry(item),
        if (items.length > limit)
          TextButton(
            onPressed: () => setState(() => expanded = !expanded),
            child: Text(
              expanded
                  ? 'Show fewer ↑'
                  : 'All ${items.length} ${name.toLowerCase()} ↓',
              style: TextStyles.menuItem.copyWith(color: ice),
            ),
          ),
      ],
    );
    final pair = [
      Expanded(child: heading),
      SizedBox(width: width * .05),
      Expanded(child: body),
    ];
    return SizedBox(
      width: width * (wide ? 0.76 : .80),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: wide ? 94 : 56),
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: widget.reverse ? pair.reversed.toList() : pair,
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [heading, const SizedBox(height: 38), body],
              ),
      ),
    );
  }

  Widget entry(Map<String, dynamic> item) {
    final review = widget.name == 'Reviews';
    final Map<String, dynamic> links = item['links'];
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (review)
            Text(
              '“${item["body"]}”',
              style: TextStyles.body.copyWith(
                fontSize: 17,
                color: Colors.white,
              ),
            ),
          Text(
            item['title'],
            style: review
                ? TextStyles.body.copyWith(color: ice)
                : TextStyles.subHeading.copyWith(fontSize: 21, height: 1.35),
          ),
          if (item['sub'] != '')
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                item['sub'],
                style: TextStyles.body.copyWith(
                  color: review ? Colors.grey : ice,
                  fontSize: 14,
                ),
              ),
            ),
          if (!review && item['body'] != '')
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                item['body'],
                style: TextStyles.body.copyWith(fontSize: 15),
              ),
            ),
          if (links.isNotEmpty) actions(links),
        ],
      ),
    );
  }
}
