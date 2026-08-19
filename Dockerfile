# --- Build Stage ---
FROM node:18-alpine AS firebase-tools
RUN npm install -g firebase-tools

# --- Final Stage ---
FROM nginx:alpine

# Install Java (required for Firebase Emulators) and Node.js
RUN apk add --no-cache openjdk11-jre nodejs npm

# Copy firebase tools from build stage
COPY --from=firebase-tools /usr/local/lib/node_modules /usr/local/lib/node_modules
COPY --from=firebase-tools /usr/local/bin/firebase /usr/local/bin/firebase

# Set working directory
WORKDIR /app

# Copy configuration files
COPY firebase.json .
COPY .firebaserc .
COPY firestore.rules .

# Copy Flutter build output
COPY build/web /usr/share/nginx/html

# Expose ports:
# 80: Nginx
# 4000: Emulator UI
# 9099: Auth Emulator
# 8080: Firestore Emulator
EXPOSE 80 4000 9099 8080

# Start script
RUN echo "#!/bin/sh\nnginx -g 'daemon off;' & firebase emulators:start --project aurimelis-dfd0d" > /app/start.sh
RUN chmod +x /app/start.sh

CMD ["/app/start.sh"]
