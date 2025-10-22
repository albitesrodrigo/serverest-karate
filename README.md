# 🚀 Proyecto de Automatización de Pruebas API - ServeRest con Karate

Proyecto de automatización de pruebas de API REST para el sistema [ServeRest](https://serverest.dev) utilizando Karate DSL.

## 📋 Descripción

Este proyecto implementa pruebas automatizadas para el módulo de **Usuarios** de la API ServeRest, cubriendo todas las operaciones CRUD:

- ✅ **GET** /usuarios - Listar usuarios
- ✅ **POST** /usuarios - Registrar usuario
- ✅ **GET** /usuarios/{_id} - Buscar usuario por ID
- ✅ **PUT** /usuarios/{_id} - Actualizar usuario
- ✅ **DELETE** /usuarios/{_id} - Eliminar usuario

## 🛠️ Tecnologías Utilizadas

- **Karate DSL** 1.4.1 - Framework de pruebas de API
- **Java** 17+ - Lenguaje de programación
- **Maven** 3.6+ - Gestor de dependencias y construcción
- **JUnit 5** - Framework de pruebas

## 📁 Estructura del Proyecto

```
serverest-karate/
├── src/
│   └── test/
│       ├── java/
│       │   └── runners/
│       │       └── UsuariosRunner.java      # Runner de pruebas
│       └── resources/
│           ├── features/
│           │   └── usuarios/
│           │       ├── usuarios-listar.feature
│           │       ├── usuarios-registrar.feature
│           │       ├── usuarios-buscar.feature
│           │       ├── usuarios-actualizar.feature
│           │       └── usuarios-eliminar.feature
│           ├── helpers/
│           │   └── data-helper.js           # Utilidades para datos
│           └── schemas/
│               ├── usuario-response.schema.json
│               ├── usuario-lista.schema.json
│               ├── usuario-criado.schema.json
│               └── erro-response.schema.json
├── karate-config.js                         # Configuración global
├── pom.xml                                  # Configuración Maven
└── README.md
```

## 🚦 Prerequisitos

Antes de ejecutar el proyecto, asegúrate de tener instalado:

### Windows
- **Java JDK 17** o superior
  ```powershell
  java -version
  ```
- **Maven 3.6** o superior
  ```powershell
  mvn -version
  ```

### Instalación de prerequisitos (si no los tienes):

**Java JDK 17:**
1. Descarga desde [Oracle JDK](https://www.oracle.com/java/technologies/downloads/) o [OpenJDK](https://adoptium.net/)
2. Instala y configura la variable de entorno `JAVA_HOME`

**Maven:**
1. Descarga desde [Maven Official](https://maven.apache.org/download.cgi)
2. Extrae y configura la variable de entorno `PATH`

## ⚙️ Instalación

1. **Clonar el repositorio**
   ```powershell
   git clone https://github.com/tu-usuario/serverest-karate.git
   cd serverest-karate
   ```

2. **Descargar dependencias**
   ```powershell
   mvn clean install -DskipTests
   ```

## ▶️ Ejecución de Pruebas

### Ejecutar todas las pruebas
```powershell
mvn clean test
```

### Ejecutar pruebas por tags

**Solo pruebas positivas:**
```powershell
mvn test -Dkarate.options="--tags @positivo"
```

**Solo pruebas negativas:**
```powershell
mvn test -Dkarate.options="--tags @negativo"
```

**Por feature específico:**
```powershell
# Listar usuarios
mvn test -Dkarate.options="--tags @listar"

# Registrar usuarios
mvn test -Dkarate.options="--tags @registrar"

# Buscar usuario
mvn test -Dkarate.options="--tags @buscar"

# Actualizar usuario
mvn test -Dkarate.options="--tags @actualizar"

# Eliminar usuario
mvn test -Dkarate.options="--tags @eliminar"
```

### Ejecutar en diferentes ambientes
```powershell
mvn test -Dkarate.env=dev
mvn test -Dkarate.env=qa
```

## 📊 Reportes

Después de ejecutar las pruebas, los reportes se generan automáticamente en:

```
target/karate-reports/karate-summary.html
```

### Abrir el reporte:
```powershell
# Windows
start target\karate-reports\karate-summary.html

# O navega manualmente a la carpeta y abre el archivo HTML
```

El reporte incluye:
- ✅ Resumen de pruebas (pasadas/fallidas)
- 📊 Gráficos de ejecución
- 🕐 Timeline de ejecución
- 📝 Detalles de cada escenario
- 🔍 Request/Response de cada llamada

## 🧪 Casos de Prueba Implementados

### 📝 Listar Usuarios (GET /usuarios)
| Escenario | Tipo | Descripción |
|-----------|------|-------------|
| Obtener lista completa | ✅ Positivo | Lista todos los usuarios con validación de schema |
| Filtrar por nombre | ✅ Positivo | Filtra usuarios por parámetro nombre |
| Filtrar administradores | ✅ Positivo | Filtra solo usuarios administradores |
| Endpoint incorrecto | ❌ Negativo | Valida error 404 con ruta incorrecta |

### ➕ Registrar Usuario (POST /usuarios)
| Escenario | Tipo | Descripción |
|-----------|------|-------------|
| Usuario administrador | ✅ Positivo | Crea usuario admin con datos dinámicos |
| Usuario común | ✅ Positivo | Crea usuario no administrador |
| Email duplicado | ❌ Negativo | Valida error al usar email existente |
| Sin nombre | ❌ Negativo | Valida error al omitir campo nombre |
| Email inválido | ❌ Negativo | Valida error con formato de email incorrecto |

### 🔍 Buscar Usuario (GET /usuarios/{_id})
| Escenario | Tipo | Descripción |
|-----------|------|-------------|
| Buscar por ID existente | ✅ Positivo | Obtiene datos de usuario por ID válido |
| ID inexistente | ❌ Negativo | Valida error 400 con ID que no existe |

### ✏️ Actualizar Usuario (PUT /usuarios/{_id})
| Escenario | Tipo | Descripción |
|-----------|------|-------------|
| Actualizar existente | ✅ Positivo | Modifica datos de usuario existente |
| Crear con PUT | ✅ Positivo | Crea usuario cuando ID no existe |
| Email duplicado | ❌ Negativo | Valida error al actualizar con email existente |

### 🗑️ Eliminar Usuario (DELETE /usuarios/{_id})
| Escenario | Tipo | Descripción |
|-----------|------|-------------|
| Eliminar usuario | ✅ Positivo | Elimina usuario y verifica eliminación |
| ID inexistente | ❌ Negativo | Valida mensaje cuando ID no existe |

**Total de escenarios:** 15 (10 positivos, 5 negativos)

## 🔧 Helpers y Utilidades

El proyecto incluye helpers JavaScript en `data-helper.js`:

| Función | Descripción | Ejemplo |
|---------|-------------|---------|
| `generarEmailUnico()` | Genera emails únicos con timestamp | `qa1634567890@test.com.br` |
| `generarNombre()` | Genera nombres aleatorios | `João Silva` |
| `generarUsuario(admin)` | Genera objeto usuario completo | `{nome, email, password, administrador}` |
| `generarIdAleatorio()` | Genera IDs aleatorios para pruebas | `id1634567890` |
| `generarPassword()` | Genera passwords aleatorios | `pass1634567890` |

### Uso en features:
```gherkin
* def dataHelper = read('classpath:helpers/data-helper.js')
* def usuario = dataHelper.generarUsuario('true')
* def email = dataHelper.generarEmailUnico()
```

## 📐 Validaciones de Schema JSON

El proyecto implementa validaciones de schema JSON para garantizar la estructura de las respuestas:

| Schema | Propósito | Validaciones |
|--------|-----------|--------------|
| `usuario-response.schema.json` | Respuesta de usuario individual | Tipos de datos, campos requeridos, formato email |
| `usuario-lista.schema.json` | Lista de usuarios | Array de usuarios, cantidad |
| `usuario-criado.schema.json` | Usuario creado exitosamente | Mensaje y ID de creación |
| `erro-response.schema.json` | Respuestas de error | Mensaje de error |

### Ejemplo de validación:
```gherkin
Then match response == read('classpath:schemas/usuario-criado.schema.json')
```

## 🎯 Configuración

### karate-config.js
Archivo de configuración global que define:
- URL base de la API
- Timeouts de conexión y lectura
- Configuración de logs y reportes

```javascript
{
  baseUrl: "https://serverest.dev",
  connectTimeout: 15000,
  readTimeout: 20000
}
```

## 📈 Mejores Prácticas Implementadas

✅ **Data Driven Testing** - Uso de helpers para generar datos dinámicos  
✅ **Schema Validation** - Validación de estructura JSON  
✅ **Tags Organization** - Organización por tags (@positivo, @negativo)  
✅ **Background Sections** - Reutilización de configuración común  
✅ **Assertions Detalladas** - Validaciones específicas de cada campo  
✅ **Clean Code** - Código legible y bien estructurado  

## 🐛 Debugging

### Ver logs detallados:
```powershell
mvn test -X
```

### Ejecutar un solo escenario:
```powershell
mvn test -Dkarate.options="--name 'Registrar usuario administrador'"
```

### Ver request/response en consola:
Los logs ya están habilitados en `karate-config.js`:
```javascript
karate.configure("logPrettyResponse", true);
```

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agregar nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

## 📝 Convenciones del Proyecto

- **Features:** Nombres descriptivos en español
- **Tags:** `@positivo`, `@negativo`, `@{operacion}`
- **Variables:** Nombres descriptivos en español
- **Commits:** Mensajes claros y descriptivos

## 🔗 Links Útiles

- [Documentación ServeRest API](https://serverest.dev)
- [ServeRest Swagger/OpenAPI](https://serverest.dev/swagger)
- [Documentación Karate DSL](https://karatelabs.github.io/karate/)
- [Karate GitHub](https://github.com/karatelabs/karate)
- [JSON Schema Documentation](https://json-schema.org/)

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver archivo LICENSE para más detalles.

## 👤 Autor

**Tu Nombre**
- GitHub: [@tu-usuario](https://github.com/tu-usuario)
- LinkedIn: [Tu Perfil](https://linkedin.com/in/tu-perfil)

## 🙏 Agradecimientos

- [ServeRest](https://serverest.dev) - API de pruebas gratuita
- [Karate DSL](https://karatelabs.github.io/karate/) - Framework de testing

---

⭐ **Si este proyecto te fue útil, considera darle una estrella!** ⭐

## 📞 Soporte

Si encuentras algún problema o tienes preguntas:
1. Revisa los [Issues existentes](https://github.com/tu-usuario/serverest-karate/issues)
2. Crea un nuevo Issue con detalles del problema
3. Incluye logs y pasos para reproducir el error
