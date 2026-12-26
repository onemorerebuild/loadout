@test "answers a query" {
  initdb "$PGDATA"
  pg_ctl --wait --log log --options "-c listen_addresses= -c unix_socket_directories=$PWD" start
  run psql --host "$PWD" --tuples-only --no-align --command "select 'hello'" postgres
  pg_ctl stop
  [ "$output" = hello ]
}
