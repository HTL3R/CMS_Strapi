FROM node:26-alpine

# sharp / image processing build deps
RUN apk add --no-cache build-base gcc autoconf automake zlib-dev libpng-dev nasm bash vips-dev git

ENV NODE_ENV=development
WORKDIR /srv/app

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

EXPOSE 1337
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["npm", "run", "develop"]
