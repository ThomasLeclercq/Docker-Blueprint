FROM node:25-bookworm

WORKDIR /workspace

RUN bash -lc "npm i -g @angular/cli@latest"

EXPOSE 4200

WORKDIR /workspace/ledger-frontend

CMD ["bash", "-lc", "npm install && ng serve --host 0.0.0.0 --port 4200 --poll 2000"]
