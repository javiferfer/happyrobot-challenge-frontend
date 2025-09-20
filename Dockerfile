# Official lightweight Python image
FROM python:3.12.3-slim

# Copy local code to the container image
WORKDIR /app
COPY . /app

# Update pip
RUN pip install --upgrade pip

# Install dependencies
RUN pip --no-cache-dir install -r requirements.txt

CMD ["python", "-m", "streamlit", "run", "app.py", "--server.enableCORS=false"]
