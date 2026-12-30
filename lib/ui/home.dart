import 'package:portfolio/ui/details.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/constants/strings.dart';
import 'package:portfolio/constants/text_styles.dart';
import 'package:portfolio/ui/pages/about.dart';
import 'package:portfolio/ui/pages/hire.dart';
import 'package:portfolio/ui/pages/intro.dart';
import 'package:portfolio/ui/pages/skills.dart';
import 'package:portfolio/utils/hover/custom_cursor_widget.dart';
import 'package:portfolio/utils/screen/screen_utils.dart';
import 'package:portfolio/widgets/responsive_widget.dart';
import 'package:url_launcher/url_launcher_string.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  bool _mobile(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return size.width <= 767 || (size.height <= 500 && size.width <= 960);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1a1a1a),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: <Widget>[
                _buildBody(context, constraints),
                if (!_mobile(context)) ...[
                  _buildMadeWith(),
                  _buildSocialButtons(),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  // body:----------------------------------------------------------------------
  Widget _buildBody(BuildContext context, BoxConstraints constraints) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: constraints.maxWidth,
              minHeight: constraints.maxHeight,
            ),
            child: _mobile(context)
                ? _buildSmallScreen(context)
                : ResponsiveWidget.isLargeScreen(context)
                ? _buildLargeScreen(context)
                : _buildMediumScreen(context),
          ),
        ],
      ),
    );
  }

  List<Widget> _sections(BuildContext context) {
    final tall = BoxConstraints(
      minHeight: ResponsiveWidget.isLargeScreen(context)
          ? MediaQuery.sizeOf(context).height
          : 0,
    );
    return [
      ConstrainedBox(
        constraints: tall,
        child: const IntrinsicHeight(child: IntroWidget()),
      ),
      ConstrainedBox(
        constraints: tall,
        child: const IntrinsicHeight(child: AboutWidget()),
      ),
      const ProjectGallery(),
      const ProfileSection('Experience', 'Expe_\nrience', false),
      ConstrainedBox(
        constraints: tall,
        child: const IntrinsicHeight(child: SkillsWidget()),
      ),
      const ProfileSection('About', 'Exper_\ntise', false),
      const ProfileSection('Certifications', 'Certifi_\ncations', true),
      const ProfileSection('Achievements', 'Achieve_\nments', false),
      const ProfileSection('Reviews', 'Rev_\niews', true),
      ConstrainedBox(
        constraints: tall,
        child: const IntrinsicHeight(child: HireWidget()),
      ),
      const ContactLinks(),
    ];
  }

  Widget _buildLargeScreen(BuildContext context) =>
      Column(children: _sections(context));

  Widget _buildMediumScreen(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 50),
    child: Column(children: _sections(context)),
  );

  Widget _buildSmallScreen(BuildContext context) =>
      Column(children: [..._sections(context), _mobileFooter(context)]);

  Widget _mobileFooter(BuildContext context) {
    const links = [
      ('GitHub', Strings.menuGithubLink),
      ('LinkedIn', Strings.menuLinkedinLink),
      ('Instagram', Strings.menuInstagramLink),
      (Strings.menuTwitter, Strings.menuTwitterLink),
      ('WhatsApp', Strings.menuWhatsappLink),
      ('Telegram', Strings.menuTelegramLink),
      ('Google Play', Strings.menuGooglePlayLink),
      ('Portfolio', 'https://shenmareparas.tech'),
    ];
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 360;
    final columns = MediaQuery.textScalerOf(context).scale(15) > width / 18
        ? 1
        : 2;
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(width * .08, 0, width * .08, 42),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                text: 'Connect',
                style: TextStyles.subHeading.copyWith(fontSize: 32),
                children: const [
                  TextSpan(
                    text: ':',
                    style: TextStyle(color: Color(0xffff5353)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            for (int i = 0; i < links.length; i += columns)
              DecoratedBox(
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.white12)),
                ),
                child: Row(
                  children: [
                    for (int j = 0; j < columns; j++) ...[
                      if (j > 0) SizedBox(width: compact ? 14 : 24),
                      Expanded(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 17),
                            foregroundColor: const Color(0xffb2ebf2),
                          ),
                          onPressed: () => launchUrlString(links[i + j].$2),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  links[i + j].$1,
                                  style: TextStyles.menuItem.copyWith(
                                    fontSize: compact ? 14 : 15,
                                    letterSpacing: .45,
                                  ),
                                ),
                              ),
                              const Icon(Icons.north_east, size: 16),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButtons({
    int quarterTurns = 3,
    Axis axis = Axis.vertical,
    alignment = Alignment.centerRight,
  }) {
    return Align(
      alignment: alignment,
      child: SingleChildScrollView(
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          direction: axis,
          children: <Widget>[
            _buildMenuItem(
              quarterTurns,
              Strings.menuGithubLink,
              Strings.menuGithub,
            ),
            _buildMenuItem(
              quarterTurns,
              Strings.menuLinkedinLink,
              Strings.menuLinkedin,
            ),
            _buildMenuItem(
              quarterTurns,
              Strings.menuGooglePlayLink,
              Strings.menuGooglePlay,
            ),
            _buildMenuItem(
              quarterTurns,
              Strings.menuInstagramLink,
              Strings.menuInstagram,
            ),
            _buildMenuItem(
              quarterTurns,
              Strings.menuWhatsappLink,
              Strings.menuWhatsapp,
            ),
            _buildMenuItem(
              quarterTurns,
              Strings.menuTelegramLink,
              Strings.menuTelegram,
            ),
            _buildMenuItem(
              quarterTurns,
              Strings.menuTwitterLink,
              Strings.menuTwitter,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(int quarterTurns, String link, String title) {
    return CustomCursor(
      cursorStyle: CustomCursor.pointer,
      child: RotatedBox(
        quarterTurns: quarterTurns,
        child: MaterialButton(
          hoverColor: const Color(0xFF00bcd5),
          child: Text(title, style: TextStyles.menuItem),
          onPressed: () {
            _launchURL(link);
          },
        ),
      ),
    );
  }

  Future<void> _launchURL(String link) async {
    if (await canLaunchUrlString(link)) {
      await launchUrlString(link);
    } else {
      throw 'Could not launch $link';
    }
  }

  Widget _buildMadeWith({Alignment alignment = Alignment.bottomLeft}) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 50.0,
        left: (ScreenUtil.getInstance().setWidth(40)),
      ),
      child: Align(
        alignment: alignment,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          color: const Color(0xFF1A1A1A),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              RotatedBox(
                quarterTurns: 3,
                child: Text(Strings.inFlutter, style: TextStyles.madewith),
              ),
              RotatedBox(
                quarterTurns: 3,
                child: Text(
                  Strings.heart,
                  style: TextStyles.madewith.copyWith(
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
              RotatedBox(
                quarterTurns: 3,
                child: Text(Strings.madeWith, style: TextStyles.madewith),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
