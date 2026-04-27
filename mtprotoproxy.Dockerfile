FROM python:3.9-slim
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*
RUN git clone https://github.com/alexbers/mtprotoproxy.git /app
WORKDIR /app
RUN pip install --no-cache-dir cryptography
EXPOSE 443
CMD ["python3", "mtprotoproxy.py", "--port", "443", "--secret", "dd00112233445566778899aabbccddeeff", "--adtag", "c_344"]
