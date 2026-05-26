# Restart the stopped replica
docker compose start backend_3

# Confirm it re-enters the rotation
for i in $(seq 1 9); do
  curl -s http://localhost/api/hello | python3 -c \
    "import sys, json; d = json.load(sys.stdin); print(d['instance'])"
done
