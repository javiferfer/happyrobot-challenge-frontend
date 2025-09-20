# happyrobot-challenge-frontend

## How To

### Installing a virtual environment

Install Python:
```bash
sudo apt update
sudo apt upgrade
apt search python3.12-venv
sudo apt install python3.12-venv
```

Create the virtual environment:
```bash
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

Every time a new library is installed it is necessary to add it to the `requirements.txt`. To do so, run the following command:
```bash
pip install pipreqs
```

### Run app

To run streamlit locally, first create an `.env` file with the following content:
```bash
API_URL=mock
```

To use the Backend Cloud Run, set it to:
```bash
API_URL=<TO BE FILLED>
```

Then, run the following command:
```bash
python -m streamlit run app.py  --server.address=127.0.0.1 --server.enableCORS=false
```
(The app.py file contains the main code that will be executed when the specified command is run.)

## Deploy

If facing issues when deploying, run the following commands.

Firstly, authenticate with your user:
```bash
gcloud auth login
```

Secondly, check the project ID:
```bash
gcloud project list
```
