# ---------- Build Stage ----------
FROM python:3.10-slim AS builder

WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY src/ /build/
RUN mkdocs build --clean

# ---------- Runtime Stage ----------
FROM nginx:1.27-alpine

COPY --from=builder /build/site/ /usr/share/nginx/html/
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
