# IPv6 Technology Introduction

This repository provides an **IPv6-focused network simulation environment** for studying advanced IPv6 technologies, protocols, and configurations using **tinet** (Docker-based network simulator).

## Overview

Create a complex IPv6 network topology including IPv6 routers with BGP, NAT64 translation, IPv6 tunneling, DHCPv6, DNS infrastructure, and IPv6 firewalls for hands-on learning of modern IPv6 networking.

## Prerequisites

### Required Software

- **macOS** (tested on macOS 13.3+)
- **Multipass** - For running Ubuntu VM
- **Git** - For version control

### System Requirements

- **CPU**: 2+ cores (4+ recommended)
- **RAM**: 4GB+ available
- **Disk**: 10GB+ free space
- **Architecture**: Apple Silicon (ARM64) or Intel (x86_64)

## Installation

### Step 1: Install Multipass

```bash
brew install multipass
```

Or download from: https://multipass.run/

### Step 2: Clone This Repository

```bash
git clone https://github.com/SOICHI0826/ipv6-technology-introduction.git
cd ipv6-technology-introduction
```

### Step 3: Create Ubuntu VM

Create an Ubuntu instance with this repository mounted:

```bash
multipass launch 24.04 --cpus 2 --memory 4G --name UBUNTU --mount $(pwd):/mnt/c/tinet
```

**Note**: Ubuntu 24.04 is recommended for best compatibility with modern IPv6 features.

### Step 4: Enter the VM

```bash
multipass shell UBUNTU
```

### Step 5: Run Setup Script

Inside the Ubuntu VM, run the setup script as root:

```bash
sudo bash /mnt/c/tinet/setup_v6_mac.sh
```

This script will:
1. Configure DNS nameservers (8.8.8.8, 1.1.1.1)
2. Update Ubuntu packages
3. Install Docker and required components
4. Install tinet binary

### Step 6: Verify Installation

After setup completes, verify the installation:

```bash
sudo bash /mnt/c/tinet/check_v6_mac.sh
```

This will check:
- DNS configuration
- Docker installation and service status
- tinet installation
- Root privileges
- Network connectivity

All checks should pass successfully.

## Usage

### Basic Workflow

1. **Enter the VM**:
   ```bash
   multipass shell UBUNTU
   ```

2. **Switch to root**:
   ```bash
   sudo su -
   ```

3. **Navigate to mounted directory**:
   ```bash
   cd /mnt/c/tinet
   ```

4. **Deploy the IPv6 network topology**:
   ```bash
   tinet up -c spec_v6.yaml | sh -x
   ```

5. **Run tests** (if defined in the spec):
   ```bash
   tinet test -c spec_v6.yaml | sh -x
   ```

6. **Clean up**:
   ```bash
   tinet down -c spec_v6.yaml | sh -x
   ```

### Network Topology

The **spec_v6.yaml** defines a comprehensive IPv6 network with:

#### Core Routers (ISP Backbone)
- **irt1, irt2, irt3, irt4**: IPv6/IPv4 dual-stack routers with BGP routing
  - irt1: Edge router with DHCPv6 server (Kea)
  - irt2: Core router with NAT64 translation (TAYGA)
  - irt3: Distribution router with IPv4/IPv6 routing
  - irt4: IPv6 tunnel endpoint

#### Home Network
- **hrt1**: OpenWrt home router with:
  - DHCPv6-PD (Prefix Delegation) client
  - IPv6 SLAAC (Stateless Address Autoconfiguration)
  - IPv6 tunneling (IPIP6) for IPv4 connectivity
  - Router Advertisement (RA) server

- **hcl1, hcl2**: Home clients with:
  - DHCPv4 for IPv4 addressing
  - SLAAC for IPv6 addressing
  - Privacy extensions (RFC 4941)

#### Server Network (DMZ)
- **sfw1**: IPv6 firewall with:
  - ip6tables filtering
  - IPv4 NAT for legacy services
  - Dual-stack routing

- **sns1**: DNS infrastructure server running:
  - BIND9 (root, TLD, authoritative servers on different IPs)
  - Multiple zones: root, .com, example.com

- **ins1**: Recursive DNS resolver:
  - Unbound for DNS caching and recursion

- **sww1**: Web server:
  - nginx with dual-stack support

## Key IPv6 Technologies Demonstrated

### 1. IPv6 Addressing & Autoconfiguration
- **SLAAC**: Stateless Address Autoconfiguration with Router Advertisements
- **DHCPv6**: Stateful addressing with Kea DHCPv6 server
- **Prefix Delegation**: DHCPv6-PD for distributing IPv6 prefixes
- **Privacy Extensions**: Temporary addresses (RFC 4941)
- **Link-Local Addresses**: fe80::/64 for local communication

### 2. IPv6 Routing
- **BGP**: Border Gateway Protocol with IPv6 unicast address family
- **Static Routes**: IPv6 static routing configuration
- **Route Aggregation**: IPv6 prefix summarization

### 3. IPv6 Transition Technologies
- **NAT64**: IPv6-to-IPv4 translation using TAYGA
  - Prefix: 2001:db8:64:ff9b::/96 (Well-Known Prefix)
- **IPv6 Tunneling**: IPIP6 tunnel for IPv4 over IPv6
  - Provides IPv4 connectivity over IPv6-only infrastructure

### 4. IPv6 DNS
- **AAAA Records**: IPv6 DNS resolution
- **IPv6 Transport**: DNS queries over IPv6
- **Recursive Resolution**: Full DNS hierarchy with IPv6

### 5. IPv6 Security
- **ip6tables**: IPv6 firewall rules
- **ICMPv6 Filtering**: Selective ICMPv6 message handling
- **Stateful Inspection**: Connection tracking for IPv6

### 6. Network Services
- **FRR**: Free Range Routing suite for dynamic routing
- **Kea**: Modern DHCPv6 server
- **BIND9**: Authoritative DNS for IPv6
- **Unbound**: Recursive DNS resolver with IPv6
- **OpenWrt**: Home router OS with IPv6 support

## Network Addressing Scheme

### IPv6 Prefixes
- `2001:db8:a::/64` - Home network (hrt1 LAN)
- `2001:db8:b::/64` - DNS resolver network (ins1)
- `2001:db8:c::/64` - Server network (DMZ)
- `2001:db8:d::/64` - Tunnel endpoint (irt4 loopback)
- `2001:db8:12::/64` - irt1 ↔ irt2 link
- `2001:db8:14::/64` - irt1 ↔ irt4 link
- `2001:db8:23::/64` - irt2 ↔ irt3 link
- `2001:db8:64:ff9b::/96` - NAT64 prefix

### IPv4 Addresses (Legacy)
- `10.1.23.0/24` - irt2 ↔ irt3 link (IPv4)
- `10.1.34.0/24` - irt3 ↔ irt4 link (IPv4)
- `10.1.64.0/24` - NAT64 dynamic pool
- `172.16.12.0/24` - DMZ private network
- `192.168.10.0/24` - Home LAN (IPv4)

### BGP Autonomous Systems
- **AS 65001**: irt1 (Home ISP)
- **AS 65002**: irt2 (Core ISP with NAT64)
- **AS 65003**: irt3 (Distribution ISP)
- **AS 65004**: irt4 (Tunnel endpoint ISP)

## Troubleshooting

### VM Issues

**VM won't start:**
```bash
multipass list
multipass delete UBUNTU
multipass purge
# Then recreate from Step 3
```

**Mount not working:**
```bash
multipass umount UBUNTU
multipass mount $(pwd):/mnt/c/tinet UBUNTU
```

### Setup Script Errors

**Docker installation fails:**
- Check internet connectivity
- Review logs: `/var/log/setup.log`
- Ensure Ubuntu version is 24.04 or newer

**Permission denied:**
- Ensure you're running as root: `sudo su -`

### tinet Issues

**Container fails to start:**
```bash
# Check Docker status
systemctl status docker

# View container logs
docker logs <container_name>

# Clean up all containers
tinet down -c spec_v6.yaml | sh -x
docker system prune -af
```

**IPv6 connectivity issues:**
- Verify all containers are running: `docker ps`
- Check IPv6 routes: `docker exec <container> ip -6 route`
- Test IPv6 connectivity: `docker exec <container> ping6 <target>`
- Verify SLAAC: `docker exec <container> ip -6 addr show`
- Check BGP status: `docker exec <router> vtysh -c "show bgp ipv6 unicast"`

**DHCPv6 issues:**
- Check Kea status: `docker exec irt1 ps aux | grep kea`
- View Kea logs: `docker exec irt1 cat /var/log/kea-dhcp6.log`
- Verify RA: `docker exec hcl1 rdisc6 net0`

**NAT64 issues:**
- Check TAYGA: `docker exec irt2 ps aux | grep tayga`
- Verify NAT64 interface: `docker exec irt2 ip addr show nat64`
- Test IPv4 connectivity through NAT64

## Tips

### Quick Access to VM

Create an alias in your `~/.zshrc` or `~/.bashrc`:

```bash
alias ipv6-vm='multipass shell UBUNTU'
```

### Persist Containers

Containers continue running in Docker daemon even after exiting the VM. You can re-attach when you reconnect.

### View Container Logs

```bash
docker logs <container_name>
docker exec -it <container_name> bash
```

### Interactive Router Configuration

Access FRR shell on any router:

```bash
docker exec -it irt1 vtysh
```

Common vtysh commands:
- `show running-config` - Display current configuration
- `show bgp ipv6 unicast` - Show BGP IPv6 routes
- `show ipv6 route` - Display IPv6 routing table
- `show interface` - Show interface status

### Test IPv6 Connectivity

```bash
# From home client to DNS server
docker exec hcl1 ping6 2001:db8:b::53

# From home client to web server (through NAT64 if needed)
docker exec hcl1 ping6 2001:db8:c::80

# DNS query over IPv6
docker exec hcl1 dig @2001:db8:b::53 example.com AAAA

# HTTP over IPv6
docker exec hcl1 curl -g -6 http://[2001:db8:c::80]/
```

## Learning Resources

### IPv6 Fundamentals
- **RFC 8200**: IPv6 Specification
- **RFC 4291**: IPv6 Addressing Architecture
- **RFC 4862**: IPv6 Stateless Address Autoconfiguration

### IPv6 Transition
- **RFC 6146**: Stateful NAT64
- **RFC 6052**: IPv6 Addressing of IPv4/IPv6 Translators
- **RFC 2473**: Generic Packet Tunneling in IPv6

### Routing & Services
- **FRR Documentation**: https://frrouting.org/
- **Kea DHCPv6**: https://www.isc.org/kea/
- **BIND9**: https://www.isc.org/bind/
- **Unbound**: https://nlnetlabs.nl/projects/unbound/

### Tools & Platforms
- **tinet**: https://github.com/tinynetwork/tinet
- **OpenWrt**: https://openwrt.org/
- **Docker Networking**: https://docs.docker.com/network/

## Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

This project is provided for educational purposes.

## Author

SOICHI0826
