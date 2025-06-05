-- Create a sample metrics table
CREATE TABLE IF NOT EXISTS metrics (
  timestamp DateTime,
  name String,
  value Float64,
  labels Map(String, String)
) ENGINE = MergeTree
ORDER BY (name, timestamp);

-- Insert dummy metric data
INSERT INTO metrics VALUES
  (now() - INTERVAL 5 MINUTE, 'http_requests_total', 120, {'method': 'GET', 'status': '200'}),
  (now() - INTERVAL 4 MINUTE, 'http_requests_total', 132, {'method': 'POST', 'status': '200'}),
  (now() - INTERVAL 3 MINUTE, 'http_requests_total', 98,  {'method': 'GET', 'status': '500'}),
  (now() - INTERVAL 2 MINUTE, 'cpu_usage', 0.65, {'core': '0'}),
  (now() - INTERVAL 1 MINUTE, 'cpu_usage', 0.89, {'core': '1'});

-- Create a sample logs table
CREATE TABLE IF NOT EXISTS logs (
  timestamp DateTime,
  level String,
  message String,
  service String
) ENGINE = MergeTree
ORDER BY (timestamp);

-- Insert dummy log data
INSERT INTO logs VALUES
  (now() - INTERVAL 4 MINUTE, 'INFO', 'Server started successfully', 'api'),
  (now() - INTERVAL 3 MINUTE, 'WARN', 'Disk usage at 85%', 'storage'),
  (now() - INTERVAL 2 MINUTE, 'ERROR', 'Connection timeout to DB', 'backend'),
  (now() - INTERVAL 1 MINUTE, 'INFO', 'Heartbeat received', 'scheduler');

CREATE USER grafana IDENTIFIED WITH plaintext_password BY 'curious01';
GRANT SELECT ON default.* TO grafana;
