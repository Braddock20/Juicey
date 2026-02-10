FROM python:3.10-slim

# Install system dependencies
# Added 'unzip' so Deno can install, and 'procps' for better process management
RUN apt-get update && apt-get install -y \
    ffmpeg \
    curl \
    unzip \
    procps \
    && rm -rf /var/lib/apt/lists/*

# Install Deno (Required for yt-dlp to handle YouTube's 2026 signature checks)
RUN curl -fsSL https://deno.land/x/install/install.sh | sh
ENV DENO_INSTALL="/root/.deno"
ENV PATH="$DENO_INSTALL/bin:$PATH"

WORKDIR /app
COPY . .
RUN pip install -r requirements.txt

# Render uses port 10000 by default for Docker web services
CMD ["gunicorn", "--bind", "0.0.0.0:10000", "app:app"]
