FROM astral/uv:python3.15-alpine@sha256:a35be57a1de9f9da8e1bfa297c227b3a9b936d94325b1d865a95390b5c3c4dd1 AS build

WORKDIR /app

COPY pyproject.toml uv.lock README.md LICENSE.md ./
COPY src ./src

# Installs the versions of uv.lock, so an update is a commit that the pipeline tests
RUN uv sync --locked --no-cache --no-editable --no-python-downloads

FROM python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b

WORKDIR /app

COPY --from=build /app/.venv ./.venv

ENV PATH="/app/.venv/bin:${PATH}" \
    PYTHONUNBUFFERED=1

CMD ["buderus2mqtt"]
