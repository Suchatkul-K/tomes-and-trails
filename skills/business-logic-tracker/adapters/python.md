# Adapter: Python (Django / FastAPI / Flask)

Covers: Django (primary), FastAPI, Flask. ORMs: Django ORM (with Django), SQLAlchemy + Alembic (FastAPI / Flask).

## Project layout markers

- `manage.py` + `settings.py` → Django
- `pyproject.toml` / `requirements.txt` listing `fastapi` → FastAPI
- `pyproject.toml` / `requirements.txt` listing `flask` → Flask
- `alembic.ini` → SQLAlchemy + Alembic
- `**/models.py` → Django app

## Where rules live (Step 1 fallbacks)

- `docs/BUSINESS_LOGIC_CURRENT.md`
- `docs/business-rules.md`
- `README.md`
- `.kiro/specs/**/*.md`

## Where API contracts live

- **Django**:
  - `urls.py` (project root and per-app) — `path(...)`, `re_path(...)`, `include(...)`
  - Views: `**/views.py`, `**/views/*.py` — function-based or `class X(View)` / `class X(APIView)`
  - DRF: `serializers.py` (request/response shape + validators), `viewsets.py` / `views.py` (`ModelViewSet`, `ReadOnlyModelViewSet`)
  - DRF routers: `urls.py` `router.register(...)`
- **FastAPI**:
  - Route decorators: `@app.get(...)`, `@router.post(...)` in `main.py`, `routers/*.py`
  - Pydantic models in `schemas/*.py` / `models/*.py` define request/response contracts
  - Dependency injection (`Depends(...)`) often carries auth/rate-limit rules
- **Flask**:
  - `@app.route(...)` decorators in `app.py` / blueprint files
  - Flask-RESTful resource classes (`class X(Resource)`)
  - Flask-Smorest / Flask-RESTX schemas

## Where the schema lives

- **Django ORM**:
  - Models: `**/models.py`, `**/models/*.py` — classes inheriting `models.Model`
  - Field constraints live on model fields directly: `unique=True`, `null=True`, `blank=True`, `max_length=N`, `choices=[...]`, `default=...`
  - `class Meta` on models: `unique_together`, `constraints`, `indexes`, `ordering`
  - Migrations: `**/migrations/*.py` (auto-generated; the `operations` list is the source of truth)
- **SQLAlchemy**:
  - Models: classes inheriting `Base` / `DeclarativeBase` — usually in `models/*.py` or `db/models.py`
  - Constraints in `Column(...)` (`unique=True`, `nullable=False`), `__table_args__` (`UniqueConstraint`, `Index`, `CheckConstraint`)
  - Migrations: `alembic/versions/*.py`

## Where models/entities live (coverage holes)

- Django: every class inheriting `models.Model`, `AbstractBaseModel`, `AbstractUser`, etc.
- SQLAlchemy: every class with `__tablename__` attribute or `Mapped[...]` columns
- Skip abstract base classes (`Meta.abstract = True`).

## Where specs live

- `.kiro/specs/**/*.md`
- `docs/specs/*.md`

## Stack quirks

- **Django signals** (`models.signals.post_save`, `pre_delete`, etc.) hide side effects. Search `**/signals.py` and the `ready()` method in each app's `apps.py`. Rules about "when X is created, Y happens" often live in signals.
- **Django `clean()` / `save()` / `delete()` overrides** can enforce rules invisibly. Always inspect the model class for these.
- **DRF serializer validation** (`validate_<field>(self, value)`, `validate(self, attrs)`) is a common rule home, separate from model constraints. Drift hides when only one has the rule.
- **Celery tasks** (`@shared_task`, `@app.task`) are temporal rules — match them to "X happens daily/hourly" in BLC. Schedule lives in `CELERY_BEAT_SCHEDULE` (Django settings) or `celery.py`.
- **FastAPI background tasks** (`BackgroundTasks`) vs Celery — both can carry side effects.
- **Pydantic v1 vs v2**: `Config` class vs `model_config`, `@validator` vs `@field_validator`, `.dict()` vs `.model_dump()`. When checking validation drift, support both.
- **Django app structure**: each app's `models.py` is independent; a single rule might span apps. Don't stop at the first match.
- **Permissions**: DRF `permission_classes`, Django `LoginRequiredMixin` / `PermissionRequiredMixin`, FastAPI `Depends(get_current_user)`. Rules about "only role X" must appear here.

## Search patterns (regex)

- Django models: `class\s+(\w+)\s*\([^)]*models\.Model`
- Django field constraints: `unique\s*=\s*True`, `null\s*=\s*True`, `max_length\s*=\s*\d+`, `choices\s*=`, `default\s*=`
- DRF viewsets: `class\s+(\w+)(ViewSet|APIView)`, `permission_classes\s*=`, `queryset\s*=`
- DRF serializers: `class\s+\w+Serializer\s*\(`, `def\s+validate(_\w+)?\s*\(self`
- FastAPI routes: `@(app|router)\.(get|post|put|patch|delete)\s*\(\s*['"]`
- SQLAlchemy models: `__tablename__\s*=`, `class\s+(\w+)\s*\(.*Base.*\)`
- Celery tasks: `@(shared_task|app\.task|celery\.task)\b`
- Django signals: `@receiver\s*\(`
- Alembic migrations: `def\s+upgrade\s*\(\s*\)\s*->\s*None`

## Drift hotspots specific to Python

- **Rule says "X is unique"** → Django model field `unique=True` AND/OR `Meta.unique_together` / `Meta.constraints` (`UniqueConstraint`). Check both. SQLAlchemy: `unique=True` on `Column` or `UniqueConstraint` in `__table_args__`.
- **Rule says "validation X"** → model field constraints + `clean()` / `save()` overrides + DRF serializer validators. Drift hides when only one of three has it.
- **Rule says "max length N"** → `max_length=N` on the model field; matching `max_length` on the DRF serializer field; absence of either is drift.
- **Rule says "X happens daily"** → Celery beat schedule (`CELERY_BEAT_SCHEDULE`), Django-Q schedule, or APScheduler config. Mismatched schedule is drift.
- **Rule says "soft delete"** → custom manager + `is_deleted` / `deleted_at` field, OR a library like `django-safedelete`. No built-in; absence is drift.
- **Rule says "endpoint Y returns paginated"** → DRF `pagination_class` on the view or `DEFAULT_PAGINATION_CLASS` in settings. FastAPI: explicit `limit` / `offset` params or `fastapi-pagination`.
- **Rule says "endpoint Y requires role X"** → DRF `permission_classes = [IsAdminUser]` or custom permission; Django `@permission_required`; FastAPI `Depends(...)` with role check. Must appear in at least one.
