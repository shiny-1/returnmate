# ReturnMate

Track shopping orders, return deadlines and refunds in one place.

## Project structure
- [Flutter frontend](frontend/README.md)
- [Spring Boot backend workspace](backend/README.md)
- [API contract](docs/API_CONTRACT.md)

## Run frontend
Install Flutter, then:
```bash
cd frontend
flutter create --project-name returnmate .
flutter pub get
flutter run
```
Demo mode is enabled by default. Preserve the supplied lib files and pubspec.yaml when generating platform scaffolding. Demo data is temporary. The starter has not been compile-tested.

The backend is intentionally left for independent implementation.
