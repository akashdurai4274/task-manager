FROM node:20

WORKDIR /app

RUN corepack enable 

COPY . .

RUN pnpm install --frozen-lockfile

EXPOSE 3000

CMD [ "pnpm", "run", "dev" ]
