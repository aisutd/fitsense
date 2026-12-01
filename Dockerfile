FROM node:20-alpine

WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of your application code
COPY . .

# Expose the port your dev server runs on (e.g., 3000, 5173 for Vite)
EXPOSE 5173

# Start the development server
CMD ["npm", "run", "dev", "--", "--host"]