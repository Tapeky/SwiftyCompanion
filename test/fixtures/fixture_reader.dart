import 'dart:io';

/// Helper class to read JSON fixtures for testing
String fixture(String name) => File('test/fixtures/$name').readAsStringSync();
