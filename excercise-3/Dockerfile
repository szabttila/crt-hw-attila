FROM alpine:3.19

ARG BINARY=rest_1.0_linux_amd64

WORKDIR /app

COPY ${BINARY} ./server

RUN chmod +x ./server

EXPOSE 8080

CMD ["./server"]
