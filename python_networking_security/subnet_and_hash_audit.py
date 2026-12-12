"""Computer Networking CIDR planner & Cybersecurity SHA-256 integrity verifier."""

from __future__ import annotations

import hashlib
import ipaddress
import unittest


def summarize_subnet(cidr: str) -> dict[str, object]:
    """Return key IPv4 subnet parameters for network planning."""
    net = ipaddress.ip_network(cidr, strict=False)
    hosts = list(net.hosts())
    return {
        "network": str(net.network_address),
        "broadcast": str(net.broadcast_address),
        "netmask": str(net.netmask),
        "usable_hosts": len(hosts),
        "first_host": str(hosts[0]) if hosts else None,
        "last_host": str(hosts[-1]) if hosts else None,
    }


def sha256_digest(payload: bytes) -> str:
    """Compute SHA-256 hex digest for integrity verification."""
    return hashlib.sha256(payload).hexdigest()


def verify_integrity(payload: bytes, expected_hex: str) -> bool:
    """Check whether payload matches an expected SHA-256 checksum."""
    return hashlib.sha256(payload).hexdigest() == expected_hex.strip().lower()


class TestNetworkingAndSecurity(unittest.TestCase):
    def test_subnet_summary(self) -> None:
        info = summarize_subnet("192.168.10.0/24")
        self.assertEqual(info["network"], "192.168.10.0")
        self.assertEqual(info["broadcast"], "192.168.10.255")
        self.assertEqual(info["usable_hosts"], 254)

    def test_sha256_integrity(self) -> None:
        data = b"shramsetu-verified-release-v1"
        digest = sha256_digest(data)
        self.assertTrue(verify_integrity(data, digest))
        self.assertFalse(verify_integrity(b"tampered", digest))


if __name__ == "__main__":
    unittest.main()
