FROM nginx:alpine

# 1. Definisikan ARG dengan data milik Anda
ARG SITE_NAME="Portofolio Nabhan"
ARG TAGLINE="Usaha tidak mengkhianati hasil"
ARG LAUNCH_DATE="4 Juli 2026"
ARG OWNER_NAME="Nabhan Alwi Ar-Rifqi"
ARG CONTACT_EMAIL="ar.rifqi2006@gmail.com"
ARG RUNTIME_ENV="production"

# 2. Jadikan RUNTIME_ENV sebagai Environment Variable agar lolos pengecekan runtime (docker inspect)
ENV RUNTIME_ENV=${RUNTIME_ENV}

# 3. Copy file HTML & CSS bawaan soal ke folder default Nginx
COPY html/ /usr/share/nginx/html/

# 4. Set zona waktu Jakarta, generate waktu otomatis, inject ke HTML, lalu hapus package tzdata
RUN apk add --no-cache tzdata && \
    cp /usr/share/zoneinfo/Asia/Jakarta /etc/localtime && \
    echo "Asia/Jakarta" > /etc/timezone && \
    # Generate format: dd Mmm yyyy HH:MM WIB (Contoh: 04 Jul 2026 10:34 WIB)
    BUILD_TIME=$(date +"%d %b %Y %H:%M WIB") && \
    # Eksekusi penggantian teks placeholder menggunakan perintah sed
    sed -i "s/SITE_NAME_PLACEHOLDER/${SITE_NAME}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/TAGLINE_PLACEHOLDER/${TAGLINE}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/LAUNCH_DATE_PLACEHOLDER/${LAUNCH_DATE}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/OWNER_NAME_PLACEHOLDER/${OWNER_NAME}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/CONTACT_EMAIL_PLACEHOLDER/${CONTACT_EMAIL}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/RUNTIME_ENV_PLACEHOLDER/${RUNTIME_ENV}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/BUILD_TIME_PLACEHOLDER/${BUILD_TIME}/g" /usr/share/nginx/html/index.html && \
    # Hapus kembali package tzdata agar image tetap ringan
    apk del tzdata

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
