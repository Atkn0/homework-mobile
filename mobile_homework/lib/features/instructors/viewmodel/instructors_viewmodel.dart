import 'package:flutter/material.dart';
import '../model/instructor.dart';
import '../data/instructors_seed.dart';

class InstructorsViewModel extends ChangeNotifier {
  List<Instructor> _instructors = [];
  bool _isLoading = false;

  List<Instructor> get instructors => _instructors;
  bool get isLoading => _isLoading;

  InstructorsViewModel() {
    loadInstructors();
  }

  void loadInstructors() {
    _isLoading = true;
    notifyListeners();

    _instructors = InstructorsSeed.getInstructors();

    _isLoading = false;
    notifyListeners();
  }
}

