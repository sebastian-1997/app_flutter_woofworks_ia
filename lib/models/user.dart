class Usuario {
  String email;
  String nombres;
  String apellidos;
  String birth;
  String password;
  String pais;
  String departamento;
  String municipio;
  String direccion;
  String telefono;
  String genero;
  String? accessToken;
  String? refreshToken;
  Usuario(
      {required this.email,
      required this.nombres,
      required this.apellidos,
      required this.birth,
      required this.password,
      required this.pais,
      required this.departamento,
      required this.municipio,
      required this.direccion,
      required this.telefono,
      required this.genero,
      this.accessToken,
      this.refreshToken});

  factory Usuario.fromJson(Map json) {
    return Usuario(
        email: json["email"],
        nombres: json["nombres"],
        apellidos: json["apellidos"],
        birth: json["fecha_nacimiento"],
        password: json["password"],
        pais: json["pais"],
        departamento: json["departamento"],
        municipio: json["municipio"],
        direccion: json["direccion"],
        telefono: json["telefono"],
        genero: json["genero"],
        accessToken: json["accessToken"],
        refreshToken: json["refreshToken"]);
  }
}
