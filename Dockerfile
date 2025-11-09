FROM mageai/mageai:latest

# Install UV
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.cargo/bin:$PATH"

# Set working directory
WORKDIR /home/src

# Copy project files
COPY pyproject.toml ./
COPY dbt ./dbt

# Install Python dependencies with UV
# Install to system Python to ensure dbt CLI is available
RUN uv pip install --system dbt-duckdb duckdb

# Create data directory for DuckDB
RUN mkdir -p /home/src/data

# Expose Mage AI port
EXPOSE 6789

# Start Mage AI
CMD ["mage", "start", "mage_ai"]

