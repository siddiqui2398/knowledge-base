# Spring REST Conventions

Guidelines for authoring Spring Boot REST endpoints:

- Use `@RestController` and `@RequestMapping("/api")`.
- Return proper HTTP status codes via ResponseEntity or default mappings.
- Return structured JSON payloads rather than plain strings.
- Separate controller mapping logic from service layer business logic.
