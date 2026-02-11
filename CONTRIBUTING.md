# Contributing

## Setting Up for Local Development

1. Fork and clone the repository:

```bash
git clone https://github.com/jacobchesslo/marshmallow-jsonschema-2.git
cd marshmallow-jsonschema-2
```

2. Install [uv](https://docs.astral.sh/uv/getting-started/installation/) if you haven't already:

```bash
# macOS/Linux
curl -LsSf https://astral.sh/uv/install.sh | sh

# Or with pip
pip install uv
```

3. Install dependencies:

```bash
make dev
```

4. Install pre-commit hooks (optional but recommended):

```bash
uv run pre-commit install
```

## Running Tests

Run all tests:

```bash
make test
```

Run tests with coverage:

```bash
make test-cov
```

Run tests across multiple Python versions:

```bash
make test-all
```

## Code Quality

Format code:

```bash
make format
```

Check linting:

```bash
make lint
```

Run type checking:

```bash
make typecheck
```

## Building

Build the package:

```bash
make build
```

## Available Make Commands

Run `make help` to see all available commands.
