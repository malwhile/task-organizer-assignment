FROM node:latest

# Set working directoy
WORKDIR /usr/src/app

# Copy dependencies and install
RUN npm install -g sibilant

# Copy code
COPY task-organizer.lisp .

CMD sibilant -x -f task-organizer.lisp

