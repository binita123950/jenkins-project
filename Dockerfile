#first using node 18 alpine
FROM node:18-alpine
WORKDIR /app
#taking package.json dependency
COPY package.json .
RUN npm install
COPY app.js .
#port is 3000
EXPOSE 3000
CMD ["npm", "start"]
