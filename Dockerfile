FROM golang:1.27.4-alpine

WORKDIR /app

COPY go.mod ./
RUN go mod download

COPY . .
RUN go build -o /mkw-dwc .

CMD ["/mkw-dwc"]
