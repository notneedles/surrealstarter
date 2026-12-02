FROM rustlang/rust:nightly

WORKDIR /app

COPY Cargo.toml Cargo.lock ./
COPY .env ./.env
COPY src src/

RUN cargo build --release

ENV $(cat .env | xargs)

CMD ["./target/release/surrealstarter"]
