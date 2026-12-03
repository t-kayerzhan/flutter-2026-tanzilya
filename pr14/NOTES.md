# Practice 13 - Where Things Go

## Feature-first Architecture

Practice 12 already used core and features folders.
In Practice 13, independent classes and widgets were moved
into separate files.

## Dependency Injection

The arrange step cannot be written for a model that creates
its own repository because we cannot inject a fake repository
to control the result or simulate an error.

## Repository Interface

UserRepository defines the repository contract.
HttpUserRepository uses the real API.
FakeUserRepository returns local test data without the Internet.

## Widget Extraction

Separate widgets can have const constructors and their own
rebuild scopes. They can appear in DevTools and be tested separately.

## Stack Trace Experiment

Invalid input:
"lat": -37.3159

Expected input:
"lat": "-37.3159"

Actual stack trace:

Unhandled Exception: type 'double' is not a subtype of type 'String' in type cast
#0 new Geo.fromJson (package:pr11/features/users/geo.dart:7:35)
#1 FakeUserRepository.getAll (package:pr11/features/users/demo/fake_user_repository.dart:49:9)
<asynchronous suspension>
#2 UsersModel.load (package:pr11/features/users/users_model.dart:30:22)
<asynchronous suspension>

Message: A double cannot be cast to a String.

First frame: Geo.fromJson, geo.dart, line 7, column 35.

Path: UsersModel.load -> FakeUserRepository.getAll -> Geo.fromJson.

The asynchronous suspension indicates an asynchronous boundary.

Geo.fromJson is the correct place to detect the invalid type,
but the repository is the correct place to handle the error
because it is responsible for server responses.

## Bug Fix

The HTTP repository rejects invalid latitude data and returns
a BadResponseException instead of allowing an unhandled TypeError.

Regression tests verify the invalid data type and repository
exception mapping.

## Testing

11 automated tests passed.

Tests cover JSON parsing, model loading, connection errors,
HTTP status codes, offline UI, Retry and invalid latitude.

## Conclusion

I learned how to organize Flutter applications, inject
dependencies, test application logic, extract widgets
and investigate errors using stack traces.

## Practice 14 - Release signing certificate
Signer #1 certificate DN: CN=Tanzilya Kayerzhan, OU=Mobile Development, O=KBTU, L=Almaty, ST=Almaty, C=KZ
Signer #1 certificate SHA-256 digest: 35c0d3ad0c2f77463d03aee32868e67d744e376b40eca045a2a9b1e9663ac144
Signer #1 certificate SHA-1 digest: 5c388ee2e65931154795e8d49cfe3375c8b3afa0
Signer #1 certificate MD5 digest: b129269e6c71ed345114410d8df62721

## Practice 14 - Release signing certificate
Signer #1 certificate DN: CN=Tanzilya Kayerzhan, OU=Mobile Development, O=KBTU, L=Almaty, ST=Almaty, C=KZ
Signer #1 certificate SHA-256 digest: 35c0d3ad0c2f77463d03aee32868e67d744e376b40eca045a2a9b1e9663ac144
Signer #1 certificate SHA-1 digest: 5c388ee2e65931154795e8d49cfe3375c8b3afa0
Signer #1 certificate MD5 digest: b129269e6c71ed345114410d8df62721

## Debug APK size
-rw-r--r--@ 1 tanzilya  staff   155M Dec  3 09:18 build/app/outputs/flutter-apk/app-debug.apk

## Application Version

In version 1.0.1+2, 1.0.1 is the version name visible to users.
2 is the build number used by the application store.
The build number must increase with every new store upload.

## Signing Key Security

A signing key identifies the application developer.
If another person obtains the key, its password and the same
application ID, they can sign unauthorized application updates.

Google Play App Signing manages the application signing key
and separates it from the developer's upload key.

Git history can be cleaned using git filter-repo and a force push.
An exposed signing key must also be treated as compromised.

## Environments

Local is used for development.
Staging is used for testing.
Production is used for the final release.

Dart defines provide configuration at build time.
SharedPreferences stores runtime settings.

## Obfuscation

Obfuscation makes Dart symbol names difficult to understand.
Debug symbols are needed to decode obfuscated stack traces.

Example command:

flutter symbolize -i crash.txt -d app.android-arm64.symbols

The symbols must be archived together with the exact APK build.

## APK and AAB

APK is an Android installation file.
AAB is an Android App Bundle used for Google Play distribution.
An AAB cannot be installed directly like an APK.

## Final Release APK Size
-rw-r--r--@ 1 tanzilya  staff    17M Dec  3 09:23 releases/1.0.1+2/app-arm64-v8a-release.apk
