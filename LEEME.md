# Panel de Novedades: puesta en línea (GitHub Pages + Supabase)

Archivos de esta carpeta:

| Archivo | Para qué sirve |
|---|---|
| `index.html` | La aplicación |
| `config.js` | **El único archivo que hay que editar**: URL y clave de Supabase |
| `supabase.js` | Librería de Supabase (incluida, no depende de otros sitios) |
| `manifest.json`, `sw.js`, `icon-*.png` | Permiten instalarla como app en el celular y abrirla sin conexión |
| `supabase.sql` | Crea las tablas y las reglas de seguridad (se usa una sola vez) |

## Paso 1 · Crear el proyecto en Supabase
1. Entrar a supabase.com → **Start your project** → crear la cuenta.
2. **New project**: nombre `panel-novedades`, una contraseña de base de datos fuerte (guardala), región **South America (São Paulo)**.
3. Esperar 1–2 minutos a que termine de crearse.

## Paso 2 · Crear las tablas
1. Menú izquierdo → **SQL Editor** → **New query**.
2. Abrir `supabase.sql`, copiar todo, pegarlo y apretar **Run**. Tiene que decir *Success*.

## Paso 3 · Crear tu usuario y cerrar el registro
1. **Authentication → Users → Add user → Create new user**: tu correo y una contraseña. Marcar **Auto Confirm User**.
2. **Authentication → Sign In / Providers**: desactivar **Allow new users to sign up** y guardar.
   Así nadie más puede crearse una cuenta.

## Paso 4 · Copiar la URL y la clave
1. **Project Settings → API Keys**: copiar la **Publishable key** (`sb_publishable_…`). Si solo ves claves "legacy", usá la **anon public**.
2. La **URL del proyecto** está en **Project Settings → Data API** (o en el botón **Connect**): `https://xxxxx.supabase.co`.
3. Abrir `config.js` con el Bloc de notas y pegar los dos valores donde dice `PEGAR_AQUI…`.

⚠️ Nunca pegues la clave **secret** ni la **service_role**.

## Paso 5 · Publicar en GitHub Pages
1. En github.com → **New repository** → nombre `panel-novedades` → **Public** → *Create*.
2. **Add file → Upload files** → arrastrar **todos** los archivos de esta carpeta (con `config.js` ya editado) → **Commit changes**.
3. **Settings → Pages** → *Source*: **Deploy from a branch** → Branch **main**, carpeta **/(root)** → *Save*.
4. En 1–2 minutos queda en: `https://TU-USUARIO.github.io/panel-novedades/`

El repositorio público muestra el código, **no tus datos**: los datos están en Supabase y solo se ven con tu usuario y contraseña.

## Paso 6 · Instalar en el celular
- **Android (Chrome):** abrir la dirección → menú ⋮ → **Agregar a la pantalla principal** / **Instalar app**.
- **iPhone (Safari):** abrir la dirección → botón Compartir → **Agregar a inicio**.

## Paso 7 · Pasar los datos que ya cargaste (si usaste la versión de la PC)
En la versión vieja: Configuración → **Exportar respaldo (.json)**.
En la nueva: Configuración → **Restaurar respaldo…** → elegir ese archivo.

## Cómo funciona
- **Sincronización:** cada cambio se sube solo en menos de un segundo. El indicador de arriba muestra 🟢 sincronizado, 🟡 guardando, 🔴 sin conexión.
- **Sin internet:** podés seguir cargando. Los cambios quedan en el equipo y se suben al volver la conexión.
- **Dos equipos a la vez:** si modificaste lo mismo en el celular sin conexión y en la PC, la app te pregunta con qué versión quedarte.
- **Respaldos automáticos:** una copia por día en la nube (últimos 60 días), restaurables desde Configuración.
- **Cerrar sesión** borra los datos guardados en ese equipo. Usalo si entraste desde una PC compartida.

## Para tener en cuenta
- Los proyectos gratuitos de Supabase **se pausan tras 7 días sin uso**. Usándolo a diario no pasa. Si se pausa, se reactiva desde el panel de Supabase con **Restore**.
- No cargar información clasificada ni diagnósticos médicos (solo fechas y n.º de parte).
- Para actualizar la app más adelante: subir el `index.html` nuevo al repositorio (Add file → Upload files) y reemplazar.
