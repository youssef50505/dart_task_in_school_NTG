/// The message task 4 prints when the value is null.
const String defaultFallbackMessage =
    'This is a default message because the string is null.';

/// Task 4: use a fallback when a value is missing.
String withFallback(String? value, {String fallback = defaultFallbackMessage}) {
  final String? trimmed = value?.trim();
  if (trimmed == null || trimmed.isEmpty) {
    return fallback;
  }
  return trimmed;
}
