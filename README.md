# Paras Shenmare · Flutter portfolio

[Live demo](https://flutter.shenmareparas.tech/) · [Main portfolio](https://shenmareparas.tech/) · [MIT license](LICENSE)

My scrolling portfolio built with Flutter Web. Oversized headings, turquoise shapes and red accents carry through four sections covering my introduction, background, skills and contact information.

[![Desktop introduction with “Hello. I am Paras” and vertical navigation](screenshots/home.webp)](https://flutter.shenmareparas.tech/)

## Screenshots

| About and project links | Skills, experience and education |
| --- | --- |
| ![About section with links to selected projects](screenshots/about.webp) | ![Skills listed above work history and education](screenshots/skills.webp) |

<details>
<summary>See the mobile layout</summary>

<img src="screenshots/mobile.webp" width="300" alt="Mobile introduction with the headline above the developer bio">

</details>

## Run locally

Use Flutter 3.50.4 stable with Dart 3.14.4 and Chrome.

```sh
git clone https://github.com/shenmareparas/Portfolio_Website_Flutter.git
cd Portfolio_Website_Flutter
flutter pub get
flutter run -d chrome --wasm
```

## Update the portfolio

- Edit [content.json](assets/portfolio/content.json) to refresh the local snapshot of my main portfolio. Changes on the main site do not sync automatically.
- Keep the portrait and project banners in [assets/portfolio](assets/portfolio). Check [details.dart](lib/ui/details.dart) when changing the data structure or links. Project details and the résumé open on the main site.
- Edit the [four page widgets](lib/ui/pages) to change individual sections and [home.dart](lib/ui/home.dart) to change how they fit together.

## Build for Vercel

[Vercel](vercel.json) serves the committed `build/web` directory. Run these commands after changing the source or bundled assets.

```sh
flutter analyze
flutter build web --release --wasm --no-web-resources-cdn
git add -f build/web
```

Review and commit the regenerated files with the source changes. Flutter selects WebAssembly or the JavaScript fallback at startup.
