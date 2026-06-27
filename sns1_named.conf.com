view "com" {
match-destinations { 2001:db8:c::52; 172.16.12.52; };
recursion no;
  zone "com" IN {
    type master;
    file "/etc/bind/db.com";
    allow-transfer { none; };
  };
};
