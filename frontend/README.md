# ReturnMate Flutter starter

From this directory run flutter create --project-name returnmate . to generate platform scaffolding (preserve the supplied lib files and pubspec.yaml), then flutter pub get and flutter run. Demo login accepts any email containing @ and password of at least 8 characters. Demo orders are in memory only. No Flutter SDK was available to compile/test this starter.

For Android debug networking, add INTERNET permission to android/app/src/main/AndroidManifest.xml outside application, and allow cleartext HTTP in the debug manifest application only. Use HTTPS in production.

Real API: flutter run --dart-define=DEMO=false --dart-define=API_URL=http://10.0.2.2:8080/api/v1

On physical device use computer LAN IP; on web use localhost and configure CORS. All integration is in lib/api.dart. See ../docs/API_CONTRACT.md.

Background push, profile editing, partial refunds, email import, non-returnable items and token refresh are future work.
