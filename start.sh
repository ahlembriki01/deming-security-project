#!/bin/bash
cp .env.example .env
sed -i "s/DB_CONNECTION=.*/DB_CONNECTION=mariadb/" .env
sed -i "s/DB_HOST=.*/DB_HOST=mariadb/" .env
sed -i "s/DB_PORT=.*/DB_PORT=3306/" .env
sed -i "s/DB_DATABASE=.*/DB_DATABASE=deming/" .env
sed -i "s/DB_USERNAME=.*/DB_USERNAME=deming_user/" .env
sed -i "s/DB_PASSWORD=.*/DB_PASSWORD=demPassword-123/" .env
php artisan key:generate
until mysql -hmariadb -udeming_user -pdemPassword-123 -e "SELECT 1" >/dev/null 2>&1
do
    echo "Waiting for MariaDB..."
    sleep 5
done
php artisan migrate --see
php artisan storage:link
php artisan db:seed --class=AttributeSeeder
php artisan serve --host=0.0.0.0 --port=8000
