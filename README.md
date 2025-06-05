# 📊 ClickHouse as an Observability Backend

Using ClickHouse as a central storage for metrics and logs, with Grafana for visualization.

---

## 🚀 Run the Stack

```sh
docker-compose up --build -d
```

---

## 📈 Access Grafana

* URL: [http://localhost:3000](http://localhost:3000)
* Login: `admin` / `c01`

---

## 📊 Example Grafana Queries

### Time-Series Panel (Metrics)

```sql
SELECT
  timestamp AS t,
  value
FROM metrics
WHERE name = 'http_requests_total'
ORDER BY timestamp
```

### Table Panel (Logs)

```sql
SELECT
  timestamp,
  level,
  message,
  service
FROM logs
ORDER BY timestamp DESC
LIMIT 100
```

---

## 🧪 Query ClickHouse Directly

Use the ClickHouse CLI:

```sh
docker exec -it clickhouse clickhouse-client
```

Sample queries:

```sql
SHOW TABLES;

SELECT * FROM metrics ORDER BY timestamp DESC LIMIT 5;

SELECT * FROM logs ORDER BY timestamp DESC LIMIT 5;
```

To exit:

```sh
exit
```

---

## 🧹 Tear Down

```sh
docker-compose down -v
```

This removes all containers and volumes (including stored data).
