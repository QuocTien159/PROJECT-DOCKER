# Chọn image PHP + Apache
FROM php:8.2-apache

# Cài PDO MySQL và một số extension cần thiết
RUN docker-php-ext-install pdo pdo_mysql mysqli

# Copy toàn bộ code vào container
COPY . /var/www/html/

# Chmod quyền cho thư mục web
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Bật mod_rewrite (nếu dùng routing)
RUN a2enmod rewrite

# Set working directory
WORKDIR /var/www/html

# Expose port
EXPOSE 80
