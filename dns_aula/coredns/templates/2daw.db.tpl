$ORIGIN 2daw.
$TTL 60

@   IN  SOA ns1.2daw. admin.2daw. (
        2026012701 ; serial (YYYYMMDDNN)
        3600       ; refresh
        600        ; retry
        1209600    ; expire
        60         ; minimum
)

    IN  NS  ns1.2daw.

ns1 IN  A   $HOST_IP
@   IN  A   $HOST_IP
www IN  A   $HOST_IP

grafana.juanma   IN A  $HOST_IP
portainer.juanma IN A  $HOST_IP
