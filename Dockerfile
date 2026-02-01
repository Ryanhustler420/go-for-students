FROM golang:1.24-bookworm

# System deps
RUN apt-get update && apt-get install -y \
    python3 \
    python3-venv \
    python3-pip \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Python virtual environment (PEP 668 safe)
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

RUN pip install --upgrade pip
RUN pip install jupyterlab notebook

# ---- Go tools (PINNED versions) ----
RUN go install golang.org/x/tools/cmd/goimports@v0.18.0
RUN go install golang.org/x/tools/gopls@v0.20.0

# Install GoNB
RUN go install github.com/janpfeifer/gonb@latest

# Register Go kernel
RUN /go/bin/gonb --install

WORKDIR /workspace
EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser", "--allow-root"]
