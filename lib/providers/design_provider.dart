import 'package:flutter/material.dart';
import '../models/design.dart';

class DesignProvider extends ChangeNotifier {
  final List<Design> _designs = [
    const Design(id: 1, title: 'First Meme', text: 'When code compiles on first try'),
    const Design(id: 2, title: 'Birthday Post', text: 'Happy Birthday to my best friend!'),
    const Design(id: 3, title: 'Motivational Quote', text: 'Keep going, you are doing great!'),
    const Design(id: 4, title: 'Sale Banner', text: '50% OFF Super Weekend Sale!'),
  ];

  List<Design> get designs => List.unmodifiable(_designs);
  int get totalMemesCount => _designs.length;

  void addDesign(Design design) {
    _designs.insert(0, design);
    notifyListeners();
  }

  void removeDesign(int id) {
    _designs.removeWhere((d) => d.id == id);
    notifyListeners();
  }
}
