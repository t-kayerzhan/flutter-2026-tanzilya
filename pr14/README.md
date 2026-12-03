# Practice 14 - Ship It

Student: Tanzilya Kayerzhan

## Application Information

- Application: Users
- Application ID: kz.tanzilya.users
- Version: 1.0.1+2
- API host: jsonplaceholder.typicode.com
- Environment: production

## Run Commands

Default environment:

    flutter run

Offline demo:

    flutter run --dart-define=USE_FAKES=true

Local environment:

    flutter run --dart-define-from-file=env/local.json

Production APK:

    flutter build apk --release --dart-define-from-file=env/prod.json

Final obfuscated release:

    flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols --dart-define-from-file=env/prod.json

Android App Bundle:

    flutter build appbundle --release --dart-define-from-file=env/prod.json

## Pre-release Checklist

- [x] Application ID and namespace configured
- [x] Version and build number updated
- [x] Release signing certificate verified
- [x] Signing files protected by gitignore
- [x] Environment configuration files created
- [ ] Offline demo verified on device
- [ ] About screen verified on device
- [x] Debug-only developer host selector implemented
- [x] Custom icon and splash assets generated
- [x] INTERNET permission configured
- [x] Release APK and AAB built
- [x] Obfuscation symbols archived
- [ ] GitHub Release published
- [ ] Release tested on a real Android phone

## Download

https://github.com/t-kayerzhan/flutter-2026-tanzilya/releases/tag/v1.0.1

## Quality Checks

### Flutter analyze
Analyzing pr14...                                               
No issues found! (ran in 1.5s)
### Dart format
Formatted 41 files (0 changed) in 0.18 seconds.
### Flutter test
00:00 +0: loading /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/user_test.dart
00:00 +0: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/user_repository_test.dart: numeric latitude maps to BadResponseException
00:00 +1: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/user_repository_test.dart: HttpUserRepository 404 maps to NotFoundException
00:00 +2: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/user_repository_test.dart: HttpUserRepository 500 maps to ServerException
00:00 +3: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/user_repository_test.dart: HttpUserRepository SocketException maps to NoConnectionException
00:00 +4: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/users_model_test.dart: UsersModel load returns items from repository
00:00 +5: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/users_model_test.dart: UsersModel load returns items from repository
00:00 +6: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/user_test.dart: User.fromJson parses a valid user
00:00 +7: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/users_model_test.dart: UsersModel NoConnection sets error
00:00 +8: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/users_model_test.dart: UsersModel NoConnection sets error
00:00 +9: /Users/tanzilya/StudioProjects/untitled/pr14/test/features/users/users_screen_test.dart: shows the offline view and Retry
00:00 +10: /Users/tanzilya/StudioProjects/untitled/pr14/test/widget_test.dart: Users screen shows title and new-user action
00:01 +11: All tests passed!
### Layer check
