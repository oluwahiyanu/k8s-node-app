FROM node:18-slim
WORKDIR /usr/src/app

# Copy from your current folder (.) to the container folder (.)
COPY package.json . 
COPY package-lock.json . 

RUN npm install --omit=dev

COPY . .
EXPOSE 3000
CMD [ "node", "app.js" ]