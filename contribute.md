## manual installation
npm install
npx prisma migrate dev
npx prisma generate
npm run build 
npm run start


## docker installation
- install docker
- start a network - docker network create user_project
- start a postgres
    - docker run --network user_project --name postgres -e POSTGRES_PASSWORD=risheek -d -p 5432:5432 postgres
- build the project image
    - docker build --network=host -t my_project
- run the image
    - docker run -e DATABASE_URL=postgresql://      postgres:mysecretpassword@postgres:5432/postgres --network user_project -p 3000:3000 my_project

## docker compose up installation
