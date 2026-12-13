# trixie фиксируем явно: в bookworm пакеты называются без суффикса t64
FROM python:3.11-slim-trixie
LABEL org.opencontainers.image.source=https://github.com/soulj57rus/proxy_avito_parser

ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install \
-y --no-install-recommends --no-install-suggests \
	libatk-bridge2.0-0t64 \
	libatk1.0-0t64 \
	libatspi2.0-0t64 \
	libcairo2 \
	libcups2 \
	libdbus-1-3 \
	libdrm2 \
	libgbm1 \
	libglib2.0-0t64 \
	libnspr4 \
	libnss3 \
	libpango-1.0-0 \
	libxcomposite1 \
	libxdamage1 \
	libxfixes3 \
	libxrandr2 \
	libxkbcommon0 \
	libasound2 \
	fonts-liberation \
	&& apt-get clean \
	&& rm -rf /var/lib/apt/lists/*

COPY requirements.txt /app/requirements.txt
WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt \
    && pip install --no-cache-dir "fastapi==0.115.14" "websockets==13.1"

# Браузер используется только для извлечения cookies в desktop-режиме.
# В Docker авторизация выполняется через «Cookies из curl» в веб-интерфейсе.

COPY . /app
COPY entrypoint.sh /

RUN mkdir -p /app/data

ENV PYTHONPATH=/app

ENTRYPOINT ["/bin/bash", "/entrypoint.sh"]
