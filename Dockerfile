FROM php:8.1-cli AS build

WORKDIR /usr/local/src/

COPY --link \
    --from=ghcr.io/symfony-cli/symfony-cli:latest \
        /usr/local/bin/symfony /usr/local/bin/symfony

ADD --chmod=0755 https://github.com/mlocati/docker-php-extension-installer/releases/latest/download/install-php-extensions /usr/local/bin/

RUN install-php-extensions @composer

ENTRYPOINT ["sleep", "infinity"]
