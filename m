Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911845;
	b=EZ3EWgcvcMCuxOuVIiko70qXRNNRzLHmKL9I5jHOXBgRwdIwO4lYEElifETGUiDUNuAJ
	 5vlk8Ivq039K3f19U6NzNucnogIKiRWdtMd7Qrr347ZGOB6dGKJrz1poNETGrFD4JLBRL
	 5nriwA06TMKrvWMtIhJOXJMFAxUg2PY8zLjYMhzxaLgFkGMnDBN2BcHQgtCXxC04WgWc6
	 w5rIyEqyyiHbXgVUZbrC14NUMs1y96gNHYpI2tfzvHPDpy8a8J32FNoJrkyJGQo9ncRVs
	 R321bcJASyNyI9PC/8ZxqBql62pAxzlhWTkDbIQ9HMg1dXbcz2LTL5Z0DlI03+gLWJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911845;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=75qWm0T4k2jGyjWLmkvL3/j/ezGNEqd31QVmrQnbiQE=;
	b=QYsKbcRhuJvpNeb7/xbfbbTW9WpUYysYg1FzaxulavVgOHtJ4GTzb8fcPnqObiIWTDF2
	 r7J/tliqAnG0dkcLxrWx5zAKOpgj/8w9vBCzheFs9DeFZb4sUvIw/0IQ0meHU+H7OEQza
	 8YtoQ3r0LpgmnuH0ohBqOnBOD1133/XBUYfGZbpQQzfdt+3fKrEjmlgXif+BI6Qc225Hs
	 WPlOhFueAj+iwv4a96MHScE1USANIpyNQ39en4Lm7Dqz4Pe+LZ0prEEjBymG+xJKbIoIv
	 X6DMGuxBy+FYPfVkrY+lqbWJIpgL6NUE4GEHwTVUVnOp9+q3NyWKqjhzGZyB4BK1RVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FddXiCtU;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D2F606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7D2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=FddXiCtU
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jlZNp2hyDzNlfk;
	Thu, 10 Dec 2026 15:10:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796911834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=75qWm0T4k2jGyjWLmkvL3/j/ezGNEqd31QVmrQnbiQE=;
	b=FddXiCtUakGNiIU4VV1gUgM25gICJtvOpsrVAdiSpgiLh4Z4H6y24o4QfPzHJTheJ2MPww
	ph8yWL6sRuiPF05F7edH/h8Z1QdC+89LsWv2V3Mq5Ej2cF4ibsW9Jg9anvf1E7FtPqpr2o
	l4cOiMkd/UDSzP6bgOZs7FSKbkDi76Ag6cmW+W9UxyvySmIZxofJCL40PVRtZ8SX/YN0Sw
	KV+If/pvXCzQwyuOQfTEkvEUIC2ZXIP3hIBF+amMBSaAbytsLLNZ4hxA1u3A0TB12rW3hJ
	x7116Lt9B8tHHfA1QBjVUhS6oxm1vIxY2fEbET5n4WXDqWYLNtXrcw8ELbutpw==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	Antonio Quartulli <antonio@openvpn.net>
Subject: [PATCH net 0/4] pull request: fixes for ovpn 2026-12-10
Date: Thu, 10 Dec 2026 15:10:23 +0100
Message-ID: <20261210141027.1691668-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jlZNp2hyDzNlfk

From: Antonio Quartulli <antonio@openvpn.net>

Hi all!

This PR replaces the one of 2026-11-24 and keeps only the fixes that
belong to net, as requested by Paolo. The others will go via net-next.

However, I added a new patch (#1) which fixes a deadlock recently
discovered and reported by a user: when the outer packet of a TCP peer
is routed into an ovpn interface, ovpn_tcp_send_skb() spins on a
transport socket spinlock while the same one, or another peer's, is
already held. This is a minimal fix aimed at net: such packets are now
dropped instead of deadlocking. A larger improvement of the TCP TX path,
which also avoids these drops, will be submitted to net-next.

Patches 2-4 fix crashes reachable by a CAP_NET_ADMIN user:

* a raw socket with IPPROTO_UDP could be attached and used as a struct
  udp_sock (patch 2);

* a UDP peer could end up with an IPv6 remote on an AF_INET socket, and
  ip6_dst_lookup_flow() then dereferences inet6_sk(sk), which is NULL.
  Such remotes are now rejected via netlink (patch 3, slimmed down as
  requested) and the socket family is rechecked on TX (patch 4), as a
  peer can also float to such a remote via another socket of the same
  instance.

These issues came in as pre-existing Sashiko's findings.
They were then confirmed with human code analysis and ultimately
reproduced in our rig.

Previous PR: https://lore.kernel.org/netdev/20261125002239.1191542-1-antonio@openvpn.net/

Please pull or let me know of any issue!

Thanks,
	Antonio

The following changes since commit 39938b43216c6b673630304413616042d6cced3f:

  net: update RX queue kobjects during device unregistration (2026-12-09 12:35:04 +0100)

are available in the Git repository at:

  https://github.com/OpenVPN/ovpn-net-next.git tags/ovpn-net-20261210

for you to fetch changes up to b340b2d81be89a4c69e776142e136c5d5c8d9de8:

  ovpn: recheck UDP socket family before transmit (2026-12-10 14:54:41 +0100)

----------------------------------------------------------------
Included fixes:
* recheck the UDP socket family on TX and tear the peer down on
  mismatch, as a peer may float to a remote of the other family via
  another socket of the instance, or userspace may set IPV6_V6ONLY after
  attach, ensuring the IPv6 TX path never sees a socket without IPv6
  state
* reject UDP remotes incompatible with the socket family, fixing a NULL
  pointer dereference on TX when an IPv6 remote is configured on an
  IPv4 UDP socket
* reject sockets that are not real UDP or TCP sockets, preventing e.g.
  a raw socket with IPPROTO_UDP from being treated as a udp_sock and
  accessed out of bounds
* drop TCP packets instead of deadlocking when the outer packet of a
  TCP peer is routed into an ovpn interface while a transport socket
  lock is held

----------------------------------------------------------------
Antonio Quartulli (1):
      ovpn: drop TCP packets instead of deadlocking on nested socket locks

Ralf Lici (3):
      ovpn: validate sockets before attaching peer transports
      ovpn: reject UDP remotes incompatible with socket family
      ovpn: recheck UDP socket family before transmit

 drivers/net/ovpn/netlink.c | 32 ++++++++++++++++++++++++++++--
 drivers/net/ovpn/peer.c    | 19 ++++++++++++++++++
 drivers/net/ovpn/peer.h    |  5 +++--
 drivers/net/ovpn/socket.c  | 16 ++++++++-------
 drivers/net/ovpn/tcp.c     | 49 ++++++++++++++++++++++++++--------------------
 drivers/net/ovpn/udp.c     | 28 +++++++++++++++++++++++---
 6 files changed, 114 insertions(+), 35 deletions(-)
