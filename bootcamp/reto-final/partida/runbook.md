# Runbook — Disco del servidor al 95 %

## Síntoma
El disco del servidor de Acuario alcanza el 95 % de uso. La aplicación puede tener problemas para escribir registros o archivos temporales.

## Verificación
Revisa el espacio disponible con `df -h` y confirma qué directorios ocupan más espacio. Comprueba también que la aplicación siga respondiendo y que la base de datos esté activa.

## Acciones
Identifica archivos temporales o registros antiguos que puedan limpiarse siguiendo el procedimiento aprobado. Confirma que exista un respaldo reciente antes de cualquier limpieza. No borres volúmenes de Docker ni respaldos a ciegas.

## Escalamiento
Si no es seguro liberar espacio, o la base de datos está afectada, informa al responsable técnico y solicita apoyo antes de continuar.

## Cierre
Comprueba el espacio disponible, verifica que Acuario responda y registra las acciones realizadas para prevenir que el disco vuelva a llegar al 95 %.