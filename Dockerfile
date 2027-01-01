FROM astral/uv:python3.12-alpine@sha256:4a6eed739e4bd2b1a2f3a8103d8dc09c1132ae391f06f1368a8bfc7de1963943 AS build

WORKDIR /app

COPY pyproject.toml uv.lock README.md LICENSE.md ./
COPY src ./src

# Installs the versions of uv.lock, so an update is a commit that the pipeline tests
RUN uv sync --locked --no-cache --no-editable --no-python-downloads

FROM python:3.12-alpine@sha256:3ed2b2d6f92e4b4fce1ae0ea0e6759f05799626387ec288962e947565ab7d3dc

WORKDIR /app

COPY --from=build /app/.venv ./.venv

ENV PATH="/app/.venv/bin:${PATH}" \
    PYTHONUNBUFFERED=1

CMD ["buderus2mqtt"]
