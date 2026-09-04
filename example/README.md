# FlexiKline Example

This Flutter app is the integration playground for the forked FlexiKline package.
It is used to verify the package API, indicator settings, drawing tools, business overlays, chart-type switching, and portrait/landscape layout behavior.

## Run

```bash
cd example
flutter pub get
flutter run
```

For Android or iOS simulator issues, verify the Flutter SDK selected by FVM/IDE first, then run the app from this `example/` directory.

## Coverage

- Kline data replace/latest/history update flow
- Main and sub indicator configuration pages
- Trade marks, pending orders, positions, and custom business overlays
- Drawing tools and chart-type menu
- Adapt/fixed layout modes used by portrait and landscape pages
