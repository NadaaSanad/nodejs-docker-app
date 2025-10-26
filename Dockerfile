FROM node:18

WORKDIR /nodejs


COPY package*.json ./


RUN npm install


COPY . .

EXPOSE 3000


CMD ["node", "index.js"]
