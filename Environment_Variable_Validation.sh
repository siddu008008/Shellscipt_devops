
#!/bin/bash

APP_ENV=$APP_ENV
APP_PORT=${APP_PORT:-3000}

if [ "$APP_ENV" = "dev" ] || [ "$APP_ENV" = "qa" ] || [ "$APP_ENV" = "prod" ]
then
    echo "Environment: $APP_ENV"
else
    echo "Invalid Environment"
    exit 1
fi

echo "Port: $APP_PORT"

echo "Validation successful!"

