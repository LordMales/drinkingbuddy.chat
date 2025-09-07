# ---- Build image ----
FROM hexpm/elixir:1.18.4-erlang-26.2.5.10-ubuntu-focal-20250404 AS build
RUN apt-get update && apt-get install -y build-essential git curl nodejs npm
WORKDIR /app

# Elixir tooling
RUN mix local.hex --force && mix local.rebar --force

# Deps first for caching
COPY mix.exs mix.lock ./
COPY config config
RUN MIX_ENV=prod mix deps.get --only prod
RUN MIX_ENV=prod mix deps.compile

# If you have /assets (even if API, skip if not present)
#COPY assets assets
#RUN [ -d assets ] && npm ci --prefix assets && npm run build --prefix assets || true
#RUN MIX_ENV=prod mix assets.deploy

# App code
COPY lib lib
COPY priv priv
RUN MIX_ENV=prod mix compile
RUN MIX_ENV=prod mix release

# ---- Run image ----
FROM debian:bookworm-slim AS runner
ARG DEBIAN_FRONTEND=noninteractive
ENV DEBIAN_FRONTEND=noninteractive TZ=Etc/UTC
ENV LANG=C.UTF-8
RUN apt-get update && apt-get install -y --no-install-recomends openssl ca-certificates ncurses-base && rm -rf /var/lib/apt/lists/*
WORKDIR /app
RUN useradd --create-home app
COPY --from=build /app/_build/prod/rel/drinkingbuddychat ./
RUN chown -R app:app /app
USER app

ENV PHX_SERVER=true MIX_ENV=prod PORT=4000
EXPOSE 4000

CMD ["bin/drinkingbuddychat","start"]
