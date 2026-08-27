# CORS Configuration Conventions

Guidelines for configuring Cross-Origin Resource Sharing (CORS):

- Define allowed origins in `backend/src/main/resources/application.yml` under `cors.allowed-origins`.
- Avoid hardcoding origin URLs in Java source files.
- Enable standard HTTP methods: GET, POST, PUT, DELETE, OPTIONS.
- Ensure Vite frontend origin (`http://localhost:5173`) is permitted during local dev.
