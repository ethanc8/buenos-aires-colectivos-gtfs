#!/bin/bash

# Processes the data for easier human comparison.

mkdir -p 2024-processed
mkdir -p 2025-processed
mkdir -p API-processed
mkdir -p diffs

sort 2024/stops.txt -o 2024-processed/stops.txt
sort 2025/stops.txt -o 2025-processed/stops.txt
sort API/stops.txt -o API-processed/stops.txt

diff -u API-processed/stops.txt 2024-processed/stops.txt > diffs/API_2024_stops.diff
diff -u 2025-processed/stops.txt 2024-processed/stops.txt > diffs/2025_2024_stops.diff
diff -u 2025-processed/stops.txt API-processed/stops.txt > diffs/2025_API_stops.diff

sort 2024/routes.txt -o 2024-processed/routes.txt
sort 2025/routes.txt -o 2025-processed/routes.txt
sort API/routes.txt -o API-processed/routes.txt

diff -u API-processed/routes.txt 2024-processed/routes.txt > diffs/API_2024_routes.diff
diff -u 2025-processed/routes.txt 2024-processed/routes.txt > diffs/2025_2024_routes.diff
diff -u 2025-processed/routes.txt API-processed/routes.txt > diffs/2025_API_routes.diff

