class StudentModel {
  final int id;
  final int numeroCedula;
  final String nombre;
  final String apellido;
  final String carrera;
  final int semestre;
  final int telefono;
  final String email;

  StudentModel({
    required this.id,
    required this.numeroCedula,
    required this.nombre,
    required this.apellido,
    required this.carrera,
    required this.semestre,
    required this.telefono,
    required this.email,
  });

  StudentModel copyWith({
    int? id,
    int? numeroCedula,
    String? nombre,
    String? apellido,
    String? carrera,
    int? semestre,
    int? telefono,
    String? email,
  }) {
    return StudentModel(
      id: id ?? this.id,
      numeroCedula: numeroCedula ?? this.numeroCedula,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      carrera: carrera ?? this.carrera,
      semestre: semestre ?? this.semestre,
      telefono: telefono ?? this.telefono,
      email: email ?? this.email,
    );
  }

  factory StudentModel.fromMap(Map<String, dynamic> map) {
    return StudentModel(
      id: map['id'],
      numeroCedula: map['numeroCedula'],
      nombre: map['nombre'],
      apellido: map['apellido'],
      carrera: map['carrera'],
      semestre: map['semestre'],
      telefono: map['telefono'],
      email: map['email'],
    );
  }
  Map<String, dynamic> toMap() {
    return {      
      'numeroCedula': numeroCedula,
      'nombre': nombre,
      'apellido': apellido,
      'carrera': carrera,
      'semestre': semestre,
      'telefono': telefono,
      'email': email,
    };
  }
}
