# deeplink_x_ios

The iOS implementation of `deeplink_x`.

## Compatibility

Version 0.2.1 supports DeeplinkX 2.0 and requires Flutter 3.50.0 and Dart 3.14.0. Launch URLs and query custom schemes. Declare the schemes your app checks in `LSApplicationQueriesSchemes`. The v2 example targets iOS 15 or later.

## Usage

This package is **endorsed**, which means you can simply use `deeplink_x`
normally. This package will be automatically included in your app when you do,
so you do not need to add it to your `pubspec.yaml`.

However, if you `import` this package to use any of its APIs directly, you
should add it to your `pubspec.yaml` as usual.

Require an external non-browser application for native HTTP and HTTPS handoffs.
