FROM quay.io/jupyter/pyspark-notebook:latest

WORKDIR /home/jovyan/work

COPY requirements.txt /tmp/requirements.txt
RUN if grep -qvE '^\s*(#|$)' /tmp/requirements.txt; then \
        pip install --no-cache-dir -r /tmp/requirements.txt; \
    fi
