# base image
FROM node:20-alpine

# set working directory
WORKDIR /app

# install dependencies
COPY backend/package*.json ./

RUN npm ci --only=production

# copy app files
COPY backend/. .

# expose port
EXPOSE 4000

# start app
CMD ["node", "server.js"]