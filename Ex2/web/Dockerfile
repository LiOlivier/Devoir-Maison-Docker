FROM alpine:3.16

RUN apk update && apk add --no-cache python3 py3-pip

RUN pip install flask pymysql 

WORKDIR /app

COPY app.py .

EXPOSE 80

CMD [ "python3", "app.py"]
