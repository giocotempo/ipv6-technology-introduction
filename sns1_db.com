$ORIGIN com.
$TTL 300
@                     IN    SOA    ns.gtld-servers.net. admin 1 1800 900 604800 86400
                      IN    NS     ns.gtld-servers.net.
                      IN    A      10.1.3.52
                      IN    AAAA   2001:db8:c::52
example.com.          IN    NS     sns1.example.com.
sns1.example.com.     IN    A      10.1.3.53
sns1.example.com.     IN    AAAA   2001:db8:c::53
