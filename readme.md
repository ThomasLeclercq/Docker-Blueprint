# Docker full-stack dev environment boilerplate
Boilerplate to start a full-stack (Postgres, .NET and Angular) dev environment inside Docker containers. 
**This setup ensures that no dependency instalation is required on user's machine, besides installing an IDE, Docker and git.**

## Requirements
- IDE
- GIT
- Docker Engine

## Commands

Build the containers

`docker compose build`


Build Angular front-end project in container, sync with the /frontend directory:

`docker compose run --workdir /workspace -rm frontend bash -lc "ng new frontend --routing --style=scss --skip-git"`

***Please notice the use of --workdir to ensure to install the new project at the root of your sync directory. Dockerfile provided is using the new project folder to execute ng serve at bootstrap.***

*More information on Angular ng new: https://v17.angular.io/cli/new*


Build .NET and EF Core project in container, sync with /backend directory:

`docker compose run --workdir /src --rm backend bash -lc "dotnet new webapi --use-controllers -o backend"`


Install Entity Framework and HTTPS certificate:

`docker compose run --rm backend bash -lc "dotnet add package Microsoft.EntityFrameworkCore.InMemory && dotnet new tool-manifest && dotnet tool install dotnet-ef && dotnet dev-certs https --trust "`
