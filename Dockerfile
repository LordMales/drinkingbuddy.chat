# Use Elixir 1.18.4 with Erlang 26
FROM elixir:1.18.4-otp-26-alpine AS build

# Install build dependencies
RUN apk add --no-cache build-base git python3 curl

# Prepare build dir
WORKDIR /app

# Install hex + rebar
RUN mix local.hex --force && \
    mix local.rebar --force

# Set build ENV
ENV MIX_ENV=prod

# Install mix dependencies
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mkdir config

# Copy compile-time config files before we compile dependencies
# to ensure any relevant config change will trigger the dependencies
# to be re-compiled.
COPY config/config.exs config/prod.exs config/
RUN mix deps.compile

# Copy priv at build time since we may need it for assets
COPY priv priv

# Copy application code
COPY lib lib

# Compile the release
RUN mix compile

# Copy runtime configuration files
COPY config/runtime.exs config/

# Assemble the release
RUN mix release

# Start a new build stage so that the final image will only contain
# the compiled release and other runtime necessities
FROM alpine:3.20 AS app

# Install runtime dependencies
RUN apk add --no-cache libstdc++ openssl ncurses-libs curl

# Set the locale
ENV LANG en_US.UTF-8
ENV LANGUAGE en_US:en
ENV LC_ALL en_US.UTF-8

WORKDIR /app
RUN chown nobody /app

# Set runner ENV
ENV MIX_ENV=prod

# Only copy the final release from the build stage
COPY --from=build --chown=nobody:root /app/_build/prod/rel/drinkingbuddychat ./

USER nobody

# Expose port 4000
EXPOSE 4000

# Start the Phoenix server
CMD ["/app/bin/drinkingbuddychat", "start"]