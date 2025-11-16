
# Movie Data Pipeline

## Overview
This project implements a simple data pipeline using MovieLens CSV files and the OMDb API. It extracts, transforms, enriches, and loads movie data into an SQLite database.

The pipeline:
- Extracts movies & ratings from MovieLens
- Cleans and transforms the dataset
- Enriches movies using the OMDb API
- Loads everything into SQLite using a defined schema
- Runs analytical SQL queries

## Project Structure
movie-data-pipeline/

- etl.py
- schema.sql
- queries.sql
- README.md
- requirements.txt
- data/ (contains movies.csv & ratings.csv – not uploaded to GitHub)

## Setup Instructions

### 1. Create Virtual Environment
```bash
python -m venv venv
```

### 2. Activate (Windows PowerShell)
```powershell
.env\Scripts\Activate.ps1
```
*(macOS/Linux: `source venv/bin/activate`)*

### 3. Install Requirements
```bash
pip install -r requirements.txt
```
(or: `pip install pandas requests python-dotenv`)

### 4. Create .env file
Create a file named `.env` in the project folder and add:
```
OMDB_API_KEY=your_api_key_here
```

### 5. Add Dataset
Download MovieLens “latest-small” from Grouplens and place:
- `movies.csv`
- `ratings.csv`

inside the `data/` folder.

## Running the ETL Pipeline
```bash
python etl.py
```
Expected output:
```
ETL Completed Successfully! movies.db is ready.
```

## Running SQL Queries
Use DB Browser for SQLite (or SQLite CLI):

- Open `movies.db`
- Go to **Execute SQL**
- Copy & paste queries from `queries.sql`
- Run and view results

## Design Choices
- SQLite chosen to avoid setting up a database server
- Optional `--omdb-limit` to enrich only the first N movies (helps with free OMDb API limits)
- Added title cleaning and fallback search to improve OMDb matching
- Schema kept simple and easy to understand for learning purposes

## Challenges Faced
- Some MovieLens titles did not match OMDb format → solved using title cleanup + multiple search attempts
- PowerShell blocked virtual environment activation → fixed using execution policy bypass
- `.env` didn’t load at first because of incorrect file placement → fixed by placing it next to `etl.py`
