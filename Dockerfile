FROM qgis/qgis:3.40.0

# Set environment variables for QGIS and python
ENV QGIS_PREFIX_PATH=/usr
ENV QT_QPA_PLATFORM=offscreen
ENV XDG_RUNTIME_DIR=/tmp/runtime-root
ENV PYTHONPATH=/usr/share/qgis/python/plugins

ENV XDG_CONFIG_HOME=/home/ubuntu/.config
ENV XDG_CACHE_HOME=/home/ubuntu/.cache

RUN mkdir -p \
    /app \
    /home/ubuntu/.config \
    /home/ubuntu/.cache \
    && chown -R ubuntu:ubuntu /app /home/ubuntu

RUN mkdir -p /tmp/runtime-root \
    && chown ubuntu:ubuntu /tmp/runtime-root \
    && chmod 700 /tmp/runtime-root

COPY --chown=ubuntu:ubuntu . /app
WORKDIR /app


# Note: the file EXTERNALLY-MANAGED prevents pip3 from installing packages
RUN rm /usr/lib/python3.12/EXTERNALLY-MANAGED && \
    pip3 install -r requirements.txt

# Set entrypoint and default argument
USER ubuntu
ENTRYPOINT [ "python3", "/app/main.py" ]
CMD ["--help"]
