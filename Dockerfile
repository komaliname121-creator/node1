FROM node:22-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

#Vite uses 5173 by default (change to 3000 for Create React App)
EXPOSE 5173

#'-- --host' is required so Docker exposes the vite server outside the container
CMD ["npm","run","dev,","--","--host"]
