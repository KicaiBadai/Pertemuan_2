class AppModel {
  int _nilai = 0;

  int get nilai => _nilai;

  void tambah() {
    _nilai++;
  }

  void kurang() {
    _nilai--;
  }

  void reset() {
    _nilai = 0;
  }

  bool get isNol => _nilai == 0;
  bool get isPositif => _nilai > 0;
  bool get isNegatif => _nilai < 0;
}
