#!/bin/bash

FRONTEND_PROJECT_NAME=frontend-project
BACKEND_PROJECT_NAME=backend-project

docker compose build

# Frontend Angular project
docker compose run --workdir /workspace --rm frontend bash -lc "\
  ng new $FRONTEND_PROJECT_NAME --routing --style=scss --skip-git"

# Backend .NET and EF Core project
docker compose run --workdir /src --rm backend bash -lc "\
  dotnet new webapi --use-controllers -o $BACKEND_PROJECT_NAME"

# Backend EF Core + HTTPS Certificates
docker compose run --rm backend bash -lc "\ 
  dotnet add package Microsoft.EntityFrameworkCore.InMemory && \
  dotnet dev-certs https --trust && \
  dotnet new tool-manifest && dotnet tool install dotnet-ef"
