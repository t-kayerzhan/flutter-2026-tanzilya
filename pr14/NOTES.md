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
