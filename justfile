# Justfile - The Green Ledger (Automation)

default: list

# List available commands
list:
	@just --list

# Initialize the environment
setup:
	uv sync
	dbt deps

# Run all quality checks (SQLFluff + Tests)
check:
	uv run sqlfluff lint models/
	dbt test

# Build the entire project
build:
	dbt build

# Clean temporary files
clean:
	rm -rf target/ dbt_packages/ logs/
