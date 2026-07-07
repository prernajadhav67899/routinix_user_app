import 'package:flutter_application_2/models/user.dart';
import 'package:flutter_application_2/utils/sort_and_filter.dart';
import 'package:flutter_test/flutter_test.dart';

User _buildUser({
  required int id,
  required String companyName,
  required String website,
}) {
  return User(
    id: id,
    name: 'User $id',
    username: 'user$id',
    email: 'user$id@example.com',
    phone: '000-000-0000',
    website: website,
    companyName: companyName,
    address: const Address(street: '', suite: '', city: '', zipcode: ''),
  );
}

void main() {
  group('sortAndFilterUsers', () {
    test('removes users with an empty website field', () {
      final users = [
        _buildUser(id: 1, companyName: 'Zeta Corp', website: 'zeta.com'),
        _buildUser(id: 2, companyName: 'Alpha Inc', website: ''),
      ];

      final result = sortAndFilterUsers(users);

      expect(result.length, 1);
      expect(result.first.id, 1);
    });

    test('sorts remaining users alphabetically by company name', () {
      final users = [
        _buildUser(id: 1, companyName: 'Zeta Corp', website: 'zeta.com'),
        _buildUser(id: 2, companyName: 'Alpha Inc', website: 'alpha.com'),
        _buildUser(id: 3, companyName: 'mid Co', website: 'mid.com'),
      ];

      final result = sortAndFilterUsers(users);

      expect(result.map((u) => u.companyName).toList(),
          ['Alpha Inc', 'mid Co', 'Zeta Corp']);
    });

    test('does not mutate the original list', () {
      final users = [
        _buildUser(id: 1, companyName: 'Zeta Corp', website: 'zeta.com'),
        _buildUser(id: 2, companyName: 'Alpha Inc', website: 'alpha.com'),
      ];
      final originalOrder = users.map((u) => u.id).toList();

      sortAndFilterUsers(users);

      expect(users.map((u) => u.id).toList(), originalOrder);
    });

    test('returns an empty list when all users lack a website', () {
      final users = [
        _buildUser(id: 1, companyName: 'Zeta Corp', website: ''),
        _buildUser(id: 2, companyName: 'Alpha Inc', website: '   '),
      ];

      final result = sortAndFilterUsers(users);

      expect(result, isEmpty);
    });
  });
}