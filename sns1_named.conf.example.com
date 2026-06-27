view "example.com" {
match-clients { any; };
recursion no;
  zone "example.com" IN {
    type master;
    file "/etc/bind/db.example.com";
    allow-transfer { none; };
  };
};
