# Use the lightweight Nginx image to serve the static frontend.
FROM nginx:alpine

# Copy the HTML, CSS and JavaScript files into Nginx's web directory.
COPY index.html style.css script.js /usr/share/nginx/html/

# Nginx listens on port 80 inside the container.
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
