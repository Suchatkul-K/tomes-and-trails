# Adapter: PHP (Laravel / Symfony / generic)

Covers: Laravel (primary), Symfony, plain PHP. ORMs: Eloquent (Laravel), Doctrine (Symfony).

## Project layout markers

- `composer.json` — check `require` for `laravel/framework`, `symfony/framework-bundle`
- `artisan` at root → Laravel
- `bin/console` and `symfony.lock` → Symfony
- `app/Models/` directory → Laravel
- `src/Entity/` directory → Symfony

## Where rules live (Step 1 fallbacks)

- `docs/BUSINESS_LOGIC_CURRENT.md`
- `docs/business-rules.md`
- `README.md`
- `.kiro/specs/**/*.md`

## Where API contracts live

- **Laravel routes**: `routes/api.php`, `routes/web.php`, `routes/*.php`
  - Patterns: `Route::get(...)`, `Route::post(...)`, `Route::resource(...)`, `Route::apiResource(...)`
  - Controllers: `app/Http/Controllers/**/*.php`
  - Form Requests (validation rules): `app/Http/Requests/**/*.php` — `rules()` method
  - API Resources (response shape): `app/Http/Resources/**/*.php`
- **Symfony**:
  - `src/Controller/**/*.php` with `#[Route(...)]` attributes (or `@Route` annotations on older versions)
  - YAML/XML routing under `config/routes/`, `config/routes.yaml`
  - Validation: `#[Assert\NotBlank]`, `#[Assert\Length(...)]` attributes on entities/DTOs
- OpenAPI: `openapi.yaml`, `public/api-docs/*`, NelmioApiDocBundle annotations

## Where the schema lives

- **Eloquent / Laravel**:
  - Migrations: `database/migrations/*.php` — `Schema::create(...)`, `Schema::table(...)` calls. The migration's column chains are the schema source of truth.
  - Models: `app/Models/**/*.php` — class properties `$fillable`, `$guarded`, `$casts`, `$dates`, `$attributes` (defaults)
  - Note: factories (`database/factories/`) and seeders (`database/seeders/`) are **not** schema; ignore for drift.
- **Doctrine / Symfony**:
  - Entity classes: `src/Entity/**/*.php` with `#[ORM\Entity]`, `#[ORM\Column(...)]`, `#[ORM\Index]`, `#[ORM\UniqueConstraint]` attributes
  - Migrations: `migrations/Version*.php` (DoctrineMigrationsBundle)
  - YAML/XML mapping under `config/doctrine/` (legacy projects)

## Where models/entities live (coverage holes)

- Laravel: every class extending `Illuminate\Database\Eloquent\Model` in `app/Models/`
- Symfony: every class with `#[ORM\Entity]` attribute in `src/Entity/`

## Where specs live

- `.kiro/specs/**/*.md`
- `docs/specs/*.md`

## Stack quirks

- **Laravel `$fillable` vs `$guarded`**: a rule like "field X cannot be set by user" must be enforced by `$guarded` or absence from `$fillable`, not just by docs. Mass-assignment rules hide here.
- **Validation lives in multiple places**: Form Requests, controller `$request->validate(...)` calls, model accessors/mutators, and `Validator::make(...)` calls. Drift hides when only one of these has the rule.
- **Eloquent observers** (`app/Observers/`): side effects (audit logs, cache invalidation) often live here, not in controllers. Hooked up in `AppServiceProvider::boot()`.
- **Eloquent global scopes** (`app/Scopes/` or model `booted()` method): apply implicit `WHERE` clauses. Rules about "active records only" often live here.
- **Symfony validator attributes** are the closest thing to a formal request contract — `#[Assert\NotBlank]`, `#[Assert\Length(min: N, max: M)]`, etc.
- **Soft deletes**: Eloquent's `SoftDeletes` trait adds `deleted_at` and modifies queries. If BLC says "archived", check for the trait and the migration's `softDeletes()` chain.
- **Scheduled tasks**: Laravel `app/Console/Kernel.php` `schedule()` method (older Laravel) or `routes/console.php` (newer); Symfony Messenger / cron — these are temporal rules.
- **Policies & Gates** (`app/Policies/`, `AuthServiceProvider`): authorization rules. A rule like "only role X can do Y" must show up here, not just in middleware.
- **Middleware**: `app/Http/Middleware/`. `auth`, `throttle`, custom — auth and rate-limit rules hide here.

## Search patterns (regex)

- Laravel routes: `Route::(get|post|put|patch|delete|resource|apiResource)\s*\(\s*['"]([^'"]+)`
- Eloquent models: `class\s+(\w+)\s+extends\s+Model`
- Migration table calls: `Schema::create\s*\(\s*['"](\w+)`
- Doctrine entity: `#\[ORM\\Entity`
- Doctrine column: `#\[ORM\\Column\s*\(`
- Form request rules: `public\s+function\s+rules\s*\(\s*\)`
- Scheduled tasks (Laravel): `\$schedule->`
- Eloquent observers: `class\s+\w+Observer`, `Model::observe\s*\(`
- Policies: `class\s+\w+Policy`

## Drift hotspots specific to PHP

- **Rule says "validation X"** → check the Form Request `rules()` method, then any `$request->validate(...)` in the controller, then model-level validation if any. Drift hides when only one has the rule.
- **Rule says "column Y is unique"** → migration's `unique()` chain on the column, model-level `unique` validator in Form Request, AND the database index. All three should agree.
- **Rule says "default value"** → migration `default(...)` chain AND model `$attributes` array.
- **Rule says "X cascades on delete"** → `foreignId(...)->cascadeOnDelete()` (Laravel) or `cascade={"remove"}` (Doctrine). Without it, "cascades" is just a doc claim.
- **Rule says "field X is hidden from API"** → Eloquent model `$hidden` array OR API Resource doesn't expose it. Drift if both miss it.
- **Rule says "X happens daily"** → Laravel `Kernel::schedule()` daily method; Symfony Messenger / cron config. Mismatched schedule is drift.
- **Rule says "only role X can do Y"** → must appear in a Policy method, route middleware, or controller `$this->authorize(...)`. If it's only in middleware, controller actions called directly (e.g. via job dispatch) bypass it.
