### BUILD ###
FROM node:16.15.1 AS builder
WORKDIR /dist/src/app
COPY package.json package-lock.json ./
RUN npm cache clean --force
COPY . .
RUN npm install
RUN npm run build --prod

### RUN ###
FROM nginx:1.23.0 AS ngi
COPY --from=builder /dist/src/app/dist/bmt-autoexport-web /usr/share/nginx/html
COPY /nginx.conf  /etc/nginx/conf.d/default.conf

### CHANGE ENVIORMENT VARIABLES. ADD  --env-file .\.env  IN DOCKER RUN  ###
# esto está en CRM y no estaba en EtatFlash
# CMD ["/bin/sh",  "-c",  "envsubst < /usr/share/nginx/html/assets/env.template.js > /usr/share/nginx/html/assets/env.js && exec nginx -g 'daemon off;'"]
EXPOSE 8083