FROM node:22 AS builder

EXPOSE 80

WORKDIR /app

COPY . .

RUN npm install

RUN npm run build

FROM nginx:alpine

COPY --from=builder /app/dist/week6-docker/browser /usr/share/nginx/html

COPY nginx.conf /etc/nginx/nginx.conf