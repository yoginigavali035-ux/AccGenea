enum MembershipStatus {
  none,
  pending,
  approved;

  static MembershipStatus parse(Object? value) =>
      values.asNameMap()[value] ?? none;
}

enum LifeStatus { alive, deceased }

/// The backend stores an unspecified gender as an empty string.
enum Gender {
  unspecified('', 'Unspecified'),
  female('female', 'Female'),
  male('male', 'Male'),
  other('other', 'Other');

  const Gender(this.value, this.label);
  final String value;
  final String label;

  static Gender parse(Object? value) =>
      values.firstWhere((g) => g.value == value, orElse: () => unspecified);
}

enum ParentType {
  biological('Biological'),
  adoptive('Adoptive'),
  step('Step');

  const ParentType(this.label);
  final String label;

  static ParentType parse(Object? value) =>
      values.asNameMap()[value] ?? biological;
}

enum RelativeRelation {
  father('Father'),
  mother('Mother'),
  spouse('Spouse'),
  brother('Brother'),
  sister('Sister'),
  child('Child');

  const RelativeRelation(this.label);
  final String label;

  bool get isSibling => this == brother || this == sister;
  bool get usesParentType => this == father || this == mother || this == child;
}
