FROM python:3.10-slim

# Install system dependencies (FFmpeg and Curl for Deno)
RUN apt-get update && apt-get install -y ffmpeg curl && rm -rf /var/lib/apt/lists/*

# Install Deno (The JS Runtime yt-dlp now requires for YouTube)
RUN curl -fsSL https://deno.land/x/install/install.sh | sh
ENV DENO_INSTALL="/root/.deno"
ENV PATH="$DENO_INSTALL/bin:$PATH"

WORKDIR /app
COPY . .
RUN pip install -r requirements.txt

# Run with Gunicorn for production speed
CMD ["gunicorn", "--bind", "0.0.0.0:10000", "app:app"]
