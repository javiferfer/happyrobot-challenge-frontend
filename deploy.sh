#!/bin/bash

# This script deploys a Google Cloud Run service based on the specified environment (dev, pre, or pro).
# It sets environment-specific variables, reads the revision suffix from a version file,
# and then uses the gcloud command to deploy the service with appropriate parameters.
#
# Usage ([environment] can be "dev" or "pro"):
# ./deploy.sh [environment]
#
# Example:
# ./deploy.sh dev

# Welcome message
echo ""
echo "*======================================================*"
echo "|                                                      |"
echo "|     WELCOME TO PLIFT-FRONTEND DEPLOYER IN GCP    |"
echo "|                                                      |"
echo "*======================================================*"
echo ""

# Prompt for the Environment ID and validate that it's a valid option
read -p "Please enter the Environment ID (dev, pro): " ENV
# Validate that the environment_id is correct
if [[ "$ENV" != "dev" && "$ENV" != "pro" ]]
  then
    echo $ENV
    echo "Error: Invalid Environment ID. It must be "dev", "pro"."
    exit 1
elif [[ "$ENV" == "dev" ]]
  then
    APP_NAME="happyrobot-challenge-frontend-dev"
    SERVICE_ACCOUNT="cloud-run-deployer@happyrobot-472619.iam.gserviceaccount.com"
    APP_SETTINGS=./app_settings/app_dev_gcp.yaml
else
  APP_NAME="happyrobot-challenge-frontend-pro"
  SERVICE_ACCOUNT="cloud-run-deployer@happyrobot-472619.iam.gserviceaccount.com"
  APP_SETTINGS=./app_settings/app_pro_gcp.yaml
fi

# set common variables
REGION="europe-southwest1"
PROJECT_ID="happyrobot-472619"
ARTIFACT_REGISTRY="europe-southwest1-docker.pkg.dev/happyrobot-472619/happyrobot"

echo "Configuring Docker for Artifact Registry..."
gcloud auth configure-docker europe-southwest1-docker.pkg.dev

echo "Setting project..."
gcloud config set project $PROJECT_ID

# Build Docker image
docker build -t $ARTIFACT_REGISTRY/$APP_NAME:latest .

# Push image to Google Container Registry
docker push $ARTIFACT_REGISTRY/$APP_NAME:latest

# Deploy Cloud Run using the pushed image
gcloud run deploy $APP_NAME \
    --region=$REGION \
    --image=$ARTIFACT_REGISTRY/$APP_NAME:latest \
    --project=$PROJECT_ID \
    --port=8501 \
    --service-account $SERVICE_ACCOUNT \
    --max-instances 10 \
    --env-vars-file $APP_SETTINGS \
    --memory 1Gi 

# Exit with success code
exit 0
