# Matemódulos · Servidor de ejercicios de matemáticas

Plataforma web **modular** para practicar matemáticas: cada usuario inicia
sesión, elige un módulo y resuelve ejercicios con corrección automática. Los
administradores pueden crear temas y ejercicios desde la propia web.

Stack 100 % gratuito para empezar:

- **Next.js 15** (App Router, Server Actions, TypeScript)
- **Supabase** (PostgreSQL + autenticación con correo y contraseña)
- **Vercel** o **Netlify** (hosting)
- **KaTeX** para renderizar fórmulas LaTeX
- **Tailwind CSS** para los estilos

---

## Funcionalidades

- Registro e inicio de sesión con correo y contraseña.
- Roles de **estudiante** y **administrador**.
- Módulos (temas) publicados o en borrador.
- Ejercicios de **opción múltiple** y **respuesta numérica** con tolerancia.
- Corrección en el servidor: el navegador nunca recibe la respuesta correcta
  antes de responder.
- Progreso por usuario: ejercicios resueltos, puntaje, nota y precisión.
- Panel de administración para crear/editar módulos y agregar/eliminar
  ejercicios.
- **Puntaje por intento**: acierto al 1.er intento = 1,0; 2.º = 0,8; 3.er
  = 0,5; 4.º o más = 0. Cada ejercicio se cierra al acertar o al agotar los 4
  intentos.
- **Un ejercicio a la vez**: el estudiante ve únicamente el ejercicio que debe
  resolver y avanza al siguiente al acertar o cerrar el actual.
- **Grupos de estudiantes**: asigna módulos a un grupo y limita su visibilidad
  únicamente a los miembros del grupo. Cada estudiante pertenece a un solo
  grupo.
- **Guía de práctica en PDF**: antes de comenzar un módulo, el estudiante puede
  descargar la misma cantidad de ejercicios que verá, pero de otra selección del
  banco, con formato de documento académico.
- **Evaluaciones PDF** desde administración: selección de módulos o grupos,
  cantidad de ejercicios por prueba, varias versiones en un mismo PDF y
  solucionario descargable por separado, con el mismo formato de las guías.
- **Exportación de notas** de un grupo en CSV compatible con Excel (nota de 0 a
  10, puntaje y porcentaje).
- **Reasignaciones**: cuando un estudiante termina un módulo, el docente puede
  reasignárselo con ejercicios diferentes y se conserva la mejor nota entre
  rondas.
- **Límites de tiempo** opcionales por módulo y por pregunta, controlados en el
  servidor.
- Fórmulas matemáticas con sintaxis LaTeX: `$x^2 + 1$` o `$$...$$`.
- Seguridad con **Row Level Security (RLS)** en PostgreSQL.

---

## Requisitos

- [Node.js 20 LTS o superior](https://nodejs.org/) (incluye npm).
- Una cuenta gratuita en [Supabase](https://supabase.com/).
- Una cuenta gratuita en [Vercel](https://vercel.com/) para publicar.
- Git (opcional, para desplegar desde GitHub).

---

## Puesta en marcha local

### 1. Crear el proyecto en Supabase

1. Entra en [supabase.com](https://supabase.com/) y crea un proyecto nuevo
   (elige la región más cercana y guarda la contraseña de la base de datos).
2. Espera a que termine la provisión.

### 2. Crear las tablas

1. En el panel de Supabase abre **SQL Editor → New query**.
2. Copia y ejecuta el contenido de [`supabase/schema.sql`](supabase/schema.sql).
3. Opcionalmente, ejecuta [`supabase/seed.sql`](supabase/seed.sql) para cargar
   el módulo de ejemplo **Álgebra básica** con 4 ejercicios.
4. Opcionalmente, ejecuta
   [`supabase/seed-factorizacion.sql`](supabase/seed-factorizacion.sql) para
   cargar el módulo **Factorización** con 14 ejercicios y variantes por
   estudiante.
5. Opcionalmente, ejecuta
   [`supabase/seed-factorizacion-100.sql`](supabase/seed-factorizacion-100.sql)
   para cargar el módulo **Factorización · 100 ejercicios**, con 100 ejercicios
   cuyas respuestas son siempre números enteros.
6. Opcionalmente, ejecuta
   [`supabase/seed-trigonometria-100.sql`](supabase/seed-trigonometria-100.sql)
   para cargar el módulo **Trigonometría · 100 ejercicios**, dedicado a
   triángulos rectángulos y aplicaciones.
7. Opcionalmente, ejecuta
   [`supabase/seed-decimales-fracciones-100.sql`](supabase/seed-decimales-fracciones-100.sql)
   para cargar el módulo **Decimales a fracciones · 100 ejercicios**.
8. Opcionalmente, ejecuta
   [`supabase/seed-funciones-trigonometricas-100.sql`](supabase/seed-funciones-trigonometricas-100.sql)
   para cargar el módulo **Funciones trigonométricas · 100 ejercicios**, con
   solo seno y coseno, desplazamientos y aplicaciones.

> **Si ya tenías la base de datos creada** antes de las variantes por
> estudiante, ejecuta una vez
> [`supabase/migration-student-variants.sql`](supabase/migration-student-variants.sql)
> antes del seed de factorización.
>
> **Si tu base de datos ya existía antes de los grupos y los tiempos**, ejecuta
> una vez
> [`supabase/migration-groups-timing.sql`](supabase/migration-groups-timing.sql).
> Ese archivo agrega grupos, correos, sesiones de tiempo y las políticas de
> acceso. No borra datos existentes.
>
> **Visibilidad estricta por grupos (obligatorio):** ejecuta también
> [`supabase/migration-module-visibility.sql`](supabase/migration-module-visibility.sql).
> A partir de ese cambio, un módulo que no esté asignado a ningún grupo no lo ve
> ningún estudiante.
>
> **Reasignaciones (obligatorio si ya tenías la base creada):** ejecuta
> [`supabase/migration-reasignaciones.sql`](supabase/migration-reasignaciones.sql).
> Agrega la ronda de cada intento y la tabla `module_rounds`. No borra datos.
>
> **Un grupo por estudiante (obligatorio si ya tenías grupos):** ejecuta
> [`supabase/migration-un-grupo-por-estudiante.sql`](supabase/migration-un-grupo-por-estudiante.sql).
> Deja la membresía más reciente si algún estudiante estaba en varios grupos y
> crea el índice único que lo impide.

### 3. Obtener las claves

En **Project Settings → API** copia:

- `Project URL`
- `anon public key`

> **Importante:** usa solo la clave `anon` en el frontend. Nunca publiques la
> clave `service_role`.

### 4. Configurar las variables de entorno

Crea un archivo `.env.local` en la raíz del proyecto (junto a `package.json`):

```bash
cp .env.example .env.local
```

En Windows (PowerShell) puedes crearlo manualmente y pegar:

```env
NEXT_PUBLIC_SUPABASE_URL=https://tu-proyecto.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=tu-clave-anonima-publica
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```

`NEXT_PUBLIC_SITE_URL` es opcional, pero ayuda a construir el enlace de
confirmación de correo.

### 5. Instalar y ejecutar

```bash
npm install
npm run dev
```

Abre <http://localhost:3000>.

### 6. Crear el primer administrador

1. Regístrate en la web con tu correo.
2. En Supabase ve a **SQL Editor** y ejecuta (cambiando el correo):

```sql
update public.profiles
set role = 'admin'
where id = (
  select id from auth.users where email = 'tu@correo.com'
);
```

3. Cierra sesión y vuelve a entrar. Verás el enlace **Administración** en la
   cabecera.

### 7. Configurar la autenticación (correo)

En Supabase: **Authentication → URL Configuration**.

Desarrollo local:

- **Site URL:** `http://localhost:3000`
- **Redirect URLs:** `http://localhost:3000/auth/callback`

Producción (cuando tengas el dominio de Vercel):

- **Site URL:** `https://tu-app.vercel.app`
- **Redirect URLs:** `https://tu-app.vercel.app/auth/callback`

Por defecto Supabase pide confirmar el correo. Para probar rápido en local
puedes desactivarlo en **Authentication → Providers → Email → Confirm email**.
En producción es recomendable dejarlo activado.

---

## Desplegar gratis en Vercel

1. Sube el proyecto a un repositorio de GitHub:

```bash
git init
git add .
git commit -m "Servidor de ejercicios de matemáticas"
git branch -M main
git remote add origin https://github.com/TU-USUARIO/TU-REPO.git
git push -u origin main
```

2. Entra en [vercel.com](https://vercel.com/), pulsa **Add New → Project** e
   importa el repositorio.
3. En **Environment Variables** agrega:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - `NEXT_PUBLIC_SITE_URL` (por ejemplo `https://tu-app.vercel.app`)
4. Pulsa **Deploy**.
5. Copia el dominio de Vercel y actualiza en Supabase:
   - **Site URL** y **Redirect URLs** (incluyendo `/auth/callback`).
6. Vuelve a desplegar si cambiaste variables de entorno.

### Alternativa: desplegar en Netlify

El repositorio ya incluye `netlify.toml` y `.nvmrc`, así que Netlify detecta
Next.js y usa Node 22 automáticamente.

1. Sube el proyecto a GitHub siguiendo los pasos anteriores.
2. Entra en [netlify.com](https://www.netlify.com/) y accede con GitHub.
3. Pulsa **Add new site → Import an existing project**.
4. Elige **GitHub**, autoriza a Netlify y selecciona el repositorio.
5. Comprueba la configuración de build:
   - **Branch to deploy:** `main`
   - **Build command:** `npm run build`
   - **Publish directory:** `.next`
6. En **Environment variables** agrega:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
   - `NEXT_PUBLIC_SITE_URL` con tu URL de Netlify, por ejemplo
     `https://tu-sitio.netlify.app`
7. Pulsa **Deploy site**.
8. En Supabase actualiza **Authentication → URL Configuration**:
   - **Site URL:** `https://tu-sitio.netlify.app`
   - **Redirect URLs:** agrega
     `https://tu-sitio.netlify.app/auth/callback`
9. Si agregaste las variables después del primer deploy, ve a
   **Deploys → Trigger deploy → Clear cache and deploy site**.

> Netlify aplica automáticamente su runtime de Next.js. Si por alguna razón no
> lo detecta, instala el plugin **Next.js Runtime** desde
> **Plugins → Add plugins**.

### Límites gratuitos (referencia)

- **Vercel Hobby:** suficiente para proyectos personales y educativos.
- **Netlify Free:** 100 GB de tráfico y 300 minutos de build al mes,
  aproximadamente. Incluye HTTPS y dominio `*.netlify.app`.
- **Supabase Free:** base de datos de 500 MB, autenticación y API incluidas.
  Los proyectos gratuitos se **pausan tras una semana sin actividad**; se
  reactivan desde el panel de Supabase.
- Los límites pueden cambiar. Revisa siempre las páginas oficiales de precios.

Alternativas si algún día superas los límites gratuitos: Neon (PostgreSQL),
Render, Fly.io o Cloudflare Pages/Workers.

---

## Cómo usar el panel de administración

1. Inicia sesión con un usuario administrador.
2. Ve a **Administración → Nuevo módulo**.
3. Completa título, descripción, orden y deja marcado **Publicado**.
4. Guarda. Serás redirigido a la página del módulo.
5. En **Agregar ejercicio**:
   - **Opción múltiple:** escribe una opción por línea y el número de la opción
     correcta (la primera es 1).
   - **Respuesta numérica:** escribe la respuesta correcta y una tolerancia
     (por defecto `0.000001`).
   - Usa `$...$` para fórmulas: `Resuelve $2x + 5 = 13$`.
   - La explicación se muestra al acertar.
6. Los estudiantes verán el módulo en **Mis módulos** en cuanto esté publicado.
7. Para despublicar un tema, edita el módulo y desmarca **Publicado**.

### Gestionar usuarios

En **Administración → Usuarios** aparecen todos los perfiles con su rol, grupo,
estado y fecha de alta. Hay dos acciones:

- **Enviar enlace:** Supabase envía al correo del estudiante un enlace para
  elegir una nueva contraseña. No se envía ninguna contraseña en texto plano.
  El enlace abre `/update-password`, donde se guarda la contraseña nueva.
- **Dar de baja / Reactivar:** la baja quita al usuario de su grupo y le
  impide iniciar sesión; su perfil y su historial de intentos se conservan.
  La reactivación le devuelve el acceso, pero habrá que volver a asignarlo a un
  grupo desde **Administración → Grupos**.

No puedes darte de baja a ti mismo desde el panel. Para que los correos lleguen,
configura el proveedor SMTP en **Supabase → Authentication → SMTP Settings** (o
usa el correo integrado de Supabase en proyectos pequeños) y añade
`https://tu-dominio/auth/callback` a las Redirect URLs.

Antes de usar estas acciones en una base ya creada, ejecuta
[`supabase/migration-user-baja.sql`](supabase/migration-user-baja.sql) en el SQL
Editor. El archivo `supabase/schema.sql` ya incluye estos cambios para bases
nuevas.

### Crear evaluaciones en PDF

En **Administración → Evaluaciones** se genera un PDF con el mismo formato de
las guías de práctica (cintillo, secciones, ejercicios numerados y espacio para
responder). El formulario permite:

- **Por módulo:** marcar uno o varios módulos. Los ejercicios se reparten entre
  ellos y cada versión lleva el nombre del módulo sobre cada enunciado.
- **Por grupo:** marcar uno o varios grupos. Se genera un PDF por grupo con los
  módulos que ya tenga asignados.
- **Ejercicios por prueba:** cantidad total de ejercicios en cada versión.
- **Versiones diferentes:** cuántas pruebas distintas se incluyen en el mismo
  PDF (se etiquetan A, B, C…). La selección es determinista, así que volver a
  descargar el enlace produce exactamente el mismo PDF.
- **Solucionario opcional:** crea un segundo PDF con respuestas y explicaciones,
  también con el formato de la guía.

El formulario no genera el archivo directamente: devuelve enlaces de descarga.
Eso permite entregar un PDF por grupo y volver a descargarlos cuando se necesite.
Si el banco de un módulo (o el conjunto de módulos de un grupo) no tiene
suficientes ejercicios, el panel avisa en lugar de entregar una prueba incompleta.

---

## Variantes de ejercicios por estudiante

En el formulario de un módulo puedes activar **Variantes por estudiante** y
definir cuántos **Ejercicios por estudiante** verá cada alumno:

- `0` = todos los ejercicios del módulo.
- Un número mayor que `0` = se seleccionan al azar esa cantidad del banco.
- Si el módulo tiene más ejercicios que el límite, cada estudiante recibe una
  combinación distinta.
- La combinación es **estable**: el mismo estudiante ve siempre los mismos
  ejercicios y en el mismo orden, aunque cierre sesión o cambie de dispositivo.
- El progreso y el porcentaje de completado se calculan solo sobre los
  ejercicios asignados a ese estudiante.

La selección se genera de forma determinista a partir del ID del usuario y del
módulo, sin necesidad de tablas adicionales. Si editas el banco de ejercicios o
cambias la cantidad por estudiante, las combinaciones pueden cambiar.

El módulo **Factorización** viene configurado con 14 ejercicios y 6 por
estudiante. Puedes ajustar esos valores desde **Administración → Factorización**.

---

## Reasignaciones con ejercicios diferentes

Cuando un estudiante ya terminó un módulo, puedes reasignárselo con ejercicios
que no había visto. La primera nota no se pierde: **se conserva la mejor**.

### Cómo funciona

1. Entra a **Administración → Grupos → (tu grupo)**.
2. En la tarjeta **Progreso y reasignaciones** busca al estudiante y el módulo.
3. Cuando el módulo aparezca como **completado**, pulsa **↻ Reasignar**.
4. El estudiante verá la **ronda 2** con ejercicios nuevos.

Cada reasignación crea una **ronda** nueva (2, 3, 4, …):

- Los intentos se guardan por ronda (`attempts.round`), así que cada
  reasignación empieza de cero.
- La ronda se crea con los ejercicios que el estudiante **no había visto** en
  las rondas anteriores.
- La nota del módulo es la **mejor entre todas las rondas**. El panel del
  estudiante, la portada del módulo y las planillas CSV muestran esa mejor nota.
- Las reasignaciones solo se pueden crear cuando el estudiante **cerró todos
  los ejercicios** de la ronda actual (acertó o agotó los 4 intentos) o cuando
  se agotó el tiempo del módulo.
- En módulos con límite de tiempo, la reasignación **reinicia el reloj**.

> **Para que los ejercicios sean realmente diferentes**, el módulo debe tener
> más ejercicios en el banco que los asignados a cada estudiante (por ejemplo,
> 100 en el banco y 40 por estudiante). Si el módulo entrega **todo el banco**,
> no quedan ejercicios nuevos y la reasignación repite los mismos en una ronda
> nueva. Configúralo en **Administración → (módulo) → Ejercicios por
> estudiante**.

La tabla `module_rounds` guarda qué ejercicios recibió cada estudiante en cada
ronda. Los administradores son los únicos que pueden crearlas.

---

## Guía de práctica en PDF

Antes de comenzar un módulo, el estudiante ve la tarjeta **“Antes de
comenzar”** con el botón **⬇ Descargar guía PDF**.

- La guía incluye **la misma cantidad de ejercicios** que el módulo le asignará
  en su ronda actual.
- Los ejercicios se toman del resto del banco: **no se repiten** con los que
  verá en la plataforma.
- La selección es determinista, así que el PDF no cambia entre descargas.
- El PDF sigue el formato de documento académico: cintillo superior con el logo
  de CRISFE y el nombre de la plataforma, título, objetivo, instrucciones,
  ejercicios numerados con **tres líneas de separación** para resolver, espacio
  para la respuesta y pie de página.
- Las respuestas no se incluyen; la guía es solo para practicar.

> Si el módulo entrega **todo el banco** (`Ejercicios por estudiante = 0`), no
> quedan ejercicios distintos y el botón aparece deshabilitado. Configura un
> número menor al total (por ejemplo, 40 de 100) para habilitarlo.

Para descargarla directamente: `/modules/<slug>/guia`.

---

## Grupos y exportación de notas

En **Administración → Grupos** puedes crear grupos (por ejemplo, `3.º A`) y:

1. **Agregar estudiantes** ya registrados en la plataforma. Cada estudiante
   puede pertenecer a **un único grupo**; los que ya están en otro no aparecen
   en la lista y, si se intenta asignarlos por fuera del panel, la acción lo
   rechaza.
2. **Asignar módulos** marcando las casillas correspondientes.
3. **Descargar las notas** del grupo con los botones **Planilla de notas (CSV)**
   o **Detalle por módulo (CSV)**.

### Visibilidad de los módulos

- Un módulo **solo es visible** para los estudiantes que pertenecen a algún grupo
  al que el módulo esté asignado.
- Un módulo **sin grupos asignados** no lo ve ningún estudiante (el
  administrador sí lo ve desde el panel).
- Cada estudiante pertenece a **un solo grupo** y ve los módulos asignados a ese
  grupo.

### Formato de la exportación

Los archivos `.csv` se abren directamente en Excel (usan punto y coma como
separador y UTF-8 con BOM para conservar tildes y eñes). Hay dos opciones:

- **Planilla de notas:** una fila por estudiante y columnas de nota y porcentaje
  para cada módulo, más el promedio.
- **Detalle por módulo:** una fila por estudiante y módulo con ejercicios
  asignados, resueltos, puntos obtenidos, puntaje máximo, nota y porcentaje.

La nota va de **0 a 10** y se calcula sobre la selección personalizada de
ejercicios de cada estudiante, igual que en el panel del alumno. La nota depende
del número de intento en que se acierta (ver la sección de puntaje).

### Modo de resolución: un ejercicio a la vez

En los módulos sin límite de tiempo el estudiante ve **un único ejercicio** en
pantalla: el primero que todavía no esté cerrado. Al acertar o al agotar los 4
intentos, el ejercicio se cierra y aparece el siguiente. Después de acertar, el
alumno puede leer la explicación y pulsar **Siguiente ejercicio**.

Los módulos con límite de tiempo ya funcionaban de esta forma. En ambos casos el
servidor controla qué ejercicio corresponde y rechaza respuestas de ejercicios
ya cerrados.

### Puntaje por intento

Cada ejercicio vale un máximo de 1 punto:

| Acierto en | Puntos |
| ---------- | ------ |
| 1.er intento | 1,0 |
| 2.º intento | 0,8 |
| 3.er intento | 0,5 |
| 4.º intento o más | 0 |

Un ejercicio nunca acertado vale 0. Al acertar, o al llegar al cuarto intento,
el ejercicio **queda cerrado** y el servidor rechaza cualquier respuesta
posterior. La nota del módulo es `puntos obtenidos / ejercicios asignados × 10`
y la misma fórmula se usa en la exportación del grupo.

---

## Límites de tiempo

En el formulario de cada módulo puedes definir dos límites independientes:

- **Tiempo máximo del módulo (minutos):** el reloj **no** empieza al abrir la
  página. El estudiante debe pulsar **▶ Iniciar módulo**; a partir de ese
  momento empieza a contar y no se reinicia al recargar la página.
- **Tiempo máximo por pregunta (segundos):** cada pregunta empieza a contar
  cuando se muestra y se cierra al agotarse el tiempo.

Antes de pulsar **Iniciar módulo**, el estudiante puede leer las instrucciones y
descargar la guía de práctica sin gastar tiempo.

Deja el campo vacío para no aplicar ese límite. Si un módulo tiene cualquier
límite activo, el estudiante lo recorre **una pregunta a la vez** con
contadores visibles.

La validación se hace en el servidor: una respuesta enviada después del plazo se
rechaza y la pregunta se registra como **tiempo agotado** (intento incorrecto).
El contador del navegador es solo informativo; no se puede burlar recargando la
página.

Para **reiniciar el tiempo** de un estudiante en un módulo, un administrador
puede borrar su fila en `module_sessions` desde el SQL Editor:

```sql
delete from public.module_sessions
where user_id = (
  select id from auth.users where email = 'estudiante@correo.com'
)
and module_id = (
  select id from public.modules where slug = 'factorizacion'
);
```

---

## Módulo de Factorización

El archivo [`supabase/seed-factorizacion.sql`](supabase/seed-factorizacion.sql)
crea el tema **Factorización** con ejercicios de:

- Factor común.
- Diferencia de cuadrados.
- Trinomios cuadrados perfectos.
- Trinomios de la forma `x² + bx + c`.
- Suma y diferencia de cubos.
- Factorización por agrupación.

Incluye 12 ejercicios de opción múltiple y 2 numéricos. Los estudiantes reciben
6 ejercicios distintos cada uno.

### Versión de 100 ejercicios

El archivo
[`supabase/seed-factorizacion-100.sql`](supabase/seed-factorizacion-100.sql)
crea un módulo independiente llamado **Factorización · 100 ejercicios**
(`/modules/factorizacion-100`) con exactamente 100 ejercicios y **todas las
respuestas enteras**. Se corrige con respuesta numérica, sin opciones.

Los ejercicios cubren:

- Máximo común divisor de los coeficientes (factor común).
- Diferencia de cuadrados: raíces, suma y producto.
- Trinomios `x² + bx + c` con raíces enteras.
- Trinomios cuadrados perfectos y cálculo de `k`.
- Suma y diferencia de cubos.
- Factorización por agrupación.
- Aplicaciones de área, volumen y coeficientes.

Por defecto el módulo muestra los 100 ejercicios completos a cada estudiante.
Puedes cambiar la cantidad desde **Administración → Factorización · 100
ejercicios**. Recuerda asignarlo a un grupo para que sea visible.

---

## Módulo de Trigonometría · 100 ejercicios

El archivo
[`supabase/seed-trigonometria-100.sql`](supabase/seed-trigonometria-100.sql)
crea el módulo **Trigonometría · 100 ejercicios**
(`/modules/trigonometria-100`) con exactamente 100 ejercicios de **triángulos
rectángulos**, sin figuras ni temas fuera de ese alcance.

Los ejercicios cubren:

- **Un** ejercicio de teorema de Pitágoras (escalera apoyada en una pared).
- **99 aplicaciones** con triángulos rectángulos:
  - Alturas de árboles, edificios, torres, faros, monumentos y otros objetos
    usando el ángulo de elevación.
  - Sombras y altura del Sol.
  - Longitud de cables, cuerdas y escaleras.
  - Distancias horizontales con ángulos de depresión (aviones, drones, globos).
  - Cálculo de ángulos con razones inversas (`arcsin`, `arccos`, `arctan`).
  - Rampas, carreteras, cuestas y pistas.
  - Problemas variados de ríos, nubes, cometas y aeropuertos.

Todas las respuestas son numéricas y cada enunciado indica el redondeo:

- Longitudes: **2 decimales**.
- Ángulos en grados: **1 decimal**.

Las tolerancias del servidor son `0,01` y `0,1` respectivamente.
El seed configura **40 ejercicios por estudiante** de un banco de 100, de modo
que la **guía de práctica en PDF** y las **reasignaciones** usan ejercicios
distintos a los de la ronda actual. Se resuelven de uno en uno. Recuerda
asignarlo a un grupo para que sea visible.

> Si ya habías ejecutado el seed anterior, **no hace falta volver a ejecutarlo**
> (borraría intentos y progreso). Basta con entrar a **Administración →
> Trigonometría · 100 ejercicios** y poner **40** en *Ejercicios por estudiante*.

> **Importante:** este seed **reemplaza** el banco anterior del módulo. Al
> eliminar los ejercicios anteriores se borran en cascada los intentos y el
> progreso de los estudiantes en este módulo.

---

## Módulo de Decimales a fracciones · 100 ejercicios

El archivo
[`supabase/seed-decimales-fracciones-100.sql`](supabase/seed-decimales-fracciones-100.sql)
crea el módulo **Decimales a fracciones · 100 ejercicios**
(`/modules/decimales-fracciones-100`) con exactamente 100 conversiones de
decimales simples (finitos) a **fracciones irreducibles**.

Los ejercicios cubren:

- Décimas: por ejemplo, `0,5 → 1/2`.
- Centésimas: por ejemplo, `0,75 → 3/4`.
- Milésimas: por ejemplo, `0,125 → 1/8`.
- Valores mayores que 1: por ejemplo, `1,25 → 5/4` o `100,25 → 401/4`.

Cada ejercicio es de **opción múltiple** con 4 fracciones distintas. Las
opciones incorrectas son errores frecuentes (denominador equivocado, fracción
sin simplificar, inversa o valor cercano), nunca fracciones equivalentes a la
correcta. La explicación muestra el decimal como fracción de denominador
`10`, `100` o `1000` y el factor de simplificación.

El módulo entrega los 100 ejercicios completos a cada estudiante y se resuelven
de uno en uno. Recuerda asignarlo a un grupo para que sea visible.

---

## Módulo de Funciones trigonométricas · 100 ejercicios

El archivo
[`supabase/seed-funciones-trigonometricas-100.sql`](supabase/seed-funciones-trigonometricas-100.sql)
crea el módulo **Funciones trigonométricas · 100 ejercicios**
(`/modules/funciones-trigonometricas-100`). Usa **únicamente las funciones seno
y coseno**, sin tangente ni otras razones trigonométricas.

Los 100 ejercicios se organizan así:

- **15 de identificación:** amplitud, periodo, desplazamiento vertical,
  desplazamiento horizontal, rango, máximo y mínimo.
- **15 de evaluación:** cálculo de `f(x)` en ángulos notables, con y sin
  desplazamientos.
- **15 de construcción:** obtener la ecuación `y = A·sin(B(x−C)) + D` o
  `y = A·cos(B(x−C)) + D` a partir de una descripción.
- **15 de análisis:** rango, máximos, mínimos, ceros y número de ciclos.
- **40 aplicaciones:** norias, mareas, temperatura, horas de luz, resortes,
  voltaje, corriente alterna, ondas, presión arterial, respiración, brillo
  lunar y consumo eléctrico.

Las preguntas de identificación, construcción y análisis de intervalos son de
**opción múltiple**; las de evaluación y las aplicaciones son **numéricas**,
con tolerancias de `0,01`, `0,1` o `0,001` según la precisión pedida.

El seed configura **40 ejercicios por estudiante** con **selección aleatoria
estable**: cada estudiante recibe una mezcla distinta de los 100 ejercicios, y
la guía de práctica y las reasignaciones usan ejercicios que no están en su
ronda actual.

> **Importante:** este seed **reemplaza** el banco anterior del módulo si ya
> existía. Al eliminar los ejercicios se borran en cascada los intentos y el
> progreso de ese módulo. En una base nueva no se pierde nada.

Después de ejecutarlo, asigna el módulo a un grupo desde **Administración →
Grupos** para que los estudiantes puedan verlo.

---

## Módulos de Cálculo · 100 ejercicios cada uno

Los cuatro seeds siguientes crean módulos publicados con 100 ejercicios
numéricos cada uno, `randomize_exercises = false` y `exercises_per_student = 0`
(el banco completo para cada estudiante). Se ejecutan desde **SQL Editor** tras
`supabase/schema.sql`:

| Archivo | Slug | Contenido |
| --- | --- | --- |
| `supabase/seed-integrales-indefinidas-100.sql` | `integrales-indefinidas-100` | 100 integrales indefinidas de polinomios y radicales. Se pide `F(x₀)` con `F(0)=0` o `F(1)=0`. |
| `supabase/seed-integrales-definidas-100.sql` | `integrales-definidas-100` | 100 integrales definidas de polinomios y radicales. |
| `supabase/seed-cambio-variable-100.sql` | `cambio-variable-100` | 100 integrales que requieren cambio de variable. |
| `supabase/seed-solidos-revolucion-100.sql` | `solidos-revolucion-100` | 100 sólidos de revolución. Se pide el coeficiente `k` del volumen `kπ`. |

Cada seed es idempotente en el módulo y solo inserta ejercicios si el módulo aún
no tiene ninguno. Los enunciados usan notación LaTeX y las respuestas son
numéricas, con tolerancia `0,000001` para enteros y `0,001` para decimales
redondeados. Las explicaciones muestran el cambio de variable o el planteamiento
del volumen y el cálculo de la respuesta.

Para regenerar los cuatro archivos de forma determinista:

```bash
npm run calculo:seeds
```

El generador está en
[`scripts/generar-seeds-calculo.js`](scripts/generar-seeds-calculo.js) y verifica
cada respuesta con aritmética exacta antes de escribir los `.sql`. Después de
ejecutar los seeds, asigna los módulos a un grupo desde **Administración →
Grupos** para que los estudiantes puedan verlos.

---

## Módulos de Límites · 100 ejercicios cada uno

Dos seeds adicionales crean módulos publicados con 100 límites numéricos cada
uno, `randomize_exercises = false` y `exercises_per_student = 0` (el banco
completo para cada estudiante):

| Archivo | Slug | Contenido |
| --- | --- | --- |
| `supabase/seed-limites-factorizacion-100.sql` | `limites-factorizacion-100` | 100 límites de funciones racionales con indeterminación `0/0` que se resuelven **solo factorizando** el numerador y el denominador. |
| `supabase/seed-limites-factorizacion-racionalizacion-100.sql` | `limites-factorizacion-racionalizacion-100` | 100 límites que combinan **factorización** (50) y **racionalización** con el conjugado (50); algunos ejercicios usan ambas técnicas. |

Todos los enunciados usan notación LaTeX, la respuesta es numérica y la
explicación muestra el desarrollo completo. Las respuestas enteras usan
tolerancia `0,000001`; las fraccionarias, `0,001`.

Para regenerar ambos archivos de forma determinista:

```bash
npm run limites:seeds
```

El generador está en
[`scripts/generar-seeds-limites.js`](scripts/generar-seeds-limites.js) y verifica
numéricamente cada límite evaluando la función original cerca del punto antes de
escribir el SQL. Después de ejecutar los seeds, asigna los módulos a un grupo
desde **Administración → Grupos**.

---

## Módulos de Álgebra · 100 ejercicios cada uno

Dos seeds adicionales crean módulos publicados con 100 ejercicios de álgebra
cada uno, `randomize_exercises = false` y `exercises_per_student = 0`:

| Archivo | Slug | Contenido |
| --- | --- | --- |
| `supabase/seed-expresiones-algebraicas-100.sql` | `expresiones-algebraicas-100` | 100 ejercicios de **opción múltiple** para simplificar expresiones: términos semejantes, propiedad distributiva, suma y resta de polinomios, multiplicación de monomios y producto de binomios. |
| `supabase/seed-evaluacion-expresiones-algebraicas-100.sql` | `evaluacion-expresiones-algebraicas-100` | 100 ejercicios con **respuesta numérica** para evaluar expresiones lineales, cuadráticas, con dos variables, distributivas, productos de binomios y expresiones racionales. |

En el módulo de opción múltiple cada pregunta tiene una sola respuesta correcta
y las otras tres recogen errores frecuentes de signos, coeficientes o
exponentes. En el módulo de evaluación se sustituyen valores enteros, también
negativos, y las respuestas enteras usan tolerancia `0,000001`; las
fraccionarias, `0,001`.

Para regenerar ambos archivos de forma determinista:

```bash
npm run algebra:seeds
```

El generador está en
[`scripts/generar-seeds-algebra.js`](scripts/generar-seeds-algebra.js),
comprueba que las cuatro opciones de cada pregunta sean distintas y que los
distractores no sean equivalentes a la respuesta correcta, y verifica
numéricamente cada evaluación. Después de ejecutar los seeds, asigna los
módulos a un grupo desde **Administración → Grupos**.

---

## Evaluación imprimible de 45 minutos

La carpeta [`public/docs`](public/docs) contiene una evaluación lista para
imprimir, independiente de los módulos en línea:

- [`evaluacion-45-minutos.pdf`](public/docs/evaluacion-45-minutos.pdf): examen
  para los estudiantes.
- [`evaluacion-45-minutos-solucionario.pdf`](public/docs/evaluacion-45-minutos-solucionario.pdf):
  respuestas, procedimientos, distribución de puntos y criterios de corrección
  para el docente.

La evaluación tiene **15 ítems** y **100 puntos**:

| Sección | Ítems | Puntos |
| --- | --- | --- |
| I. Factorización | 1 – 5 | 30 |
| II. Trigonometría | 6 – 10 | 30 |
| III. Funciones trigonométricas | 11 – 15 | 40 |
| **Total** | **15** | **100** |

Cada ítem de Factorización y Trigonometría vale **6 puntos**; cada ítem de
Funciones trigonométricas vale **8 puntos**. El examen incluye espacio para el
procedimiento, una hoja de respuestas y el solucionario con el desarrollo de
cada ejercicio.

Para regenerar ambos PDF después de cambiar los ítems:

```bash
npm run evaluacion:pdf
```

El generador está en
[`scripts/generar-evaluacion.js`](scripts/generar-evaluacion.js) y usa las
fuentes DejaVu Sans incluidas en [`scripts/fonts`](scripts/fonts) para que las
fórmulas, los ángulos y los símbolos matemáticos se impriman correctamente.

### Versión en Word

La misma evaluación se entrega en **cuatro versiones distintas (A, B, C y D)**,
cada una con su solucionario, en la carpeta
[`public/docs/evaluacion-word`](public/docs/evaluacion-word):

- `evaluacion-45-minutos-version-A.docx` … `version-D.docx`: examen para los
  estudiantes.
- `evaluacion-45-minutos-version-A-solucionario.docx` … `version-D-solucionario.docx`:
  respuestas y procedimientos para el docente.
- [`evaluacion-word.zip`](public/docs/evaluacion-word.zip): las ocho descargas
  en un solo archivo.

Los ítems de Factorización se toman del banco de 100 ejercicios y los de
Trigonometría y Funciones trigonométricas se reutilizan de la versión PDF, de
modo que ambos formatos evalúan el mismo contenido. Los ejercicios cambian
entre versiones para reducir las copias en el aula.

Para regenerar los ocho documentos Word:

```bash
npm run evaluacion:word
```

El generador está en
[`scripts/generar-evaluacion-word.js`](scripts/generar-evaluacion-word.js) y
convierte las fórmulas LaTeX a Unicode con
[`scripts/latex-to-text.js`](scripts/latex-to-text.js). Después de regenerar,
actualiza el ZIP con:

```bash
cd public/docs && zip -r evaluacion-word.zip evaluacion-word
```

---

## Estructura del proyecto

```text
math-server/
├─ supabase/
│  ├─ schema.sql          # Tablas, roles, RLS y triggers
│  ├─ seed.sql            # Módulo de ejemplo Álgebra básica
│  ├─ seed-factorizacion.sql  # Módulo Factorización con variantes
│  ├─ seed-factorizacion-100.sql  # Módulo con 100 ejercicios enteros
│  ├─ seed-trigonometria-100.sql  # Módulo con 100 ejercicios de triángulos rectángulos
│  ├─ seed-decimales-fracciones-100.sql  # Módulo con 100 conversiones a fracciones
│  ├─ seed-funciones-trigonometricas-100.sql  # Módulo de seno y coseno
│  ├─ seed-limites-factorizacion-100.sql  # Límites resueltos solo por factorización
│  ├─ seed-limites-factorizacion-racionalizacion-100.sql  # Límites con factorización y racionalización
│  ├─ seed-expresiones-algebraicas-100.sql  # Simplificación de expresiones (opción múltiple)
│  ├─ seed-evaluacion-expresiones-algebraicas-100.sql  # Evaluación numérica de expresiones
│  ├─ migration-student-variants.sql  # Columnas para variantes
│  ├─ migration-groups-timing.sql     # Grupos, notas y tiempos
│  ├─ migration-module-visibility.sql # Visibilidad estricta por grupos
│  ├─ migration-reasignaciones.sql    # Rondas y mejor nota
│  └─ migration-un-grupo-por-estudiante.sql # Un grupo por alumno
├─ src/
│  ├─ app/
│  │  ├─ (auth)/          # Login, registro y Server Actions de sesión
│  │  ├─ admin/           # Panel de administración
│  │  ├─ auth/callback/   # Confirmación de correo de Supabase
│  │  ├─ dashboard/       # Panel del estudiante
│  │  ├─ modules/         # Módulos y corrección de ejercicios
│  │  ├─ layout.tsx
│  │  └─ page.tsx         # Landing pública
│  ├─ components/         # Header, tarjetas de ejercicio, formularios
│  ├─ lib/                # Cliente Supabase, tipos, utilidades y selección
│  └─ middleware.ts       # Refresco de sesión y rutas protegidas
├─ public/
│  ├─ docs/               # Evaluación imprimible (PDF y Word) y solucionarios
│  └─ images/             # Logo institucional
├─ scripts/
│  ├─ fonts/              # DejaVu Sans para generar los PDF
│  ├─ generar-evaluacion.js      # Generador del examen y solucionario en PDF
│  ├─ generar-evaluacion-word.js # Generador de las cuatro versiones Word
│  ├─ factorizacion-bank.js      # Lectura del banco de Factorización
│  ├─ latex-to-text.js           # Conversión de LaTeX a Unicode para Word
│  ├─ generar-seeds-limites.js   # Generador de los dos módulos de límites
│  └─ generar-seeds-algebra.js   # Generador de los dos módulos de álgebra
├─ .env.example
├─ netlify.toml           # Configuración de despliegue en Netlify
├─ .nvmrc                 # Versión de Node para Netlify
├─ package.json
└─ README.md
```

### Modelo de datos

| Tabla               | Descripción                                                    |
| ------------------- | -------------------------------------------------------------- |
| `profiles`          | Nombre, correo y rol (`student` / `admin`) de cada usuario.    |
| `modules`           | Temas, variantes y límites de tiempo.                          |
| `exercises`         | Ejercicios de un módulo, con su respuesta correcta.            |
| `attempts`          | Intentos de cada usuario (orden y base del puntaje y las notas). |
| `module_rounds`     | Ejercicios de cada reasignación (rondas 2 en adelante).         |
| `groups`            | Grupos de estudiantes.                                         |
| `group_members`     | Estudiantes que pertenecen a cada grupo.                       |
| `group_modules`     | Módulos asignados a cada grupo (controlan la visibilidad).     |
| `module_sessions`   | Reloj del módulo por estudiante (inicio y vencimiento).        |
| `question_sessions` | Reloj de cada pregunta y cierre por tiempo agotado.            |

La respuesta correcta vive solo en la base de datos. La corrección se hace en
un **Server Action** (`src/app/modules/actions.ts`), nunca en el navegador.

---

## Seguridad

- RLS activado en todas las tablas.
- Los estudiantes solo pueden leer los módulos publicados y asignados a algún
  grupo al que pertenezcan, y sus propios intentos.
- Un módulo sin grupos asignados no es visible para ningún estudiante.
- Los módulos asignados a un grupo solo son visibles para sus miembros.
- Solo los administradores pueden crear, editar o borrar contenido, grupos y
  asignaciones.
- Un trigger impide que un estudiante se cambie el rol a `admin`.
- La baja de usuarios se hace con una RPC `security definer` que comprueba el
  rol desde la base de datos; no se expone la clave `service_role`.
- Los usuarios dados de baja se cierran sesión en la siguiente petición y no
  pueden volver a entrar hasta que un administrador los reactive.
- Los enlaces de redirección se validan para evitar *open redirects*.

---

## Solución de problemas

| Problema | Solución |
| --- | --- |
| `Faltan NEXT_PUBLIC_SUPABASE_URL...` | Crea `.env.local` con las dos variables y reinicia `npm run dev`. |
| `relation "public.profiles" does not exist` | Ejecuta `supabase/schema.sql` en el SQL Editor. |
| `new row violates row-level security policy` | El usuario no es admin o el módulo no está publicado. Revisa el rol. |
| No veo módulos en el panel | Verifica que estén marcados como **Publicados**. |
| El correo de confirmación lleva a localhost | Actualiza **Site URL** y **Redirect URLs** en Supabase. |
| El enlace de recuperación no envía correo | Revisa el SMTP en Supabase y que el correo del perfil sea correcto. |
| Un usuario dado de baja sigue viendo módulos | Cierra su sesión o espera a la siguiente petición; el middleware lo expulsa. |
| Se repite el login o hay un bucle | Revisa que las variables de entorno sean correctas y borra las cookies. |
| Las fórmulas se ven como texto | Usa `$...$` alrededor de la expresión LaTeX. |

---

## Próximos pasos sugeridos

- Editar ejercicios existentes (hoy se pueden eliminar y volver a crear).
- Importación masiva de estudiantes y ejercicios desde CSV/JSON.
- Exportación real `.xlsx` con varias hojas (hoy se entrega CSV compatible).
- Ranking o reportes históricos por grupo.
- Pistas opcionales antes de mostrar la explicación.
- Tests automáticos y CI con GitHub Actions.

---

Hecho para aprender y enseñar matemáticas. Si mejoras el proyecto, ¡comparte los
cambios!
