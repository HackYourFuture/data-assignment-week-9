## What I built
- Data-quality audit: `validation_queries.sql`
- Star-schema views: `schema_setup.sql` (`vw_dim_zones`, `vw_fact_trips`)
- Data dictionary: `data_dictionary.md`
- Verification queries: `verification_results.sql`
- Per-borough count screenshot: `assets/borough_count.png`
- `## Findings` section added to this README with my actual audit numbers
- AI usage: `AI_ASSIST.md`

## How to review
- SQL: read `schema_setup.sql` (grain + negative-fare filter + join keys) and `validation_queries.sql`.
- Results: see the `## Findings` section in the README and `assets/borough_count.png`.
- AI usage: `AI_ASSIST.md`.

## How to run
Run every query against **your own assigned schema** on the shared Azure Postgres (not `public`):

```bash
psql "<your Postgres connection string>" -f validation_queries.sql
psql "<your Postgres connection string>" -f schema_setup.sql
psql "<your Postgres connection string>" -f verification_results.sql
```

Prerequisite: your assigned schema on the shared instance; source tables `nyc_taxi.raw_trips` and `nyc_taxi.raw_zones` already loaded.

## What reviewers should see (expected results)
Fill in your actual audit numbers (from your `## Findings`):
- Duplicate trips: <e.g. ~189>
- NULL pickup/dropoff location IDs: <e.g. 5 / 5>
- Negative `fare_amount` rows: <e.g. 182>
- Orphaned `pickup_location_id` (not in raw_zones): <e.g. N>
- Busiest borough by trip count: <e.g. Manhattan>

## Known limitations / out of scope
- <e.g. one verification query still returns more rows than expected>
- Write "none" if everything in the assignment is done and working.

## Self-check
- [ ] `bash .hyf/test.sh` passes (completeness)
- [ ] `vw_fact_trips` excludes `fare_amount < 0` and joins cleanly to `vw_dim_zones`
- [ ] `## Findings` in the README contains real counts, not "I checked"
- [ ] `assets/borough_count.png` is committed
