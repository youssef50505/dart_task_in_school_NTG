/// Task 8: keep the names longer than [length] letters.
List<String> namesLongerThan(List<String> names, {int length = 4}) =>
    names.where((String name) => name.length > length).toList();
