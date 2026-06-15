# Adapter: .NET (C# / F#)

Covers: ASP.NET Core (Web API, MVC, Minimal API), worker services, console apps. ORM: EF Core (primary), Dapper. Schedulers: Hangfire, Quartz.NET.

## Project layout markers

- `*.sln` / `*.csproj` / `*.fsproj` / `global.json`
- `Program.cs` (top-level statements or classic `Main`)
- `Startup.cs` (older template) — DI registration and pipeline wiring
- `appsettings.json` + `appsettings.{Env}.json` — configuration; common location for connection strings

## Where rules live (Step 1 fallbacks)

- `docs/BUSINESS_LOGIC_CURRENT.md`
- `docs/business-rules.md`
- `README.md` (.NET shops often keep rules here)
- `.kiro/specs/**/*.md` (Kiro projects often keep all rule docs in specs)

## Where API contracts live

- `docs/api-contracts*.md` (rare in .NET; check anyway)
- **Controllers are the canonical contract**: `**/Controllers/*.cs`
  - `[Route("...")]` on the class — base path
  - `[HttpGet]`, `[HttpPost]`, `[HttpPut]`, `[HttpDelete]`, `[HttpPatch]` on actions — verb + sub-path
  - Action method names + parameter / return types describe request/response
  - `[ProducesResponseType(...)]` declares status codes
  - XML doc comments (`/// <summary>`) feed Swagger
- **Minimal API** endpoints in `Program.cs`: `app.MapGet(...)`, `app.MapPost(...)`, `app.MapGroup(...)`
- **Swashbuckle / NSwag**: registered in `Program.cs` / `Startup.cs::ConfigureServices`. The generated OpenAPI is the contract — check for `services.AddSwaggerGen(...)` and any XML include.

## Where the schema lives

- **EF Core DbContext**: `**/*Context.cs` — `DbSet<T>` properties enumerate the entities the context manages
- **`OnModelCreating`** overrides:
  - `entity.ToTable("...")` — table-name override
  - `HasColumnName("...")`, `HasColumnType("...")` — column overrides
  - `HasIndex(...).IsUnique()` — unique constraints
  - `HasMany(...).WithOne(...).OnDelete(DeleteBehavior.X)` — cascade rules
  - `HasMaxLength(N)`, `IsRequired()` — column constraints
- **Entity POCOs**: `**/Entity/**/*.cs`, `**/Entities/**/*.cs`, `**/Models/**/*.cs`, `**/Domain/**/*.cs`
  - Data annotations: `[Required]`, `[MaxLength(N)]`, `[Key]`, `[Index]`
- **Migrations**: `**/Migrations/*.cs` (EF Core scaffolds, `Up()` / `Down()` methods), `**/Migrations/*.Designer.cs`, raw SQL in `**/Migrations/*.sql`
- **Configurations**: classes implementing `IEntityTypeConfiguration<T>` — usually under `**/Configurations/`
- **Connection strings**: `appsettings.json` and env-specific variants. Often Base64-encoded in Kiro projects — look for a `Base64Helper` or similar decoder in `Startup.cs` / `Program.cs` if values look encoded.

## Where models/entities live (coverage holes)

- Each `DbSet<T>` in any `*Context.cs` corresponds to one entity. List them all.
- Classes under `**/Entity/`, `**/Entities/`, `**/Models/`, `**/Domain/` with public auto-properties are likely entities.
- **Skip:**
  - DTOs: `*Dto.cs`, `*Resource.cs`, `*Response.cs`, `*Request.cs`
  - View models: classes under `**/ViewModels/` or `**/models/resources/`
  - AutoMapper profile classes (`*Profile.cs`, `MappingProfile.cs`)
  - Junction-only entities with only FK properties

## Where specs live

- `.kiro/specs/**/*.md` (Kiro convention)
- `docs/specs/*.md`

## Stack quirks

- **Multi-DbContext projects** are common (e.g. one per source database). Drift can come from "rule says X is unique" but only one context enforces it. **Check every `*Context.cs`.**
- **Raw SQL** via `Database.ExecuteSqlRawAsync(...)` and `FromSqlRaw(...)` bypasses EF constraints. Flag any raw SQL touching entities a rule covers.
- **Hangfire recurring jobs** in `Program.cs` (`RecurringJob.AddOrUpdate(...)`): treat each as a temporal/business rule. The job ID is the rule key. Schedule strings like `Cron.Daily`, `"*/5 * * * *"`, `Cron.Hourly` define the temporal contract.
- **`[ApiController]`** on a controller auto-applies `[FromBody]` and ModelState validation; absence changes the request contract.
- **`appsettings.{Env}.json` variants** must be checked together — a rule like "Production uses TLS" must show in `appsettings.Production.json`, not just `appsettings.json`.
- **EF Core conventions vs explicit config**: column names default to property names (PascalCase). If a rule cites `created_at` but the property is `CreatedAt`, look for `HasColumnName` overrides or a snake_case naming convention.
- **No globally-installed equivalent of `prisma migrate diff`** — drift between EF entities and the actual DB has to be inferred from `OnModelCreating` + the Migrations folder + any `[Column]` attributes.
- **Fluent Validation** (`*Validator.cs` extending `AbstractValidator<T>`) is a common rule home, parallel to data annotations.

## Search patterns (regex)

- Async sync-style methods: `public\s+async\s+Task\s+\w+Async\s*\(`
- Controller route declarations: `\[Route\(["']([^"']+)["']\)\]`, `\[Http(Get|Post|Put|Delete|Patch)`
- DbSet declarations: `public\s+(virtual\s+)?DbSet<(\w+)>\s+\w+`
- Hangfire job IDs: `RecurringJob\.AddOrUpdate(<[^>]+>)?\(\s*["']([^"']+)`
- Connection-string keys: `ConnectionStrings:\w+`, `GetConnectionString\(\s*["'](\w+)`
- DI registrations: `services\.Add(Scoped|Singleton|Transient|DbContext)<`
- Entity configurations: `class\s+\w+\s*:\s*IEntityTypeConfiguration<(\w+)>`
- Fluent Validation: `class\s+\w+\s*:\s*AbstractValidator<(\w+)>`
- Data annotations: `\[(Required|MaxLength|MinLength|StringLength|Key|Index|Column)\b`

## Drift hotspots specific to .NET

- **Rule names a column** → grep `*Context.cs` for `HasColumnName`, then check the Entity POCO. Mismatch (e.g. rule says `created_at`, POCO is `CreatedAt`, no `HasColumnName`) is drift.
- **Rule says "max length N"** → look for `[MaxLength(N)]` or `HasMaxLength(N)` on the entity. Both should agree.
- **Rule says "unique"** → look for `HasIndex(...).IsUnique()` in `OnModelCreating` or `[Index(IsUnique = true)]` on the entity. Check the Migrations folder for the corresponding `CREATE UNIQUE INDEX`.
- **Rule says "required"** → property nullability (`string` vs `string?` in nullable-enabled projects) + `[Required]` + `IsRequired()` in `OnModelCreating`. All three sources of truth — drift hides when one disagrees.
- **Rule says "X happens daily/hourly"** → match against Hangfire `RecurringJob.AddOrUpdate(...)` schedule. Mismatched schedule (rule says daily, code says `*/5 * * * *`) is drift.
- **Rule says "endpoint Y returns Z"** → find the controller action; check the return type and `[ProducesResponseType]` attributes.
- **Rule says "X cascades on delete"** → `HasMany(...).WithOne(...).OnDelete(DeleteBehavior.Cascade)`.
- **Connection-string parity** — when a rule says "uses connection X", verify the key exists in **all** environment-specific `appsettings.*.json` files.
