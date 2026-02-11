PROJECT = marshmallow_jsonschema

.PHONY: install dev test test-cov test-all test-mm3 test-mm4 test-matrix lint format typecheck build clean help

help:
	@echo "Available commands:"
	@echo "  make install     - Install package dependencies"
	@echo "  make dev         - Install package with dev dependencies"
	@echo "  make test        - Run tests"
	@echo "  make test-cov    - Run tests with coverage"
	@echo "  make test-mm3    - Run tests with marshmallow 3.x"
	@echo "  make test-mm4    - Run tests with marshmallow 4.x"
	@echo "  make test-matrix - Run tests on all Python versions with both marshmallow 3 and 4"
	@echo "  make lint        - Run linting (ruff check)"
	@echo "  make format      - Format code with ruff"
	@echo "  make typecheck   - Run ty type checking"
	@echo "  make build       - Build package"
	@echo "  make clean       - Clean build artifacts"

install:
	uv sync

dev:
	uv sync --group dev

test:
	uv run pytest

test-cov:
	uv run pytest --cov=$(PROJECT) --cov-report=html --cov-report=term

test-mm3:
	uv pip install "marshmallow>=3.11,<4"
	@uv run python -c "from importlib.metadata import version; print(f'Testing with marshmallow {version(\"marshmallow\")}')"
	uv run pytest

test-mm4:
	uv pip install "marshmallow>=4,<5"
	@uv run python -c "from importlib.metadata import version; print(f'Testing with marshmallow {version(\"marshmallow\")}')"
	uv run pytest

test-matrix:
	@echo "Testing Python 3.9-3.13 with marshmallow 3.x and 4.x"
	@for py in 3.9 3.10 3.11 3.12 3.13; do \
		for mm in 3 4; do \
			echo "\n=== Python $$py + marshmallow $$mm ==="; \
			uv run --python $$py --with "marshmallow>=$${mm},<$$((mm+1))" pytest -q || exit 1; \
		done; \
	done
	@echo "\nAll tests passed!"

lint:
	uv run ruff check .

format:
	uv run ruff format .
	uv run ruff check --fix .

typecheck:
	uv run ty check $(PROJECT)

build:
	uv build

publish-test:
	uv build
	uv publish --publish-url https://test.pypi.org/legacy/

publish:
	uv build
	uv publish

clean:
	rm -rf build/ dist/ *.egg-info .pytest_cache .coverage htmlcov/ .ruff_cache/
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
