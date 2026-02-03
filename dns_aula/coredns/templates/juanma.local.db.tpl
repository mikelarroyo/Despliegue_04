$ORIGIN juanma.local.
$TTL 60

@   IN  SOA ns1.juanma.local. admin.juanma.local. (
        2026012701 ; serial (YYYYMMDDNN)
        3600       ; refresh
        600        ; retry
        1209600    ; expire
        60         ; minimum
)

    IN  NS  ns1.juanma.local.

ns1 IN  A   $HOST_IP
@   IN  A   $HOST_IP
www IN  A   $HOST_IP


grafana.juanma   IN A  $HOST_IP
portainer.juanma IN A  $HOST_IP
