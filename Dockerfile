# 1. القاعدة الأساسية (The Base)
FROM python:3.11-slim

# 2. تحسين أداء Python جوه الـ Container
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# 3. تأمين النظام (Security - Non-root User)
RUN adduser --disabled-password --gecos "" calcuser

# 4. تحديد مكان العمل (Working Directory)
WORKDIR /home/calcuser/app

# 5. التعامل مع المكتبات (Dependencies)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 6. نسخ الكود (Copying Source Code)
COPY app/ ./app/

# 7. تغيير الصلاحيات (Ownership)
RUN chown -R calcuser:calcuser /home/calcuser/app

# 8. التبديل للمستخدم الآمن
USER calcuser

# 9. فتح المنفذ (Port)
EXPOSE 5000

# 10. أمر التشغيل النهائي (The Entrypoint)
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app.main:app"]