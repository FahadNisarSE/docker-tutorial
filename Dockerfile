# 1. Start from the official Node.js image
FROM node:20-alpine

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy package.json first (so Docker caches this layer)
COPY package.json ./

# 4. Install dependencies
RUN npm install

# 5. Copy the rest of the app source code
COPY . .

# 6. Tell Docker which port the app listens on (documentation only)
EXPOSE 3000

# 7. Command to run when the container starts
CMD ["node", "app.js"]
