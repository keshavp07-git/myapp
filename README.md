# myapp

Minimal Node.js HTTP service (no external dependencies) with GitHub Actions CI.

## Run locally (Node 20+)

    npm ci
    npm test
    npm start        # http://localhost:3000

## Run with Docker

    docker build -t myapp .
    docker run --rm -p 3000:3000 myapp

## Endpoints

| Route         | Response                          |
|---------------|-----------------------------------|
| `GET /`       | `{"message":"Hello from myapp"}`  |
| `GET /health` | `{"status":"ok"}`                 |

## CI

`.github/workflows/ci.yml` runs on pushes to `main` and on pull requests:
install, test, then build the Docker image (the image is not pushed anywhere).

## Push to GitHub

Create an empty repository on GitHub, then:

    git init -b main
    git add .
    git commit -m "Initial commit"
    git remote add origin https://github.com/<your-username>/myapp.git
    git push -u origin main


