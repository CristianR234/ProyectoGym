# SAG - Sistema Administrativo Gimnasio

## 🚀 Instalación Rápida

### Requisitos Previos
- **PHP 8.0+** - [Descargar](https://windows.php.net/)
- **Node.js 18+** - [Descargar](https://nodejs.org/)
- **MySQL 5.7+** - [Descargar](https://dev.mysql.com/downloads/mysql/)

### Paso 1: Ejecutar el Instalador

**En Windows:**
- Doble clic en `INSTALAR.bat` O
- Click derecho en `INSTALAR.ps1` → "Ejecutar con PowerShell"

El script automáticamente:
✓ Instala dependencias PHP (composer)
✓ Instala dependencias Frontend (npm)
✓ Genera configuración `.env`
✓ Crea clave de aplicación
✓ Compila assets (CSS/JS)

### Paso 2: Configurar Base de Datos

Editar `.env` con tus credenciales MySQL:

```env
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=sag
DB_USERNAME=root
DB_PASSWORD=tu_contraseña
```

Luego ejecutar:
```bash
php artisan migrate
```

### Paso 3: Iniciar el Servidor

```bash
php artisan serve
```

El servidor estará disponible en: **http://127.0.0.1:8000**

---

## 📋 Credenciales de Acceso

**Usuario de Prueba:**
- Email: `admin@admin.com`
- Contraseña: `admin123`

---

## 🗂️ Estructura del Proyecto

```
SAG-master/
├── app/                 # Código de aplicación
├── config/              # Configuraciones
├── database/            # Migraciones y seeds
├── public/              # Assets compilados (CSS/JS)
├── resources/           # Vistas y assets fuente
├── routes/              # Definición de rutas
├── storage/             # Archivos generados
├── .env                 # Configuración local
├── composer.json        # Dependencias PHP
├── package.json         # Dependencias Frontend
├── INSTALAR.bat         # Instalador Windows
├── INSTALAR.ps1         # Instalador PowerShell
└── artisan              # CLI de Laravel
```

---

## 📚 Rutas Principales

| Ruta | Descripción |
|------|-------------|
| `/` | Página de inicio |
| `/login` | Formulario de login |
| `/admin` | Panel de administrador |
| `/root` | Panel Voyager (super admin) |
| `/user/usuarioscdu` | Gestión de usuarios CDU |

---

## 🛠️ Desarrollo Local

**Compilar assets en tiempo real:**
```bash
npm run watch
```

**Compilar assets para producción:**
```bash
npm run production
```

**Ejecutar migraciones:**
```bash
php artisan migrate
```

**Crear nuevo usuario:**
```bash
php artisan tinker
# Dentro de tinker:
$user = new App\Models\User();
$user->name = 'Nombre';
$user->email = 'email@example.com';
$user->password = bcrypt('contraseña');
$user->save();
```

---

## 🐛 Troubleshooting

### Error: "Could not find driver"
→ Asegúrate de que PHP tiene habilitada la extensión `pdo_mysql`

### Error: "composer command not found"
→ Ejecuta: `php composer.phar install` (en lugar de `composer`)

### Error: "npm command not found"
→ Reinstala Node.js desde https://nodejs.org/

### Error: "Port 8000 is already in use"
→ Ejecuta en puerto diferente: `php artisan serve --port=8001`

---

## 📞 Soporte

Si necesitas ayuda o encuentras bugs, revisa:
- `storage/logs/laravel.log` (logs de la aplicación)
- `resources/views/` (vistas de frontend)
- `app/Http/Controllers/` (lógica de negocio)

---

## 📝 Notas Importantes

- **NO llevar a producción sin cambiar la contraseña del usuario `admin@admin.com`**
- **Cambiar la clave APP_KEY en `.env` en cada instalación**
- **Hacer backup regular de la base de datos**
- **Mantener PHP y Node.js actualizados**

---

## 📦 Archivos a Ignorar (No llevar a otro PC)

```
node_modules/       # Se reinstala con npm install
vendor/             # Se reinstala con composer install
storage/logs/       # Se regenera
storage/framework/  # Se regenera
*.log               # Logs
.DS_Store           # macOS
Thumbs.db           # Windows
```

---

**Versión:** 1.0  
**Última actualización:** Diciembre 2025
