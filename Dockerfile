FROM node:18-alpine

RUN apk add --no-cache git python3 make g++
WORKDIR /app

ENV REPO_USER=binary-person
ENV REPO_NAME=rammerhead

RUN git clone "https://github.com{REPO_USER}/${REPO_NAME}.git" . && \
    npm install && \
    npm run build

EXPOSE 8080
CMD ["npm", "start"]
