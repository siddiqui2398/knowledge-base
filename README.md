# Greenfield Project Skeleton

A modern full-stack web application structure with agentic workflow automation.

## Project Structure

- `frontend/` - Vue 3 + Vite frontend application
- `backend/` - Spring Boot REST backend application
- `database/` - Database schemas and SQL scripts
- `agents/` - Declarative agent specifications
- `skills/` - Reusable coding and workflow conventions
- `tools/` - Tool integration specs
- `.github/` - GitHub Actions CI/CD workflows & PR template

## Documentation Links

- [AGENTS.md](AGENTS.md) - Agent roster & task routing rules
- [WORKFLOW.md](WORKFLOW.md) - End-to-end task execution workflow
- [CONTRIBUTING.md](CONTRIBUTING.md) - Branching & commit standards

## Local Development Setup

### Frontend (Vue 3)
```bash
cd frontend
npm install
npm run dev
```

### Backend (Spring Boot)
```bash
cd backend
mvn spring-boot:run
```
