# syntax=docker/dockerfile:1

ARG VERSION

FROM ghcr.io/getpaseo/paseo:${VERSION}

ARG CLAUDE_CODE_VERSION
ARG CODEX_VERSION

USER root

RUN apt-get update \
    && apt-get install --yes --no-install-recommends \
        ca-certificates \
        ripgrep \
    && rm -rf /var/lib/apt/lists/* \
    # The agent CLIs update themselves by default, which a rootless image cannot do.
    && npm install --global --no-audit --no-fund \
        "@anthropic-ai/claude-code@${CLAUDE_CODE_VERSION}" \
        "@openai/codex@${CODEX_VERSION}" \
    && npm cache clean --force

ENV DISABLE_AUTOUPDATER=1 \
    DISABLE_TELEMETRY=1 \
    DISABLE_ERROR_REPORTING=1

# The base image entrypoint keeps running as the paseo user (uid 1000).
USER 1000:1000
