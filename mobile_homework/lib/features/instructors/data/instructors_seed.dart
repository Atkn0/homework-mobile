import '../model/instructor.dart';

class InstructorsSeed {
  static List<Instructor> getInstructors() {
    return [
      Instructor(
        name: 'Ahmet Yılmaz',
        title: 'Prof. Dr.',
        phone: '+90 555 123 4567',
        email: 'ahmet.yilmaz@university.edu',
        course: 'Mobile Programming',
      ),
      Instructor(
        name: 'Ayşe Demir',
        title: 'Doç. Dr.',
        phone: '+90 555 234 5678',
        email: 'ayse.demir@university.edu',
        course: 'Data Structures',
      ),
      Instructor(
        name: 'Mehmet Kaya',
        title: 'Dr. Öğr. Üyesi',
        phone: '+90 555 345 6789',
        email: 'mehmet.kaya@university.edu',
        course: 'Algorithms',
      ),
      Instructor(
        name: 'Fatma Özdemir',
        title: 'Prof. Dr.',
        phone: '+90 555 456 7890',
        email: 'fatma.ozdemir@university.edu',
        course: 'Database Systems',
      ),
      Instructor(
        name: 'Ali Çelik',
        title: 'Doç. Dr.',
        phone: '+90 555 567 8901',
        email: 'ali.celik@university.edu',
        course: 'Software Engineering',
      ),
      Instructor(
        name: 'Zeynep Arslan',
        title: 'Dr. Öğr. Üyesi',
        phone: '+90 555 678 9012',
        email: 'zeynep.arslan@university.edu',
        course: 'Web Development',
      ),
      Instructor(
        name: 'Mustafa Şahin',
        title: 'Prof. Dr.',
        phone: '+90 555 789 0123',
        email: 'mustafa.sahin@university.edu',
        course: 'Artificial Intelligence',
      ),
      Instructor(
        name: 'Elif Yıldız',
        title: 'Doç. Dr.',
        phone: '+90 555 890 1234',
        email: 'elif.yildiz@university.edu',
        course: 'Computer Networks',
      ),
    ];
  }
}

