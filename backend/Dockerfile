FROM node:18

# Crear directorio de la app
WORKDIR /usr/src/app

# Copiar package.json e instalar dependencias
COPY package*.json ./
RUN npm install
# Instalar nodemon globalmente
RUN npm install -g nodemon

# Copiar el código de la app
COPY . .

# Exponer el puerto
EXPOSE 3000

# Comando de inicio en modo desarrollo con nodemon
CMD ["nodemon", "index.js"]
