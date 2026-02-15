# package_creation_tutorial

A sample Python package with basic string operations, created following the Hi! PARIS Summer School 2024 tutorial.

## Setup

1. **Install Poetry** (if needed):
   ```bash
   pipx install poetry
   ```

2. **Install dependencies**:
   ```bash
   poetry install
   ```

3. **Activate the environment and run**:
   ```bash
   poetry shell
   python main.py
   ```

## Run tests

```bash
poetry run pytest
poetry run pytest --cov src/
```

## Build

```bash
poetry build
```

## Documentation (Sphinx)

From the project root (Windows, without make):

```bash
poetry run sphinx-build -b html docs docs/_build/html
```

Then open `docs/_build/html/index.html` in a browser. On macOS/Linux: `cd docs && make html`.

## Resources

- [Hi! PARIS Engineering Team](https://engineeringteam.hi-paris.fr/)
- [Tutorial repository](https://github.com/brash6/package_creation_tutorial)
