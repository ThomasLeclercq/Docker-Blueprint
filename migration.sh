#!/bin/bash

docker compose run --rm backend bash -lc "\
  dotnet tool restore && dotnet ef migrations add InitialCreate && \
  dotnet ef database update"