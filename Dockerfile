FROM rust:1.70-alpine AS builder

WORKDIR /app

COPY Cargo.toml Cargo.lock ./
COPY src ./src

RUN cargo build --release

FROM alpine:latest
RUN apk --no-cache add ca-certificates
WORKDIR /root/

COPY --from=builder /app/target/release/auto-repo-mowiauto-8 .

CMD ["./auto-repo-mowiauto-8"]
