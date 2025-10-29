import 'package:flutter/material.dart';
import '../model/classroom.dart';
import '../data/classrooms_seed.dart';

class InfrastructureViewModel extends ChangeNotifier {
  List<Classroom> _classrooms = [];
  bool _isLoading = false;

  List<Classroom> get classrooms => _classrooms;
  bool get isLoading => _isLoading;

  InfrastructureViewModel() {
    loadClassrooms();
  }

  void loadClassrooms() {
    _isLoading = true;
    notifyListeners();

    _classrooms = ClassroomsSeed.getClassrooms();

    _isLoading = false;
    notifyListeners();
  }
}

