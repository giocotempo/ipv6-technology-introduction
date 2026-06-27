$ORIGIN example.com.
$TTL 300
@                     IN    SOA    sns1.example.com. admin 1 1800 900 604800 86400
                      IN    NS     sns1.example.com.
                      IN    A      10.1.3.53
                      IN    AAAA   2001:db8:c::53
sns1                  IN    A      10.1.3.53
                      IN    AAAA   2001:db8:c::53
www                   IN    A      10.1.3.80
                      IN    AAAA   2001:db8:c::80
ipv6                  IN    AAAA   2001:db8:c::80
ipv4                  IN    A      10.1.3.80
