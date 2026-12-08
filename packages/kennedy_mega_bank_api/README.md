# Kennedy Mega Bank API client

This standalone Dart/Dio client is generated from the backend OpenAPI
specification. It is not published and is not connected to the main app's
repositories, BLoCs, or UI. Do not hand-edit generated files in this directory.

## Requirements

- Dart 3.8 or later
- Dio 5

Generated `*.freezed.dart` and `*.g.dart` files are git-ignored. After
cloning an existing checkout, run `dart pub get` and
`dart run build_runner build` in this directory before analyzing or using the
package. The regeneration script below performs those steps automatically.

## Regenerate

From the repository root, with the backend running:

```bash
bash tool/generate_api_client.sh
```

See the root [README](../../README.md) for generator details and validation.
Generated endpoint and model documentation is in `doc/`.

## Example

```dart
final api = KennedyMegaBankApi(
  basePathOverride: 'http://10.0.2.2:3000',
);
final health = await api.getSystemApi().healthGet();
```

Use the correct base URL for each runtime; `10.0.2.2` is the Android emulator
address for a backend running on the host machine. The OpenAPI specification
defines HTTP-only access and refresh cookies. Configure and verify Dio cookie
handling before calling authenticated endpoints; the generated client does
not persist a cookie session by itself.
