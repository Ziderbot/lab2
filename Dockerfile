FROM python:3.11-slim
RUN mkdir /Isakov
WORKDIR /Isakov
COPY lab2.py .
RUN pip install googletrans==3.1.0a0
CMD ["python", "lab2.py"]
