# Mage AI + dbt + DuckDB Project

A data orchestration project using Mage AI for pipeline management, dbt for data transformations, and DuckDB as the analytical database. The project uses UV as the Python package manager and Docker Compose for local development.

## Project Structure

```
.
├── docker-compose.yml      # Docker Compose configuration
├── Dockerfile              # Custom Docker image with Mage AI, dbt, and UV
├── pyproject.toml          # Python project configuration for UV
├── dbt/                    # dbt project
│   ├── profiles.yml        # dbt connection profiles
│   ├── dbt_project.yml     # dbt project configuration
│   ├── models/             # dbt models (SQL transformations)
│   ├── macros/             # dbt macros (reusable SQL)
│   ├── tests/              # dbt tests
│   ├── seeds/              # dbt seeds (CSV data)
│   ├── analyses/           # dbt analyses
│   └── snapshots/          # dbt snapshots
├── mage_data/              # Mage AI data directory (pipelines, etc.)
└── data/                   # Data directory for DuckDB database files
```

## Prerequisites

- Docker and Docker Compose installed
- (Optional) UV installed locally for development

## Getting Started

### 1. Start the Services

```bash
docker-compose up -d
```

This will:
- Build a custom Docker image with Mage AI, dbt-duckdb, and UV
- Start the Mage AI service on port 6789
- Mount the dbt project and data directories as volumes

### 2. Access Mage AI

Open your browser and navigate to:
```
http://localhost:6789
```

### 3. Run dbt Commands

You can run dbt commands in several ways:

#### Option A: Through Mage AI Pipeline
- The project includes an example pipeline `run_dbt` that executes dbt commands
- You can trigger it from the Mage AI UI

#### Option B: Directly in the Container
```bash
docker-compose exec mage bash
cd /home/src/dbt
dbt debug
dbt run
dbt test
```

#### Option C: Using Docker Compose Run
```bash
docker-compose run --rm mage bash -c "cd /home/src/dbt && dbt run"
```

## Development

### Adding dbt Models

Add your SQL models to `dbt/models/`. The example model `example_model.sql` shows a basic structure.

### Creating Mage Pipelines

1. Use the Mage AI UI to create new pipelines
2. Or create pipeline files in `mage_data/pipelines/`
3. The example pipeline `run_dbt` shows how to execute dbt commands from Mage

### Using UV Locally

If you want to use UV for local development:

```bash
# Install UV (if not already installed)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Install dependencies
uv pip install dbt-duckdb duckdb

# Run dbt commands
cd dbt
dbt run
```

### DuckDB Database

The DuckDB database file is stored at `data/warehouse.duckdb` (mounted as a volume). This file persists between container restarts.

## Configuration

### dbt Configuration

- **Profiles**: Edit `dbt/profiles.yml` to modify database connection settings
- **Project**: Edit `dbt/dbt_project.yml` to configure project-level settings

### Mage AI Configuration

Mage AI configuration is stored in `mage_data/`. The default configuration should work out of the box.

## Useful Commands

```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f mage

# Stop services
docker-compose down

# Rebuild after changes
docker-compose up -d --build

# Access container shell
docker-compose exec mage bash

# Run dbt commands
docker-compose exec mage bash -c "cd /home/src/dbt && dbt run"
```

## Troubleshooting

### Port Already in Use
If port 6789 is already in use, modify the port mapping in `docker-compose.yml`:
```yaml
ports:
  - "6789:6789"  # Change the first number to an available port
```

### dbt Connection Issues
Ensure the DuckDB database path in `dbt/profiles.yml` matches the mounted volume path in Docker.

### Permission Issues
If you encounter permission issues with the data directory, you may need to adjust file permissions:
```bash
chmod -R 755 data/
```

## Next Steps

1. Add your data sources and create dbt models
2. Build Mage AI pipelines to orchestrate your data workflows
3. Set up dbt tests to ensure data quality
4. Create dbt macros for reusable transformations
5. Configure Mage AI triggers and schedules

## Resources

- [Mage AI Documentation](https://docs.mage.ai/)
- [dbt Documentation](https://docs.getdbt.com/)
- [DuckDB Documentation](https://duckdb.org/docs/)
- [UV Documentation](https://github.com/astral-sh/uv)