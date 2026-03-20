# syntax=docker/dockerfile:1
# ---------------------------------------------------------
# Dockerfile - Pattern : Multi-stage Build (Expert uv)
# Role : Image de production légère et sécurisée pour le pipeline
# ---------------------------------------------------------

# Étape 1 : Builder
FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim AS builder

ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy

WORKDIR /app
COPY pyproject.toml uv.lock ./
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --frozen --no-install-project --no-dev

# Étape 2 : Runtime
FROM python:3.12-slim-bookworm

WORKDIR /app
COPY --from=builder /app/.venv /app/.venv
ENV PATH="/app/.venv/bin:$PATH"

# Copie du code du projet
COPY . .

# Définition du point d'entrée
ENTRYPOINT ["dbt"]
CMD ["build"]
