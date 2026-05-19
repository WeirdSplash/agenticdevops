FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

# BUG #2: Build command is missing - will cause CD to fail
CMD ["npm", "start"]

EXPOSE 3000
