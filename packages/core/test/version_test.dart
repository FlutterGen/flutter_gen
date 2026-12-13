import 'dart:io';

import 'package:flutter_gen_core/version.gen.dart';
import 'package:test/test.dart';
import 'package:yaml/yaml.dart';

void main() {
  test('packageVersion matches the version in pubspec.yaml', () {
    final pubspec = loadYaml(File('pubspec.yaml').readAsStringSync()) as Map;
    expect(packageVersion, equals(pubspec['version']));
  });
}
