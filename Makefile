APP_NAME=vernon_store_analysis_dashboard

.PHONY: get run run-dev run-web clean test analyze gen help

## Setup
get:
	@echo "Installing dependencies..."
	flutter pub get

## Run
run:
	@echo "Running app in development mode..."
	flutter run

run-dev:
	@echo "Running app with dev configuration..."
	flutter run --dart-define=ENV=dev

run-web:
	@echo "Running app on web platform..."
	flutter run -d chrome

run-android:
	@echo "Running app on Android..."
	flutter run -d android

run-ios:
	@echo "Running app on iOS..."
	flutter run -d ios

## Build
build-apk:
	@echo "Building APK release..."
	flutter build apk --release

build-aab:
	@echo "Building App Bundle..."
	flutter build appbundle --release

build-ios:
	@echo "Building iOS app..."
	flutter build ios --release

build-web:
	@echo "Building web app..."
	flutter build web --release

## Testing
test:
	@echo "Running tests..."
	flutter test

test-coverage:
	@echo "Running tests with coverage..."
	flutter test --coverage

## Code Quality
analyze:
	@echo "Analyzing code..."
	flutter analyze

lint:
	@echo "Checking lint issues..."
	dart fix --dry-run

fix:
	@echo "Fixing lint issues..."
	dart fix --apply

## Code Generation
gen:
	@echo "Generating code (freezed, json_serializable)..."
	flutter pub run build_runner build --delete-conflicting-outputs

gen-watch:
	@echo "Watching for code generation..."
	flutter pub run build_runner watch --delete-conflicting-outputs

## Utilities
clean:
	@echo "Cleaning project..."
	flutter clean
	flutter pub get

upgrade:
	@echo "Upgrading dependencies..."
	flutter pub upgrade

help:
	@echo "Available commands:"
	@echo "  make get           - Install dependencies"
	@echo "  make run           - Run app (dev mode)"
	@echo "  make run-dev       - Run with dev configuration"
	@echo "  make run-web       - Run on web"
	@echo "  make run-android   - Run on Android"
	@echo "  make run-ios       - Run on iOS"
	@echo "  make test          - Run unit tests"
	@echo "  make analyze       - Analyze code"
	@echo "  make lint          - Check lint issues"
	@echo "  make fix           - Fix lint issues"
	@echo "  make gen           - Generate code"
	@echo "  make gen-watch     - Watch code generation"
	@echo "  make clean         - Clean and reinstall"
	@echo "  make help          - Show this help message"
