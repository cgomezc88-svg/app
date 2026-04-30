# 🚀 Full Stack Dockerized Environment: Node.js + MongoDB (proyecto)

Este proyecto documenta la configuración de un entorno de desarrollo profesional utilizando contenedores, diseñado para ser persistente y portable entre sistemas operativos (Migración exitosa de Windows 10 a Windows 11).

## 🛠️ Arquitectura y Dockerización
La aplicación está construida sobre una arquitectura de microservicios orquestada con **Docker Compose**, lo que garantiza que el entorno sea idéntico sin importar la máquina local.

*   **App Service:** Node.js 18 (Alpine-based) con recarga automática mediante **Nodemon**.
*   **Database:** MongoDB (Latest) con autenticación habilitada.
*   **Orquestación:** Docker Compose v3.9.

### Tipos de Volúmenes Utilizados
Para optimizar el desarrollo, implementamos dos estrategias de persistencia:
1.  **Bind-Mounts (`./:/home/app`):** Sincronización en tiempo real entre el código en Windows 11 y el contenedor Linux. Permite que los cambios en el editor se reflejen instantáneamente.
2.  **Volúmenes Nombrados (`mongo-data`):** Persistencia dedicada para la base de datos, evitando la pérdida de información al apagar los contenedores.
3.  **Volúmenes Anónimos:** Protegen la carpeta `node_modules` interna para evitar conflictos de arquitectura entre Windows y Linux.

## 💾 Respaldo y Migración (Caso: Windows 11)
Para migrar los datos ("Chanchitos") durante la actualización del sistema operativo, se siguió el siguiente protocolo de recuperación:

1.  **Exportación (Sistema Origen):**
    ```bash
    docker exec [nombre_contenedor] mongodump -u [user] -p [pass] --out /tmp/backup
    docker cp [nombre_contenedor]:/tmp/backup ./mi_respaldo_local
    ```
2.  **Importación (Nuevo Sistema Windows 11):**
    ```bash
    docker cp ./mi_respaldo_local [nuevo_contenedor]:/tmp/respaldo
    docker exec [nuevo_contenedor] mongorestore -u [user] -p [pass] /tmp/respaldo
    ```

## 💻 Configuración en VS Code y Windows 11
Para mantener un sistema operativo "limpio" y veloz, se aplicaron las siguientes configuraciones:

*   **Docker Desktop + WSL 2:** Instalación optimizada usando la arquitectura **AMD64** y el motor basado en el subsistema de Linux para Windows.
*   **Attach to Running Container:** Técnica clave para el desarrollo. En lugar de instalar lenguajes (Python/Node) localmente, VS Code se conecta directamente al contenedor.
    *   **Ventaja:** Se aprovecha el **IntelliSense** (autocompletado y detección de errores) utilizando las dependencias instaladas dentro de Docker, no en Windows.
*   **Nodemon Legacy Watch (`-L`):** Configuración necesaria en Windows para asegurar que Docker detecte los cambios de archivos a través del sistema de archivos de red (polling mode).

## 📝 Guía Rápida de Comandos
*   **Levantar entorno:** `docker compose up --build -d`
*   **Ver logs:** `docker compose logs -f`
*   **Reiniciar servicio:** `docker compose restart chanchito`

---