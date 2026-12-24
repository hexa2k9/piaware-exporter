FROM cgr.dev/chainguard/wolfi-base:latest AS builder

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

WORKDIR /work
ADD requirements.txt /work

RUN set -eux \
  && apk add --no-cache python-3.14 py3.14-pip py3.14-virtualenv \
  && python3.14 -m virtualenv /opt/virtualenv \
  && /opt/virtualenv/bin/pip install -r requirements.txt

FROM cgr.dev/chainguard/wolfi-base:latest

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

RUN apk add --no-cache python-3.14

ADD piaware_exporter /opt/piaware-exporter
COPY --from=builder /opt/virtualenv /opt/virtualenv

EXPOSE 9101

ENTRYPOINT ["/opt/virtualenv/bin/python", "/opt/piaware-exporter/main.py"]
CMD ["--help"]
