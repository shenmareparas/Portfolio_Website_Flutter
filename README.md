<h1 align="center">Portfolio Website</h1>

A responsive Flutter web portfolio with an introduction, background, skills and contact sections, plus a custom cursor and hover effects.

## Preview

| Introduction | About |
| --- | --- |
| [![Intro](screenshots/portfolio_intro.png)](screenshots/portfolio_intro.png) | [![About](screenshots/portfolio_about.png)](screenshots/portfolio_about.png) |
| **Skills** | **Contact** |
| [![Skills](screenshots/portfolio_skills.png)](screenshots/portfolio_skills.png) | [![Contact](screenshots/portfolio_hire.png)](screenshots/portfolio_hire.png) |

## Run locally

Use Flutter with Dart 3.0.1 or later in the 3.x series and Chrome.

```sh
git clone https://github.com/shenmareparas/Portfolio_Website_Flutter.git
cd Portfolio_Website_Flutter
flutter pub get
flutter run -d chrome
```

## Customize the site

- Start with [the text constants](lib/constants/strings.dart) and [asset paths](lib/constants/assets.dart). Review the [contact section](lib/ui/pages/hire.dart) before publishing.
- Change typography in [text styles](lib/constants/text_styles.dart) and section order in [the home page](lib/ui/home.dart).
- Resize the browser to check [responsive layouts](lib/widgets/responsive_widget.dart). On desktop, test the [custom cursor](lib/utils/hover/custom_cursor_widget.dart) over links.

Run `flutter build web` to generate a release in `build/web/`. Publish that directory to a static host.

[Contact Paras Shenmare](mailto:shenmareparas@gmail.com)
