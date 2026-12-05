.PHONY: smoke up down demo1

smoke:
	python -c "import yaml, httpx; print('ok')"

up:
	docker compose up -d

down:
	docker compose down

demo1:
	python analyze.py
