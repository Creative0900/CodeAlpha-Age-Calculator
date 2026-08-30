FROM nginx:1.27-alpine

# Remove the default Nginx site
RUN rm -rf /usr/share/nginx/html/*

# Copy the application
COPY age-calculator.html /usr/share/nginx/html/index.html

# Copy production Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://127.0.0.1/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
