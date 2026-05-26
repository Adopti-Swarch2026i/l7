# Stop one replica
docker compose stop backend_3
# Only backend_1 and backend_2 should now appear in responses

for i in $(seq 1 6); do
  curl -s http://localhost/api/hello | python3 -c \
    "import sys, json; d = json.load(sys.stdin); print(d['instance'])"
done
