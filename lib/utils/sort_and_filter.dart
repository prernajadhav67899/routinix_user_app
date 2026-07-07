import '../models/user.dart';

/// Logic task required by the assignment:
/// - Removes users whose `website` field is empty.
/// - Sorts the remaining users alphabetically by company name.
/// - Returns the processed list (does not mutate the input list).
List<User> sortAndFilterUsers(List<User> users) {
  final filtered = users
      .where((user) => user.website.trim().isNotEmpty)
      .toList();

  filtered.sort(
    (a, b) => a.companyName.toLowerCase().compareTo(b.companyName.toLowerCase()),
  );

  return filtered;
}