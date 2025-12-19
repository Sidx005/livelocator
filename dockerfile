FROM node:20-alpine

WORKDIR /app
# WORKDIR /app sets the working directory inside the container to /app.

COPY package*.json ./
# * matches any number of characters in the filename
RUN npm install --production

COPY . . 
# COPY . . is used to copy all files from the current directory to the /app directory in the container.

EXPOSE 3000

CMD ["node","app.js"]