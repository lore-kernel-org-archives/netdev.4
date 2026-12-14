Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256713;
	b=ih/QoSmya50TWLcbqQDrq9gIrOn3IlbdNFoSNQdxZf62AOQ0h0CKB+pHgAgP0g2CUuv0
	 TPZtUQZlhM6LHXLl9tQ6jY+E3tj3VJvri22zGBNPopPAP3UNc4HzCu4xNaAxhtePu0Fqc
	 0ixZLgmo3Wo6d2TsX+akPzHXuW9foRldglz83E5cN2Emp07ubL1yWLPZfVhkRf4TUVMrr
	 N8k56pLN+kKfUOGTt3NQcAyhZvT34gI4xigjPM5i6Td7RBN9scFIHYXWCQxy/TK+pjm3u
	 wOgJE+oppBemB/ZWmieZvI7/E2eOnjIrPXCpKLf2+WoaffgEKXWf987/zlxtETGbKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N/nFKakEekSkbL/+n9qO9Mi2qW0wStLw8s+Fndus7Rw=;
	b=szU56eaJ5e52mlrRZOTd/GsHw4jpXJmquRC7drE6UCEiCHhn3w9bYq9KulRtcw2MzBZE
	 SRykHIht8nDkXw/F8ME/IkflBAWolqUIkahuSiNcSN/C24iICdPzeE23zU/TPvBfyx2qh
	 7lQU3YOI9Q6GMBfVBa6hhIzdjeoulYs3HfcQSuhjxr8leVfFTuxIJDzcTrX1TlmjOAJxw
	 Xyev8+/HaHnZzOuqwLxkOetBlaGQXTRlM8raPDCHtgNo/rO7Q/HDc9tP0HdSkFci1/6Fr
	 utJ02ofDAmNwonFU7ptBYVuuykLGGDemyTnbhmgRgtq1vGUZc23kc1WSbqT2hId+EqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IdQTylQw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B518606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B518606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=IdQTylQw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48dee593f18so2305184f8f.3
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:58:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797256711; x=1797861511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/nFKakEekSkbL/+n9qO9Mi2qW0wStLw8s+Fndus7Rw=;
        b=IdQTylQwsTNZxFdl6+igpL37uPL73zhAhOppV6rpRIiAH/4eVpbTi82JU3cOVVffxF
         dZNG+VUuXJXal4HdQg6zjwPmSCdMKmKSKk+OuEeAltbjGeuvUTflaB84U1Ao2GgIwTMX
         2pG+Bb0GxH+NHubuBJwTg1XfILCVjVF9aW5FzkDij/mxe81aVDoRWgsdQMAmrOMTYcO9
         x9xEngAsotZ2BJfVtmGgyMVhsFU0zu5XJLnWCFs+zCPbDRBLMNJ3/bv2iBKVVAWO9nvp
         ZYu4T8qcTnl0+PQ1cYFAaB9QxoxqeGGXVfDsEFPDIPaCvc84KmZEQJRxTFMdG5uIb+bK
         TfIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256711; x=1797861511;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/nFKakEekSkbL/+n9qO9Mi2qW0wStLw8s+Fndus7Rw=;
        b=WtqV5aYKLk/ClscleOHiByVT1KCgp4Gd8ojqpQAGyniO3pDX5r03Ch7Ii3X2zvSlCh
         GjuuFi7CpmdaZbcni2Q88dLCeCEIffvkIBg9jzOeX2Ky3TWZ56LtMLhJEKsN2Pi97Lia
         3NwddsPa35hja5KKu5WRcp2XFnQNwnBe52cU/3nUR1d7btAih7jshyZ7xwR+kYCpB5jj
         yuh47ExLGUFUtc9BeQ/AV++2hU/TtA8VuJNtZv0EYdrQ01+MOeBHQysr8ajJ/vyo8mQ9
         4oqp2BK9QFUU8jjx5IALqcQr3Tb5eD+ETD+x+VuG2FCZlZ+IFIjC46WuyTSHupY8TQid
         CQ/A==
X-Gm-Message-State: AB4q+uGeR9YXwZsIE7NJ6wGTe4m5Yb05BECSHWOnMc7bEX/luYfojBa6
	C4iA2j2dPfyr+ijQxjd+KD9GJSlP1PaRVV0v4ZabR2viL+3N15xVuVFEG+kylcSR3rNFYcuvxng
	bwj0GBoKQnCNv1rEWH2uAMpLpOFe9yxY/37YPK367+lDEPPVMfAyPYwnbDSmcRtrV
X-Gm-Gg: AZFdTZcQqAYtxb7MKzVrpDlyGgLFlhZIjwpAyV8B0vFWdE0IuVIF6UJJZ4GLTjCbrf+
	w2fyr8uj+G3tdyWNJtpZFDHuFS8NR8k908FSQQqDZ8yPEQj3jNrLE00sOJ7FZ4hNXunedqKvHGh
	4SrqasNxD0HkHVpbRKWA+VTxWS7uzf2OsVKcmaQUV/DWzwOWh/zT1Gf3/ki5dkC0/69Gy+GciE3
	lgzEhfn0wC6JUwKtlSt7N7OdAB5S1SbyfHaHlZZRB57KxGxQ95vjDHOHR1JWDeeQGRRvCosM66X
	jVwDUF5NYnl5RrEQNFwDQeLwtfR4trD2DncgeCns6Q+QTvneRRCem+iw+YuSoBYNjp7trvlB/e9
	fg8bz7kFmD3/vNJnrmROXyEg3wNzQwICSPhR30Rk2haoNXk8W5egxgxiR54iUvb9jJKUkM6sQsW
	LqbCMOrUhGTcWlftByLlSl/TbKQGSTF9mKzr5PkrLYdGuivmg8Bfexral7UH/ku/Kv//sn6mfLf
	G35sQl3JDblAMG9gPk2dcmINv5eHugCveV+QO0NenS7hifAQwvjmkaHLL6dKVcBNl29yeuiE44j
	RBxd74L3Vlt6eE5SHY381lQ7scCJdiu/fBwgwZMr/DzMK55xgnaFzmoAD7i68dSY5xkFkkC+ug=
	=
X-Received: by 2002:a05:6000:1868:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e558ccac15mr10313216f8f.40.1797256710572;
        Mon, 14 Dec 2026 05:58:30 -0800 (PST)
Received: from inifinity.homelan.mandelbit.com ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091f7sm10022283f8f.18.2026.12.14.05.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:58:30 -0800 (PST)
From: Antonio Quartulli <antonio@openvpn.net>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	Antonio Quartulli <antonio@openvpn.net>
Subject: [PATCH net 0/4] pull request: fixes for ovpn 2026-12-14
Date: Mon, 14 Dec 2026 14:58:23 +0100
Message-ID: <20261214135827.1480856-1-antonio@openvpn.net>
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

Hi all!

This PR replaces the one of 2026-12-10, which in turn replaced the one
of 2026-11-24 keeping only the fixes that belong to net.

Patch 1 fixes a deadlock recently discovered and reported by a user:
when the outer packet of a TCP peer is routed into an ovpn interface,
ovpn_tcp_send_skb() spins on a transport socket spinlock while the same
one, or another peer's, is already held.

Compared to the previous PR, patch 1 has been replaced: the minimal fix
that dropped such packets could still deadlock when a qdisc is attached
to the ovpn device, and it dropped packets on ordinary lock contention,
as pointed out by Sashiko. The socket lock is now only tried, and TX is
deferred to the per-socket worker when it is busy.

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

Previous PR: https://lore.kernel.org/netdev/20261210141027.1691668-1-antonio@mandelbit.com/

Please pull or let me know of any issue!

Thanks,
	Antonio

The following changes since commit 035e8551018552be3eb2fd78c886a0f09d24363e:

  macvlan: reset conntrack on broadcast delivery (2026-12-11 17:54:37 +0100)

are available in the Git repository at:

  https://github.com/OpenVPN/ovpn-net-next.git tags/ovpn-net-20261214

for you to fetch changes up to 369391d9f5ee192429626cc66d195e308cd71760:

  ovpn: recheck UDP socket family before transmit (2026-12-12 01:05:07 +0100)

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
* avoid nesting TCP transport socket locks, which deadlocks when the
  outer packet of a TCP peer is routed into an ovpn interface, by only
  trying the lock and deferring TX to the worker when it is busy

----------------------------------------------------------------
Antonio Quartulli (1):
      ovpn: avoid nesting TCP transport socket locks

Ralf Lici (3):
      ovpn: validate sockets before attaching peer transports
      ovpn: reject UDP remotes incompatible with socket family
      ovpn: recheck UDP socket family before transmit

 drivers/net/ovpn/io.c      |   2 +-
 drivers/net/ovpn/netlink.c |  32 ++++++++++-
 drivers/net/ovpn/peer.c    |  19 ++++++
 drivers/net/ovpn/peer.h    |   7 ++-
 drivers/net/ovpn/socket.c  |  16 +++---
 drivers/net/ovpn/tcp.c     | 140 ++++++++++++++++++++++++++++-----------------
 drivers/net/ovpn/tcp.h     |   2 +-
 drivers/net/ovpn/udp.c     |  28 ++++++++-
 8 files changed, 177 insertions(+), 69 deletions(-)
