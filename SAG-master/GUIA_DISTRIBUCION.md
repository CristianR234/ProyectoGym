# 📦 GUÍA DE DISTRIBUCIÓN - SAG

## ¿Qué Hacer Para Llevar a Otro Computador?

---

## 1️⃣ PREPARAR EL PROYECTO PARA ENTREGAR

### Archivos/Carpetas que SÍ debes llevar:

```
✓ app/
✓ bootstrap/
✓ config/
✓ database/
✓ public/
✓ resources/
✓ routes/
✓ storage/ (crear carpeta vacía)
✓ artisan
✓ composer.json
✓ composer.phar
✓ package.json
✓ .env.example
✓ INSTALAR.bat
✓ INSTALAR.ps1
✓ LEEME.md
✓ readme.md
```

### Archivos/Carpetas que NO debes llevar:

```
✗ vendor/          (se reinstala automáticamente)
✗ node_modules/    (se reinstala automáticamente)
✗ .env             (se crea nuevo en instalación)
✗ storage/logs/    (se genera automáticamente)
✗ storage/cache/   (se genera automáticamente)
✗ .git/            (opcional)
✗ *.log            (archivos de log)
```

---

## 2️⃣ EMPAQUETAR EL PROYECTO

### Opción A: Comprimir en ZIP
1. Haz click derecho en la carpeta `SAG-master`
2. Selecciona "Enviar a" → "Carpeta comprimida (ZIP)"
3. Envía el archivo `SAG-master.zip`

### Opción B: Usar Git (Recomendado)
```bash
git init
git add .
git commit -m "SAG v1.0"
# Luego clonar en otro PC con:
# git clone <url-del-repositorio>
```

---

## 3️⃣ INSTALAR EN OTRO COMPUTADOR

### El usuario debe tener:
- **PHP 8.0+** instalado y en PATH
- **Node.js 18+** instalado y en PATH  
- **MySQL 5.7+** con un servidor ejecutándose

### Pasos de Instalación:

#### Paso 1: Extraer y Abrir
```
1. Descomprime el ZIP (o clona el repo git)
2. Abre la carpeta SAG-master
```

#### Paso 2: Ejecutar Instalador (Automático ✨)
**Windows 10/11 - Opción A (Más Fácil):**
- Doble clic en `INSTALAR.bat`
- Espera a que termine

**Windows - Opción B (PowerShell):**
```powershell
# Click derecho en INSTALAR.ps1
# Selecciona "Ejecutar con PowerShell"
```

**macOS/Linux:**
```bash
chmod +x INSTALAR.sh
./INSTALAR.sh
```

#### Paso 3: Configurar Base de Datos (Manual ⚙️)
Abre el archivo `.env` (se creó automáticamente) y ajusta:

```env
DB_HOST=127.0.0.1        # Host de MySQL
DB_PORT=3306             # Puerto (por defecto 3306)
DB_DATABASE=sag          # Nombre de la BD
DB_USERNAME=root         # Usuario de MySQL
DB_PASSWORD=tu_password  # Contraseña
```

#### Paso 4: Crear Base de Datos (Manual ⚙️)
Opción A - Usando MySQL CLI:
```bash
mysql -u root -p
CREATE DATABASE sag;
EXIT;
```

Opción B - Usando phpMyAdmin:
1. Abre http://localhost/phpmyadmin
2. Crea nueva BD llamada `sag`

Opción C - Automático con script PHP:
```bash
php scripts/create_db.php
```

#### Paso 5: Ejecutar Migraciones (Manual ⚙️)
```bash
php artisan migrate
```

#### Paso 6: Importar Datos (Opcional)
Si tienes un backup (sag-sys_backup.sql):
```bash
php scripts/import_backup.php
```

#### Paso 7: Iniciar Servidor ▶️
```bash
php artisan serve
```

**Resultado:**
```
Starting Laravel development server: http://127.0.0.1:8000
```

---

## 4️⃣ ACCEDER AL SISTEMA

1. Abre tu navegador
2. Ve a: **http://127.0.0.1:8000**
3. Inicia sesión con:
   - Email: `admin@admin.com`
   - Contraseña: `admin123`

---

## 📋 CHECKLIST DE VERIFICACIÓN

```
□ PHP 8.0+ instalado (php --version)
□ Node.js 18+ instalado (node --version)
□ MySQL corriendo (conectarse exitosamente)
□ .env configurado con credenciales correctas
□ Instalador ejecutado sin errores
□ Base de datos creada
□ Migraciones completadas
□ Servidor iniciado
□ Se carga http://127.0.0.1:8000
□ Login funciona con admin@admin.com / admin123
```

---

## 🆘 SOLUCIONAR PROBLEMAS

### "PHP no encontrado"
**Causa:** PHP no está en variables de entorno  
**Solución:**
1. Abre terminal
2. Ejecuta: `php --version`
3. Si no funciona, reinstala PHP
4. En instalación, marca "Add to PATH"

### "Node not found"
**Causa:** Node.js no está en PATH  
**Solución:**
1. Reinstala Node.js desde https://nodejs.org
2. Asegúrate de marcar "Add to PATH" durante instalación
3. Reinicia tu computador

### "SQLSTATE[HY000]: General error: 2006 MySQL server has gone away"
**Causa:** MySQL no está ejecutándose  
**Solución:**
```bash
# En Windows, ejecuta MySQL:
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld"

# O usa XAMPP/WAMP para iniciar MySQL automáticamente
```

### "Class not found" o "Migration table not found"
**Causa:** Migraciones no ejecutadas  
**Solución:**
```bash
php artisan migrate
```

### "Port 8000 already in use"
**Causa:** Otro servicio usa el puerto 8000  
**Solución:**
```bash
php artisan serve --port=8001
# Luego accede a: http://127.0.0.1:8001
```

### "Permissions denied" en Linux/Mac
**Solución:**
```bash
chmod -R 755 storage bootstrap/cache
chmod -R 777 storage bootstrap/cache
```

---

## 🚀 PRODUCCIÓN (Si decides lanzar a producción)

### Cambios Importantes:
```env
APP_ENV=production
APP_DEBUG=false
```

### Asegurar:
1. **Cambiar contraseña del admin**
   ```bash
   php artisan tinker
   $user = App\Models\User::find(16);
   $user->password = bcrypt('nueva_contraseña_fuerte');
   $user->save();
   ```

2. **Generar nueva APP_KEY**
   ```bash
   php artisan key:generate
   ```

3. **Compilar assets para producción**
   ```bash
   npm run production
   ```

4. **Hacer backup de base de datos**
   ```bash
   mysqldump -u root -p sag > backup_$(date +%Y%m%d).sql
   ```

---

## 📞 RESUMEN RÁPIDO

| Acción | Comando |
|--------|---------|
| Instalar | Doble clic en `INSTALAR.bat` |
| Configurar BD | Editar `.env` |
| Crear BD | `php scripts/create_db.php` |
| Migraciones | `php artisan migrate` |
| Importar backup | `php scripts/import_backup.php` |
| Iniciar servidor | `php artisan serve` |
| Acceder | http://127.0.0.1:8000 |

---

**¡Listo! Ahora cualquier persona puede instalar SAG sin problemas.** ✨
