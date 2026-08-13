FROM php:8.4-cli
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    zip \
    libpng-dev \
    libxml2-dev \
    libzip-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    libldap2-dev \
    mariadb-client \
    && docker-php-ext-configure ldap \
    && docker-php-ext-install \
       pdo_mysql \
       mysqli \
       mbstring \
       gd \
       zip \
       xml \
       ldap
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
WORKDIR /app
RUN git config --global http.postBuffer 1048576000 \
    && git config --global http.lowSpeedLimit 0 \
    && git config --global http.lowSpeedTime 999999 \

    && git clone --depth 1 https://github.com/sourcentis/deming.git .
RUN mkdir -p storage/framework/views \
    storage/framework/cache \
    storage/framework/sessions \
    bootstrap/cache
RUN composer install --no-interaction
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 8000
CMD ["/start.sh"]
