Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089950;
	b=03L2Kbshv/ce5V0CqPE29tunVy6UjA4w5kvvAhZYiuhahfHMkrc+XImM5OJ5JIhbyz+e
	 VNFxMQSH8Tvkpol65bPXGncgyRkQ3OSrVw/ahvzOErBJTDR6rOf+Mwk2BE8xwaKZ+NEoE
	 IDmh11iXhY4VlT8B4I6dOLfSHYLIOVaajpM+uzFLwSkCy8qT1CLhzMWT1Hz1kowgnRnXZ
	 uWImPWnR5kvhm87WY/VPbmaUDB9Ta+/D1rxIcdGqBGD/Bz5sd779lVa+ULTPQDUU75rD1
	 z57ld3cn8GCZLWoOP6OIosYw54Oj+xyM1BX1dMY1dQbREJwa2ChOkpq+TDTpMkyaOGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089950;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nz9v/JWT8kfwEd7hsuAg1Lq2bv6H/5FopTZ/3A7Jcs4=;
	b=S+tMrvGFYqAsQQNvZjvV42ewDaSrj6gxXHAHqiVGoKJkzbNpVYQMkcKYmCGbQQd/H5L6
	 9rg9tIBST+xVzvbelGwC4bL1fRni7KhldN0FqpHp0Tq34uY0vzH5LA18cSZNeUdCVxKml
	 lU/4qyfYFCZpvJVy9BaNylmuKgGB5q4ZQJP/74y+wdGGMQK+Z3edq0lDZDA5tkUU28tzT
	 CkrWGECQWVA05d0yc7MOw8ieDcK0wpkJAg/w94wrPAGdcd3UTAPvuK027RiQhCYabKddo
	 PB0tLgBl2BjE5dI1O8aLakCZ+Htke78o6TZXm0eTwrpMPTQ850/SD6hR85nv76OU9Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHJgtQaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF55606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHJgtQaA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797089950;
	b=dMzkFenoYjAComAWWCTSUW/qMmaWYXjKQKFbeXj6B9JK1mAFDm/UK+D3H4xWhSL2zPl6
	 7vDWFxB3uyDWPsg1xdsK+ihkOJ1PQNWC8wl0kYzHAMGdEtFGVDqQqpgdD5MoCA4yqSTwK
	 IkR6mAfNxBaHCq6xgpze0aYCtR1d2H83igKa576FtQatOxnDoFYBkItWqF9KrmOfO1S5Z
	 XrTAQmxzHL0L5Eo7+k2GMGaaeAsJHbsCDAMIC+Rhzk17TXWAxISwoDkpQ37qC1I4rHX83
	 AzzMpWXN7fGP+v4Thu62+aEUpADmctyqu2bY+nAX0tlibTZ57sG0Ow6Z5G3dEMzpA1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089950;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nz9v/JWT8kfwEd7hsuAg1Lq2bv6H/5FopTZ/3A7Jcs4=;
	b=h8qlEi+8gxEKQw2aQy6tHLvSKJDmgk+gUErNFPbJMsphpTtkHrucBm8zXcgNN/pwhiI0
	 Ik379LU4ZxsC5IyJMRBDoo3TLzqhBXkeOfqixUUvGm4MKkRX2HErKzCunc0r8BrNU5CZq
	 AheXEzWBzggRJYORJ0OQCxdTPKJbhSKrpGSadQCCHew+iLUbmbChV+MAj+30NkOEkJNzs
	 qER/ukxDqy8m1vqJfzuy0wnZ59DxvupU/rSgLHs4KRiMnlR2B+xQIDqbJ87m7EFkAwllh
	 3nLDVU0AYnJ0p8r4GHyGUu2TGgMI4XDD45i6sVSuW7QtABDGCz8SfWrUVMw1bvnPbaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C5EF1F00936;
	Sat, 12 Dec 2026 15:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797089949;
	bh=Nz9v/JWT8kfwEd7hsuAg1Lq2bv6H/5FopTZ/3A7Jcs4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HHJgtQaAFvPulAfpgpSd76cwNoLIlIr9YUGp36dLdjq0pl+BIEoFVKXyNbdfuELWm
	 03o7VRYgZyJiO4fWL9ciJNGODctMEc6DbKr1gaePaQX/Ari/3a9AQ+cVLf4lVCqmZz
	 r7dRypdyAhS3FrYKaBwxpowuKelCql7DLXrEkLuEV1gHSniSuzQNVqYa6jJr9rXSCT
	 444i4OhNfmGeKJe++wmnHGUendDqsPkE3oTF07jYjNhDRtITfhy4mjcLv989yHT6Nz
	 6/Is+YTDvaHhS1epah/YGAvqEoViEd+mhs2/gX4hp0CzqUHu/Lo69EZXL0b4qckp+P
	 PjXeSOAFzpHvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACE7752F54;
	Sat, 12 Dec 2026 15:39:08 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Sat, 12 Dec 2026 15:39:07 +0000
Subject: [PATCH net-next] ipv6: do not confirm the neighbour on ICMPv6 PMTU
 updates
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-ipv6-pmtu-no-neigh-confirm-v1-1-0f0806286b79@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDvQDDZKr1K60DjqCE5CEkUQ7
 960Xf68x3dC4iic4FmdEHmXJF5LmFsFbu50YpShNNCdrCFDKGG3GNa8oXpUlmlG53WUuGJr625
 41K5vGoIChMijHD/8Bcq53I8M7/+Stn5hl782XNcH9TKLaYgAAAA=
X-Change-ID: 20261212-ipv6-pmtu-no-neigh-confirm-864ad54cb772
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797089948; l=3565;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=oIp5hDjwReB3+Hei0kTIZoPZzhH8odcj5oL6noVZeCY=;
 b=7ry4MhTQjEbw38YiwNq1MH1p6CUVQKyAZTay4kaAaxwqzjLeOiOcwcD+OfzQYCVvUV4d0HZM9
 UrK93d2YXRVCrNJj3hRDC68EAX6xQgAxbvlO9NmMuJ3LKzlLNmdNBbu
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ip6_update_pmtu() passes confirm_neigh = true to __ip6_rt_update_pmtu(),
which confirms the next hop for the quoted destination before it looks
at the MTU. ip6_update_pmtu() serves ICMPv6 Packet Too Big messages,
including the socket-less paths in icmpv6_err() and udpv6_err(), so a
single forged PTB from anywhere refreshes the neighbour entry of the
next hop towards any destination its sender chooses. The MTU value does
not matter: an MTU of 0 confirms the neighbour and then returns.

A genuine Packet Too Big from a router past the next hop does show
that one of our packets got through it. Nothing here checks that the
message is genuine or recent, though: its source is not verified and
the quoted packet is whatever the sender wrote. So it is not the
forward-progress evidence of RFC 4861 7.3.1, and treating it as such
defeats Neighbor Unreachability Detection. With two default routers learned
from Router Advertisements and the preferred one dead, a remote host
that sends one PTB per second through the other router, quoting an
ICMPv6 packet from the victim to any off-link address, keeps the dead
router REACHABLE. The victim never probes it and never fails over.

Measured with r1 preferred and killed at t=10s, and PTBs with MTU 0
at 1/s until t=100s. The time is when the victim's route moved to r2:

                          no PTB   PTB, inner ICMPv6   PTB, inner nh 59
  Ubuntu 7.0.0-48         t=36     t=132               t=45
  net-next                t=45     t=104               t=44
  net-next + this patch   t=40     t=43                t=43

Without the patch, r1 stays REACHABLE with a confirmed age of 0 for as
long as the PTBs arrive, and fails over only after they stop.

Commit bd085ef678b2 ("net: add bool confirm_neigh parameter for
dst_ops.update_pmtu") made the confirm optional because a PMTU update
alone is no "evidence of successful two-way communication". It turned
the confirm off for tunnels and kept it for TCP flows, and it set
ip6_update_pmtu() to true only to keep the previous behaviour. A PTB
that anyone can forge is no such evidence either. TCP keeps confirming
through its own update_pmtu call, after its sequence number check, and
IPv4 does not confirm here at all (ip_rt_update_pmtu() ignores
confirm_neigh).

Do not confirm the neighbour in ip6_update_pmtu().

Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
This applies on its own and on top of Vladimir Vdovin's "ipv6: Cache
pmtu for all paths of a multipath route" v6, which changes the
exception handling in __ip6_rt_update_pmtu() but not the neighbour
confirm.
---
 net/ipv6/route.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 7abf78b62338..cbfa3dbe3d8e 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3021,8 +3021,12 @@ void ip6_update_pmtu(struct sk_buff *skb, struct net *net, __be32 mtu,
 	};
 
 	dst = ip6_route_output(net, NULL, &fl6);
+	/* The ICMPv6 error that got us here is not proof that the next hop
+	 * received anything: its source is not verified, so do not confirm
+	 * the neighbour.
+	 */
 	if (!dst->error)
-		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), true);
+		__ip6_rt_update_pmtu(dst, NULL, iph, ntohl(mtu), false);
 	dst_release(dst);
 }
 EXPORT_SYMBOL_GPL(ip6_update_pmtu);

---
base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
change-id: 20261212-ipv6-pmtu-no-neigh-confirm-864ad54cb772

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


