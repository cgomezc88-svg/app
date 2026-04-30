FROM node:18

# Crear carpeta de trabajo
RUN mkdir -p /home/app

# Establecer el directorio de trabajo para los siguientes comandos
WORKDIR /home/app

# Copiar archivos de dependencias primero (optimiza el cache)
COPY package*.json ./

# Instalar las librerías necesarias
RUN npm install

# Copiar el resto del código (tu index.js) esto se sustituye por el volume en el docker-compose, para que puedas editar el código sin necesidad de reconstruir la imagen cada vez
# COPY . .

# Exponer el puerto
EXPOSE 3000

# Comando de arranque
# CMD ["node", "index.js"] -> esto se sustituye por el comando de arranque en el docker-compose, para que puedas elegir entre arrancar con nodemon o con node dependiendo de si quieres desarrollo o producción
# CMD ["npm", "run", "dev"]