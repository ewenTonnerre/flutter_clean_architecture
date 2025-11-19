import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String email;
  final String firstName;
  final String lastName;

  const User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
  });

  const User.empty()
      : this(
          id: 0,
          email: '_empty.email',
          firstName: '_empty.firstName',
          lastName: '_empty.lastName',
        );

  @override
  List<Object?> get props => [id, email, firstName, lastName];
}
