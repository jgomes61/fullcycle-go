FROM golang:1.26.12-alpine AS build
WORKDIR /src
COPY go.mod main.go ./
RUN CGO_ENABLED=0 go build -trimpath -buildvcs=false -ldflags="-s -w -buildid=" -o /fullcycle . \
    && test "$(wc -c < /fullcycle)" -lt 2000000

FROM scratch
COPY --from=build /fullcycle /fullcycle
USER 65532:65532
ENTRYPOINT ["/fullcycle"]
