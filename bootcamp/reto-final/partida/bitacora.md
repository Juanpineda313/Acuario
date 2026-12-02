# Bitácora — Acuario

Escribe en cada sección al menos 15 palabras **tuyas** sobre lo que hiciste, con datos de tu
dominio. Las líneas que empiezan con `>` son la guía y no cuentan. `./reto verificar` no da
por superada una misión con su sección vacía.

## Misión 1 — Reconocimiento

> ¿Tu máquina cumple los requisitos? ¿Qué recurso es el más justo y qué pasaría con el sistema de tu dominio en temporada alta?

En la revisión de Acuario, el entorno temporal cumplió los requisitos de procesador, memoria,
disco, arquitectura y puertos. Docker apareció como no instalado porque la comprobación se
ejecutó dentro de un contenedor Ubuntu temporal; ese resultado no representa la instalación
de Docker en mi computadora.

## Misión 2 — Datos del dominio

> ¿Qué tabla creaste y por qué es la entidad central de tu dominio? ¿Cómo comprobarías que una migración real no perdió filas?

La tabla peces permite registrar el nombre, la especie, el hábitat y el precio de cada pez
del Acuario. Con cinco registros sintéticos puedo probar que la migración guarda información
y comprobar después que no se pierdan filas.

## Misión 3 — Liberación

> ¿Qué trampa encontraste al construir o arrancar la versión 1.0.0? ¿Cómo la diagnosticaste?

La aplicación buscaba PostgreSQL en localhost, aunque la base funciona en otro contenedor.
Cambié POSTGRES_HOST a db, reconstruí la versión 1.0.0 y comprobé que la aplicación arrancó.

## Misión 4 — Dominio y proxy

> ¿Qué estaba mal en el proxy? ¿Qué nombre de dominio real usarías para tu sistema y qué registro DNS crearías?

El proxy enviaba las solicitudes al puerto equivocado. Cambié el destino a app:8000 y comprobé
que acuario.localhost respondió correctamente con el estado ok y la versión 1.0.0.

## Misión 5 — Configuración y pruebas

> ¿Por qué el contenedor no estaba sano? ¿Qué prueba de humo agregarías para tu dominio?

Quité el healthcheck de Compose que llamaba curl, ausente en la imagen. Docker usó el chequeo
incluido en Python, la app quedó healthy y la prueba de humo pasó a través del proxy de Acuario.

## Misión 6 — Seguridad y respaldo

> ¿Dónde quedó la contraseña y por qué ahí? ¿Por qué el rol de respaldo no puede escribir? ¿Cada cuánto respaldarías los datos de tu dominio?

Guardé la contraseña de PostgreSQL en .env y Compose la lee mediante una variable. Creé el rol
respaldo_acuario con permisos de lectura y comprobé una instantánea cifrada de Acuario con restic.

## Misión 7 — Despliegue con rollback

> ¿Qué falló en la 1.0.1? ¿Cuánto tardaste en volver a la 1.0.0 y cómo lo harías más rápido la próxima vez?

Desplegué la imagen 1.0.1 y la migración falló porque la tabla autores no existe. Retiré la
migración 003 y restauré la versión 1.0.0 del registro; la aplicación volvió a quedar saludable.

## Misión 8 — Mantenimiento

> ¿Por qué esos límites de logs? ¿Qué tarea de mantenimiento programarías cada semana para tu sistema?

Configuré la rotación para limitar los registros a 20 MB y conservar dos archivos. El runbook
de Acuario explica cómo revisar el disco al 95 %, liberar espacio con cuidado y escalar el incidente.

## Misión 9 — Jefe final

> ¿Cuánto fue tu RTO? ¿Cuántos datos habrías perdido si el respaldo fuera de ayer? ¿Qué cambiarías del plan de respaldo?

Restauré la base desde la instantánea de restic y la huella volvió a coincidir. El RTO fue
aproximadamente dos minutos; para Acuario, verificaré cada respaldo antes de cerrar un incidente.
