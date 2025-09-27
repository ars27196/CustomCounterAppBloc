#!/bin/bash

echo "🔍 Running Code Quality Analysis..."
echo "=================================="

# Run Flutter analyze
echo "📊 Running Flutter Analyze..."
flutter analyze --no-fatal-infos > analysis_report.txt 2>&1
echo "✅ Analysis complete. Report saved to analysis_report.txt"

# Run tests with coverage
echo "🧪 Running Tests with Coverage..."
flutter test --coverage
echo "✅ Tests complete. Coverage report generated."

# Generate HTML coverage report if lcov is available
if command -v genhtml &> /dev/null; then
    echo "📈 Generating HTML Coverage Report..."
    genhtml coverage/lcov.info -o coverage/html --quiet
    echo "✅ HTML coverage report generated in coverage/html/"
else
    echo "⚠️  genhtml not found. Install lcov to generate HTML coverage reports."
fi

# Count lines of code
echo "📏 Counting Lines of Code..."
echo "Dart Files:" > metrics.txt
find lib -name "*.dart" -exec wc -l {} + | tail -1 >> metrics.txt
echo "Test Files:" >> metrics.txt
find test -name "*.dart" -exec wc -l {} + | tail -1 >> metrics.txt

# Count files
echo "📁 File Count:" >> metrics.txt
echo "Dart Files: $(find lib -name "*.dart" | wc -l)" >> metrics.txt
echo "Test Files: $(find test -name "*.dart" | wc -l)" >> metrics.txt

# Count dependencies
echo "📦 Dependencies:" >> metrics.txt
grep -c "dependencies:" pubspec.yaml >> metrics.txt || echo "0" >> metrics.txt

echo "✅ Metrics saved to metrics.txt"
echo "=================================="
echo "📊 Code Quality Analysis Complete!"
echo "Check the following files for detailed reports:"
echo "- analysis_report.txt (Static analysis)"
echo "- metrics.txt (Basic metrics)"
echo "- coverage/ (Test coverage)"
