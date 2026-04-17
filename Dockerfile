# /backend/Dockerfile
FROM node:18-alpine

WORKDIR /app

# نسخ ملفات الاعتماديات فقط أولاً للاستفادة من الكاش
COPY package*.json ./

# التثبيت لبيئة الإنتاج فقط
RUN npm ci --only=production

# نسخ باقي ملفات المشروع
COPY . .

# Cloud Run يتوقع المنفذ 8080 افتراضياً
EXPOSE 8080

CMD ["node", "server.js"]