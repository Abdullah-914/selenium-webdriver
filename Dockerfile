FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends wget unzip ca-certificates \
 && wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
 && apt-get install -y --no-install-recommends ./google-chrome-stable_current_amd64.deb \
 && CV=$(google-chrome --version | awk '{print $3}') \
 && wget -q https://storage.googleapis.com/chrome-for-testing-public/$CV/linux64/chromedriver-linux64.zip \
 && unzip -q chromedriver-linux64.zip \
 && mv chromedriver-linux64/chromedriver /usr/bin/chromedriver \
 && chmod +x /usr/bin/chromedriver \
 && pip install --no-cache-dir selenium \
 && rm -rf chromedriver-linux64* google-chrome-stable_current_amd64.deb /var/lib/apt/lists/*
COPY firsttest.py .
CMD ["python", "firsttest.py"]

