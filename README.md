# 🧮 Secure Containerized Flask Calculator
مشروع تعليمي لبناء Microservice آمنة باستخدام Python و Docker.

## 🚀 المميزات (Features)
- **Production-Ready**: يستخدم سيرفر `Gunicorn` بدلاً من سيرفر Flask التطويري.
- **Security-First**: الكونتينر لا يعمل بصلاحيات الـ `root`.
- **Lightweight**: مبني على `python:3.9-slim` لتقليل المساحة.
- **RESTful API**: يدعم العمليات الحسابية الأساسية (جمع، طرح، ضرب، قسمة).

## 🛠️ التكنولوجيات المستخدمة
- Python (Flask)
- Docker
- Gunicorn

## 📦 تشغيل المشروع (How to Run)
1. **بناء الـ Image:**
   ```bash
   docker build -t flask-calc:v1.0 .