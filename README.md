# Paras Shenmare · Flutter portfolio

[Live site](https://flutter.shenmareparas.tech) · [Main portfolio](https://shenmareparas.tech)

The original scrolling portfolio reads a snapshot of the main portfolio from
[content.json](assets/portfolio/content.json). Project banners and the portrait
are bundled locally. Project detail pages and the résumé link to the main site.

## Development

Use Flutter 3.50.4 stable with Dart 3.14.4. Run these commands from the repository root.

```sh
flutter pub get
flutter analyze
flutter run -d chrome --wasm
```

## Release

```sh
flutter build web --release --wasm --no-web-resources-cdn
git add -f build/web
```

Vercel serves the committed build/web directory. Include the regenerated files
in each release. Flutter selects WebAssembly or the JavaScript fallback at startup.
