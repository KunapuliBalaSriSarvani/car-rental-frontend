# CHANGED: Use Node 22 (required by newer Vite)
FROM node:22-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --silent

COPY . .

# CHANGED: Expose Vite's default port
EXPOSE 5173

# CHANGED: Add --host so Docker can see the app
CMD ["npm", "run", "dev", "--", "--host"]