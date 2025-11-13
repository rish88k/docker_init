FROM node:20-alpine

WORKDIR /app

COPY ./package.json ./package.json
COPY ./package-lock.json ./package-lock.json

RUN npm install

COPY . .

ENV DATABASE_URL = postgresql://neondb_owner:npg_2uRiDVk5GHIl@ep-wild-field-a1aeynwo-pooler.ap-southeast-1.aws.neon.tech/neondb?sslmode=require&channel_binding=require

RUN npx prisma migrate dev
RUN npx prisma generate
RUN npm run build

CMD [ "npm", "run", "dev:docker"]