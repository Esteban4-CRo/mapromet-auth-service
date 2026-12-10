# Origen de mi implementación

Extraje mi implementación y sus pruebas de la rama `esteban/mapromet-auth-gateway`, commit `039e3ff`, del [repositorio inicial](https://github.com/Miuted-wakeup/Desarrollo-de-soft-proyecto/tree/039e3ff). Conservo ese historial como referencia; este repositorio comienza su historial independiente con la extracción.

Corrijo la organización anterior: mantengo Auth y Gateway en repositorios separados, cada uno con instalación, compilación, contenedor y CI propios. Incorporo las utilidades técnicas necesarias dentro de `src/platform`; no dependo de un paquete local del repositorio anterior. Mantengo la compatibilidad entre servicios mediante contratos HTTP/JWT y pruebas.
