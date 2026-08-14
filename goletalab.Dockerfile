FROM golang:1.26.5

WORKDIR /app

ENV GOPROXY=https://goproxy.cn,direct
ENV GOSUMDB=sum.golang.google.cn

COPY . .

RUN go mod download

RUN go build ./...

CMD ["bash"]
