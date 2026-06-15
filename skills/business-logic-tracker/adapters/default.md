# Adapter: Node / TypeScript (default)

Covers: Next.js (App Router and Pages), Express, NestJS, Fastify, generic Node services. ORMs in priority order: Prisma, Drizzle, TypeORM, Sequelize.

This is the fallback adapter. Use it when no other adapter matches, or when the detected stack is JS/TS-flavored.

## Project layout markers

- `package.json` with one of: `next`, `react`, `express`, `@nestjs/core`, `fastify`
- `tsconfig.json`
- `prisma/schema.prisma` (Prisma) or `drizzle.config.ts` (Drizzle)

## Where rules live (Step 1 fallbacks)

- `docs/BUSINESS_LOGIC_CURRENT.md`
- `docs/business-rules.md`
- `docs/admin-business-rules.md`
- `.kiro/specs/**/*.md`
- `README.md` (last resort)

## Where API contracts live

- `docs/api-contracts*.md`, `docs/admin-api-contracts*.md`
- Route handlers:
  - Next.js App Router: `app/**/route.ts`, server actions (`'use server'`)
  - Next.js Pages: `pages/api/**/*.ts`
  - NestJS: `src/**/*.controller.ts` with `@Controller`, `@Get`, `@Post`, etc.
  - Express / Fastify: `routes/**/*.ts`, `src/routes/**/*.ts`, `app.get(...)`, `router.post(...)`
- OpenAPI / Swagger: `openapi.yaml`, `swagger.json`, `apps/*/openapi.*`

## Where the schema lives

- `prisma/schema.prisma` (primary if present) — `model X { ... }` blocks, `enum X { ... }` blocks
- Drizzle: `drizzle/**/*.ts`, `db/schema.ts` — `pgTable(...)`, `mysqlTable(...)`
- TypeORM: `src/entities/**/*.ts` — classes with `@Entity()` decorator
- Sequelize: `models/**/*.ts` — `sequelize.define(...)` or class extends `Model`
- Migrations: `prisma/migrations/**/*.sql`, `migrations/**/*.{ts,js,sql}`, `drizzle/**/*.sql`

## Where models/entities live (coverage holes)

- Prisma `model X { ... }` blocks
- TypeORM `@Entity()` classes
- Drizzle `pgTable()` / `mysqlTable()` declarations
- Sequelize `sequelize.define(...)` / `class X extends Model`

Skip junction-only tables with only FK columns.

## Where specs live

- `.kiro/specs/**/*.md`

## Stack quirks

- **Prisma enum drift** is the most common drift: rule says "status can be A/B/C", schema enum has only A/B. Always cross-check `enum X { ... }` blocks.
- **Next.js Server Actions** (`'use server'`) hide business logic outside `route.ts` — search both.
- **NestJS Guards / Interceptors / Pipes** can enforce rules invisibly to the controller — search `*.guard.ts`, `*.interceptor.ts`, `*.pipe.ts` for any rule mentioning auth or transformation.
- **Soft deletes**: Prisma middleware patterns or `deleted_at` columns. If BLC says "archived", look for both.
- **Zod schemas** (`schemas/*.ts`, `*.schema.ts`) often duplicate validation that lives in the DB schema — drift hides between them.

## Search patterns (regex)

- Prisma models: `^model\s+(\w+)\s*\{`
- Prisma enums: `^enum\s+(\w+)\s*\{`
- TypeORM entities: `@Entity\s*\(`
- Next.js App Router routes: `export\s+(async\s+)?function\s+(GET|POST|PUT|PATCH|DELETE)`
- NestJS controllers: `@(Controller|Get|Post|Put|Patch|Delete)\s*\(`
- Express routes: `(app|router)\.(get|post|put|patch|delete)\s*\(\s*['"]([^'"]+)`
- Zod schemas: `z\.object\s*\(\s*\{`

## Drift hotspots

- **Rule says "field X is unique"** → Prisma `@unique` or `@@unique([...])`. Check the schema; absence is drift.
- **Rule says "max length N"** → Prisma `@db.VarChar(N)` / Zod `.max(N)` / class-validator `@MaxLength(N)`. All three should agree.
- **Rule says "endpoint Y returns paginated"** → check the route handler return type and any pagination wrapper. Naked `return data` without `{ data, total, page }` is drift.
- **Rule says "X happens daily"** → cron jobs (`node-cron`), BullMQ repeating jobs, Vercel cron config, Next.js cron routes. Search all.
- **Rule says "only role X can do Y"** → NestJS `@Roles()` decorator, Next.js middleware, Express auth middleware. The rule must show up at one of these.
