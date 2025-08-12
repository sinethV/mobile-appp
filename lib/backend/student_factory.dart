import 'package:faker/faker.dart';
import 'package:classroomkindred/models/student.dart';

class StudentFactory {
  static final Faker _faker = Faker();
  
  static List<String> khmerFirstNames = [
    'សុភា', 'រតនា', 'ចន្ទ្រា', 'សុវណ្ណ', 'មករា', 'កុសល', 'ពិសាខ', 'ជេស្តា',
    'សុកញ្ញា', 'ឡេង', 'សុវណ្ណារី', 'ចាន់ដា', 'ល្ហុង', 'កញ្ញា', 'វាសនា', 'ប៊ុនធឿន',
    'សុផាត់', 'មេឃ', 'វិច្ឆិកា', 'ពេជ្រ'
  ];

  static List<String> khmerLastNames = [
    'លី', 'ចាន', 'សុខ', 'ហ៊ាន', 'ឈិន', 'យ៉ែន', 'គឹម', 'ម៉ា',
    'ខៀវ', 'តាំង', 'ថា', 'រស់', 'វ៉ាន់', 'ស៊ិន', 'ផាន់', 'ហុង'
  ];

  static Student createStudent() {
    final khmerFirst = khmerFirstNames[_faker.randomGenerator.integer(khmerFirstNames.length)];
    final khmerLast = khmerLastNames[_faker.randomGenerator.integer(khmerLastNames.length)];
    
    return Student(
      khmerName: '$khmerFirst $khmerLast',
      latinName: '${_faker.person.firstName()} ${_faker.person.lastName()}',
      gender: _faker.randomGenerator.boolean() ? 'Male' : 'Female',
      dateOfBirth: _faker.date.dateTimeBetween(
        DateTime(2000, 1, 1), 
        DateTime(2010, 12, 31)
      ),
      address: _faker.address.streetAddress(),
      telephone: _faker.phoneNumber.us(),
    );
  }

  static List<Student> createStudents(int count) {
    return List.generate(count, (index) => createStudent());
  }

  // Instance methods for compatibility
  List<Student> generateStudents(int count) {
    return createStudents(count);
  }

  Student generateStudent() {
    return createStudent();
  }
}