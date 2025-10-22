{
// Generar email único con timestamp
generarEmailUnico: function() {
return 'qa' + java.lang.System.currentTimeMillis() + '@test.com.br';
},
// Generar nombre aleatorio
generarNombre: function() {
var nombres = ['João', 'Maria', 'Pedro', 'Ana', 'Carlos', 'Lucia', 'Fernando', 'Julia'];
var apellidos = ['Silva', 'Santos', 'Oliveira', 'Souza', 'Costa', 'Pereira', 'Rodrigues'];
var nombre = nombres[Math.floor(Math.random() * nombres.length)];
var apellido = apellidos[Math.floor(Math.random() * apellidos.length)];
return nombre + ' ' + apellido;
},
// Generar usuario completo con datos aleatorios
generarUsuario: function(administrador) {
var self = this;
var adm = administrador || 'false';
return {
nome: self.generarNombre(),
email: self.generarEmailUnico(),
password: 'teste123',
administrador: adm
};
},
// Generar ID aleatorio para pruebas negativas
generarIdAleatorio: function() {
return 'id' + java.lang.System.currentTimeMillis();
},
// Generar password aleatorio
generarPassword: function() {
return 'pass' + java.lang.System.currentTimeMillis();
}
}
