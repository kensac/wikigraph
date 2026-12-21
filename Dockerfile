FROM rust:1-slim@sha256:bdf548b9314415469f081d13981d641e7720fb716ca288af2006993cdf8fd819 AS build
WORKDIR /app
COPY Cargo.toml Cargo.lock ./
COPY src ./src
RUN cargo build --release --bin serve

FROM gcr.io/distroless/cc-debian12@sha256:e5d81ddde149641e2a9ba55be4545bc125c67de07508b03ba4c22e6eb0ded5aa
COPY --from=build /app/target/release/serve /serve
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s \
  CMD ["/serve", "--check"]
ENTRYPOINT ["/serve", "--graph", "/data/graph.bin"]
