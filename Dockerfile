FROM nginx:alpine

# Удаляем стандартный index.html
RUN rm -rf /usr/share/nginx/html/*

# Копируем наш index.html в директорию веб-сервера
COPY index.html /usr/share/nginx/html/

# Опционально: Изменяем конфигурацию nginx (если нужно)
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]