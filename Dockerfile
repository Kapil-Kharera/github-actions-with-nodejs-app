# Node.js 22 ka lightweight Alpine Linux image use karta hai
FROM node:22-alpine

# Container ke andar working directory set karta hai
WORKDIR /app

# package.json aur package-lock.json ko container mein copy karta hai
COPY package*.json ./

# Project ki dependencies install karta hai
RUN npm install

# Baaki project files ko container mein copy karta hai
COPY . .

# Batata hai ki application container ke andar port 8080 use karti hai
EXPOSE 8080

# Container start hone par application chalata hai
CMD ["node", "index"]
