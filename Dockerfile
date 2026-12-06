# 1-ci mərhələ: asılılıqların quraşdırılması
FROM public.ecr.aws/docker/library/python:3.9-slim-buster AS builder
WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt
 
# 2-ci mərhələ: minimal icra mühiti
FROM public.ecr.aws/docker/library/python:3.9-slim-buster
RUN useradd --uid 10001 --no-create-home appuser
WORKDIR /app
COPY --from=builder /install /usr/local
COPY app.py .
USER 10001
EXPOSE 8080
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "app:app"]
