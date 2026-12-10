# Mapromet · Auth Service

Implemento el microservicio de autenticación en su propio repositorio. Mantengo usuarios, credenciales y sesiones en PostgreSQL exclusivo de Auth. Expongo login, refresh con rotación atómica y logout; emito JWT para el [API Gateway independiente](https://github.com/Esteban4-CRo/mapromet-api-gateway).

## Instalación y pruebas

Uso Node.js 24 y Docker Linux. Instalo y valido desde este repositorio:

```sh
npm ci
npm run generate
npm run build
npm run typecheck
npm test
```

Las pruebas PostgreSQL requieren `TEST_DATABASE_URL` y una base cuyo nombre termine en `_test`. Inicio `docker compose -f compose.test.yml up -d --wait`, configuro `DATABASE_URL` y `TEST_DATABASE_URL` con `postgresql://mapromet_test:local-test-only@localhost:55439/mapromet_auth_test?schema=auth`, ejecuto `npm run db:migrate` y `npm test`. CI ejecuta estas pruebas con PostgreSQL real.

## Ejecución

Copio `.env.example` a `.env`, defino `AUTH_DB_PASSWORD`, `JWT_SECRET` y `SEED_PASSWORD`, y actualizo `DATABASE_URL` con la contraseña de la base local. Genero secretos aleatorios con `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"`. Comparto el mismo JWT_SECRET, emisor y audiencia con Gateway mediante configuración privada.

```sh
docker compose up --build -d
npm run db:seed
```

Auth escucha en `http://localhost:3001`; PostgreSQL local en `localhost:55440`. Consulto `/health` para el proceso y `/ready` para la conexión a la base. Los datos permanecen en el volumen de Auth. Para desarrollo fuera del contenedor configuro las variables de `.env` y ejecuto `npm run dev`.

Creo cuentas locales con UUIDs compatibles con Customers: `cliente.a@example.test`, `cliente.b@example.test` y `admin@example.test`; la contraseña proviene de SEED_PASSWORD. No modifico cuentas existentes con el seed.

## Alcance de mi entrega

Cubro T3T1-59, 94, 95, 96, 60, 97, 98 y 99, y la parte de Auth de T3T1-54 y T3T1-58. Implemento bcrypt, estado de cuenta, bloqueo tras cinco fallos, JWT de hasta quince minutos y refresh de siete días almacenado como hash SHA-256. Logout revoca el refresh; el access token conserva su validez hasta expirar. Los límites por proceso requieren coordinación antes de usar varias réplicas.

Mantengo [contratos REST](docs/contracts/auth-gateway.md), [OpenAPI](docs/contracts/openapi.json), [origen de la extracción](ORIGEN.md) y [seguimiento en Projects](https://github.com/users/Esteban4-CRo/projects/3). Mi Dockerfile, dependencias, migraciones y CI pertenecen exclusivamente a este servicio. No necesito clonar otro repositorio para compilar o probar Auth.

El Compose es para desarrollo local. En un despliegue compartido mantengo Auth en una red privada accesible por Gateway y configuro HTTPS en la entrada pública.
