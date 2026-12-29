FROM node:24

WORKDIR /usr/src/app

ENV VITE_BACKEND_URL=http://localhost:8080/api

COPY . .

RUN npm install

RUN npm run build

RUN npm install -g serve

RUN echo $VITE_BACKEND_URL

CMD ["npm", "run", "dev", "--", "--host"]