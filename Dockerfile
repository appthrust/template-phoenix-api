FROM elixir:1.18-slim AS builder

RUN apt-get update \
  && apt-get install -y --no-install-recommends build-essential ca-certificates git \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

ENV MIX_ENV=prod

RUN mix local.hex --force && mix local.rebar --force

COPY mix.exs ./
COPY config ./config
COPY lib ./lib

RUN mix deps.get --only prod \
  && mix deps.compile \
  && mix release

FROM debian:trixie-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates libstdc++6 libncurses6 openssl \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=builder /app/_build/prod/rel/template_phoenix_api ./

ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8
ENV PORT=4000
EXPOSE 4000

CMD ["bin/template_phoenix_api", "start"]
