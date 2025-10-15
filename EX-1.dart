enum Skill { FLUTTER, DART, OTHER }

class Employee {
  String name;
  double baseSalary;
  List<Skill> skills;
  int yearsOfExperience;
  final address;

  Employee(this.name, this.baseSalary, this.skills, this.yearsOfExperience, this.address);

  String get Name => name;
  String get BaseSalary => baseSalary.toString(); 
  String get Skills => skills.join(', ');
  String get YearsOfExperience => yearsOfExperience.toString();
  String get Address => '${address.street}, ${address.city}, ${address.zipCode}';
  void printDetails() {
    print('Employee: $name\nBase Salary: \$${baseSalary.toStringAsFixed(2)}\nSkills: $skills\nYears of Experience: $yearsOfExperience');
  }
}     


class Address {
  final String street;
  final String city;
  final int zipCode;
  const Address({required this.street, required this.city, required this.zipCode});
}


void main() {
  var emp1 = Employee(
    'Sokea',
    40000,
    [Skill.DART,
    Skill.FLUTTER],
    10,
    Address( street: 'National Road 2', city: 'Takhmao Town', zipCode: 8981),
  );
  emp1.printDetails();
  var emp2 = Employee(
    'Sokha',
    6500,
    [Skill.DART],
    14,
    Address( street: 'National Road 2', city: 'Ksach Kandal', zipCode: 6274),
  );
  emp2.printDetails();

  var emp3 = Employee(
    'Ronan',
    45000,
    [Skill.OTHER],
    12,
    Address (street: 'National Road 2', city: 'Takhmao Town', zipCode: 4567),
  );
  emp3.printDetails();
  }