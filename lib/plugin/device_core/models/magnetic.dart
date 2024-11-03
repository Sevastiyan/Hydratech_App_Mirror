class Magnetic {
  final int x;
  final int y;
  final int z;

  Magnetic({
    required this.x,
    required this.y,
    required this.z,
  });

  static List<Magnetic> fromMapToMagneticList(dynamic map) {
    final List<Magnetic> magneticList = [];
    for (var i = 0; i < map['x'].length; i++) {
      final magnetic = Magnetic(x: map['x'][i], y: map['y'][i], z: map['z'][i]);
      magneticList.add(magnetic);
    }

    return magneticList;
  }
}
