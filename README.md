# URL Shortening Service

https://roadmap.sh/projects/url-shortening-service

## Get Started

1. Make sure you have installed Ruby on Rails v8.1.1

2. Run migrations

    ```bash
    bin/rails db:migrate
    ```

3. Run the server

    ```bash
    bin/rails server
    ```

4. Use `curl` to interact with the server.

    ```bash
    curl -X POST http://localhost:3000/shorten \            
    -H "Content-Type: application/json" \
    -d '{ "url": "https://www.youtube.com/watch?v=dQw4w9WgXcQ", "short_code": "abc123" }
    ```
