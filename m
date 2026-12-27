Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356784;
	b=2HqtxXVhDZubWRKc9PGiFk4MRcpuqiJh/pHlhY+QJXvpe4aGSIpKDdbbaSDQNlNjTDml
	 uHNhFBMdX1jnxro40V2CUJFye9kYiAZNaMjpYpJNON3I/ZmkCDsOSlKb35Ulwg9WxePve
	 loFgip0d8hoepBgEPFXjEl6q1mR+Ype64mdR8wRo1C8AzsVVs/UP6kuiFB4Njx2pOcJMz
	 cBBA2Zc/nfuOxGzBjZUOcelw5toxW1g6pZlJh+k4zjhCRfw3qkbtnZlPTNbrrvqrr1aWT
	 196oQfKXAVFiEWY5daZXOle2SxcZRGMznzExaoZOFLQhx9EHbcs7+tuePCLWBqMN4ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356784;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=82kdxyYjTip/iWkdUqF/0VXGU7rxO51xytJ4jIEeDFc=;
	b=cNsbg6i1kHv93NlTs03q7InR+0PYP+YEEoPTEeA33fozGE407Xk9yehsjyzMGy++aYWz
	 VYUunlK7wq8uShaq/XmVKCmYf2LmjkPCSmxt9vHbW+E7g7t3lB5RT+t5Bat5invzqZSgq
	 bsbwMNVHNgLZ0tMV5C6EGdjZAhjEEe22Toq5Xm7eWPJyeVqIsqnDOf4o7W7eM5jVtsWUa
	 iZwdGkPDq/6/fu8ZaWiM5nrz7Wfltj2gbt2O1N/RJLdl25j3OPcKqYJf/drVDX4yYPFHG
	 0pNPJzRHpNLS8cf9k8OgX3sDgv91vSBI3+F2sshxaYjpkwnm1PDpq1rmpfcIWmvSCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJx0lzH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B86B606A326
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJx0lzH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E351F000D9;
	Sun, 27 Dec 2026 07:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356784;
	bh=82kdxyYjTip/iWkdUqF/0VXGU7rxO51xytJ4jIEeDFc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VkJx0lzHFc9KnJurB7UnfT9KA71aUfzlg4WsYotK4wh91XI4oPd4IIwV43XjRUaNz
	 sbnIMGKVdjnirtrWWcrpUwoPawLCm1xLWhJpZMt6Tu9l7I7Ct8QLdGyaCS6pZFeQop
	 ZIl8lZfIT8lGR9mFx4WgaBHTAw35lk52fqM7aH/uXXTmFMV1cuA78plpYUQmx1zgC8
	 PnjT5A/24e2Sryrt+ie2Yg7onSaysC36T7xUXjU4CjbT9Xa5VxqBUDPdXXn1EgwD2U
	 I7VgjUnxAVoAKT7jljxwHLR4XRPNdgt5V8TCzY7c45H7y+4wTRfN8XeCnp32y8gGHW
	 nM6DaD2vvcrww==
Subject: Re: [PATCH net 2/2] selftests: net: test which ARP replies confirm
 reachability
From: netdev-bot+sashiko@kernel.org
To: michele.dionisio@gmail.com
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org
Date: Sun, 27 Dec 2026 07:33:03 +0000
Message-ID: <179835678344.179043.15979057747560273080@kernel.org>
In-Reply-To: <20261223065811.94575-3-michele.dionisio@gmail.com>
References: <20261223065811.94575-3-michele.dionisio@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] selftests: net: hand-rolled polling loop in Link.wait_state()

--

> diff --git a/tools/testing/selftests/net/arp_bcast_reply.py b/tools/testing/selftests/net/arp_bcast_reply.py
> --- /dev/null
> +++ b/tools/testing/selftests/net/arp_bcast_reply.py
> @@ -0,0 +1,146 @@
> +#!/usr/bin/env python3
> +# SPDX-License-Identifier: GPL-2.0
> +
> +"""
> +Test which ARP replies confirm the reachability of a neighbour.
> +
> +The host under test is a namespace with one end of a veth pair.  The other
> +end has no IP address: the test itself answers the ARP requests from there
> +with a packet socket, so that it controls the destination of the reply (link
> +layer unicast or broadcast) and its target hardware address.
> +"""
> +
> +import socket
> +import struct
> +import time
> +
> +from lib.py import KsftNamedVariant, NetNS, NetNSEnter
> +from lib.py import ip, ksft_eq, ksft_exit, ksft_not_in, ksft_run, \
> +    ksft_variants
> +
> +HOST_IF = "veth-host"
> +PEER_IF = "veth-peer"
> +HOST_IP = "192.0.2.1"
> +PEER_IP = "192.0.2.2"
> +HOST_MAC = "02:00:00:00:00:01"
> +PEER_MAC = "02:00:00:00:00:02"
> +OTHER_MAC = "02:00:00:00:00:03"
> +BCAST_MAC = "ff:ff:ff:ff:ff:ff"
> +
> +ETH_P_ARP = 0x0806
> +ARPOP_REQUEST = 1
> +ARPOP_REPLY = 2
> +ARP_FMT = "!HHBBH6s4s6s4s"
> +TIMEOUT = 5
> +
> +
> +def mac(addr):
> +    """Convert a MAC address to bytes."""
> +    return bytes.fromhex(addr.replace(":", ""))
> +
> +
> +class Link:
> +    """The host under test, and the packet socket on the other end."""
> +
> +    def __init__(self):
> +        self.host = NetNS()
> +        self.peer = NetNS()
> +
> +        ip(f"link add {HOST_IF} address {HOST_MAC} netns {self.host} "
> +           f"type veth peer name {PEER_IF} address {PEER_MAC} "
> +           f"netns {self.peer}")
> +        ip(f"addr add {HOST_IP}/24 dev {HOST_IF}", ns=self.host)
> +        ip(f"link set {HOST_IF} up", ns=self.host)
> +        ip(f"link set {PEER_IF} up", ns=self.peer)
> +
> +        with NetNSEnter(self.peer):
> +            self.sock = socket.socket(socket.AF_PACKET, socket.SOCK_RAW,
> +                                      socket.htons(ETH_P_ARP))
> +        self.sock.bind((PEER_IF, ETH_P_ARP))
> +
> +    def __enter__(self):
> +        return self
> +
> +    def __exit__(self, ex_type, ex_value, ex_tb):
> +        self.sock.close()
> +        del self.peer
> +        del self.host
> +
> +    def wait_request(self):
> +        """Wait for a request for PEER_IP, return its destination MAC."""
> +        end = time.monotonic() + TIMEOUT
> +        while (left := end - time.monotonic()) > 0:
> +            self.sock.settimeout(left)
> +            frame = self.sock.recv(2048)
> +            arp = struct.unpack_from(ARP_FMT, frame, 14)
> +            if arp[4] == ARPOP_REQUEST and arp[8] == socket.inet_aton(PEER_IP):
> +                return frame[:6]
> +        raise TimeoutError("no ARP request received")
> +
> +    def send_reply(self, dst, tha):
> +        """Send the reply for PEER_IP to dst, with target MAC tha."""
> +        eth = mac(dst) + mac(PEER_MAC) + struct.pack("!H", ETH_P_ARP)
> +        arp = struct.pack(ARP_FMT, 1, 0x0800, 6, 4, ARPOP_REPLY,
> +                          mac(PEER_MAC), socket.inet_aton(PEER_IP),
> +                          mac(tha), socket.inet_aton(HOST_IP))
> +        self.sock.send(eth + arp)
> +
> +    def resolve(self, dst, tha):
> +        """Make the host resolve PEER_IP and answer its request."""
> +        with NetNSEnter(self.host):
> +            with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as udp:
> +                udp.sendto(b"x", (PEER_IP, 9))
> +        ksft_eq(self.wait_request(), mac(BCAST_MAC),
> +                "the first request is broadcast")
> +        self.send_reply(dst, tha)
> +
> +    def wait_state(self, done):
> +        """Wait until done(state) is true, return the last state seen."""
> +        end = time.monotonic() + TIMEOUT
> +        while True:
> +            neigh = ip(f"neigh show {PEER_IP} dev {HOST_IF}", json=True,
> +                       ns=self.host)
> +            state = neigh[0]["state"][0] if neigh else "NONE"
> +            if done(state) or time.monotonic() > end:
> +                return state
> +            time.sleep(0.01)
> +
> +
> +@ksft_variants([
> +    KsftNamedVariant("unicast", HOST_MAC),
> +    KsftNamedVariant("broadcast", BCAST_MAC),
> +])
> +def resolve_confirms(dst):
> +    """A reply to our own request makes a new entry REACHABLE."""
> +    with Link() as link:
> +        link.resolve(dst, HOST_MAC)
> +        state = link.wait_state(lambda s: s not in ("NONE", "INCOMPLETE"))
> +        ksft_eq(state, "REACHABLE")
> +
> +
> +@ksft_variants([
> +    KsftNamedVariant("unicast", HOST_MAC),
> +    KsftNamedVariant("broadcast", BCAST_MAC),
> +])
> +def probe_confirms(dst):
> +    """A reply to our own unicast probe makes the entry REACHABLE again."""
> +    with Link() as link:
> +        ip(f"neigh add {PEER_IP} lladdr {PEER_MAC} dev {HOST_IF} nud probe",
> +           ns=link.host)
> +        ksft_eq(link.wait_request(), mac(PEER_MAC), "the probe is unicast")
> +        link.send_reply(dst, HOST_MAC)
> +        state = link.wait_state(lambda s: s != "PROBE")
> +        ksft_eq(state, "REACHABLE")
> +
> +
> +def other_host_does_not_confirm():
> +    """A broadcast reply to the request of another host does not confirm."""
> +    with Link() as link:
> +        link.resolve(BCAST_MAC, OTHER_MAC)
> +        state = link.wait_state(lambda s: s not in ("NONE", "INCOMPLETE"))
> +        ksft_not_in(state, ("NONE", "INCOMPLETE", "FAILED", "REACHABLE"))
> +
> +
> +if __name__ == "__main__":
> +    ksft_run([resolve_confirms, probe_confirms, other_host_does_not_confirm])
> +    ksft_exit()
>

[Severity: Low]
This isn't a bug, but Link.wait_state() open-codes a polling loop with a
time.monotonic() deadline and time.sleep(0.01), which is what
ksft_busy_wait() in tools/testing/selftests/net/lib/py/ksft.py already
provides. Other Python tests in this directory, such as
fdb_notify_portid.py and nl_netdev.py, use the shared helper.

Keeping a private copy means one more loop to maintain, and a timeout
here is not reported as such: wait_state() silently returns the last
state seen and the failure only shows up in the ksft_eq() or
ksft_not_in() check of the caller. ksft_busy_wait() would report that
the condition timed out.

Could wait_state() be built on top of ksft_busy_wait(), passing
deadline=TIMEOUT? The helper does not return a value, so the condition
would have to record the last state for the callers to check. If there
is a reason the helper does not fit here, could you explain it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223065811.94575-1-michele.dionisio%40gmail.com
