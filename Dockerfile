# Stage 1: Build the React Client
FROM node:18-alpine as client-builder
WORKDIR /app/client

COPY client/package*.json ./
RUN npm install

COPY client/ .
RUN npm run build


# Stage 2: Production Server
FROM node:18-alpine
WORKDIR /app

RUN apk add --no-cache ffmpeg

COPY server/package*.json ./
RUN npm install --production

COPY server/ .

COPY --from=client-builder /app/client/dist ./client/dist

ENV NODE_ENV=production
ENV PORT=10000

EXPOSE 10000

CMD ["node", "index-minimal.js"]
