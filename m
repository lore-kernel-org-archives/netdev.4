Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.249.96.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225498;
	b=CWVScZUV9L8bhtHYjG4YzGShCxPk8VWdPy3p0YbcddKymLDteHMe4aQwfK5+6f+Kfjf6
	 qREX8wzZIwDcxIabAnuMYkCljmLJs1a8JGSnID8btxCOj9ReLZnpCT1f0tLHaWmHEJuOY
	 sOWsNjxDIf2/dVDp+orAK+Rbqj7hD2sD5yoyjZLjvf9RNZ2IcQAcHirBF3fszEEbtNV6l
	 LhhmBYha7wsSYlYGBDKstIj5yGOM/9FccRj5qo+bgjGWQw47Brqg9giq21mE96GfOsEvJ
	 GR+EwqrSEmFqKWwI3aFa3rxXyVbJpHmrKLryJ2MCsLSYmscEACjq4pp3FgxS7C8WpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225498;
	h=DMARC-Filter:DKIM-Signature:Received:X-Original-SENDERIP:
	 X-Original-SENDERCOUNTRY:X-Original-MAILFROM:X-Original-RCPTTO:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y3tIU2X71cciIVtIgT6cSSCVLtxZ6tL5WmgD4R9pBW8=;
	b=GSUsUN510xN3K04GbIYKdv0c/hL1qjBECjFuWwsBwa9itFajyk23ISlKeGr8jqnL9bPV
	 wu33BkgH38gp5sx0d22xHMRnVncmHjrzBo8fp+uDUVRxO/NoV2ogFzunMs5+354u8Dh7f
	 ++7o8V+hhFA3IFWZR2fis7UKwhkQrd/nP485MgF9v8QUFf++RyuYkTpzZFzKkcEeZ7bU9
	 yJbQIJztwi/aJjBPdxIhs5s76tZnHGDC9F8oT6yaUaQkSwf3UtkpUxe3FCLZsdXBanvzj
	 Zu0sL+8b4NjhW6kwUlFoQEn8hqTXYND5t74SoVzWNazI33jVBlHWXk31D3hiEpSNRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uos.ac.kr;
	spf=pass smtp.mailfrom=uos.ac.kr;
	dkim=pass header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=S4Vhbcl8;
	arc=none smtp.remote-ip=203.249.96.39
Received: from sniper.uos.ac.kr (sniper2.uos.ac.kr [203.249.96.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E466A606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 19:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E466A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=S4Vhbcl8
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uos.ac.kr;
	s=spamsniper-2026; t=1798225487;
	bh=harF+iWJouDczV0vUd8kB+LdX191zIHZ3tu+C0/y4gI=; l=4457;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=S4Vhbcl8LNGnNYcBwwaUsJaervq2X8AX/lpAFnIgCYSeT+QpyuAPesvVx2qOt0hul
	 kTtHhrxu4rED14752u0+XvCH/oLsS0TPhddACpgsmIGWxltibt+tidajay4aRqXNkj
	 FIj9cV19gU1h4NQbaR1q1HQYwzhN2MbFbobagKxo=
Received: from unknown (HELO localhost.taild276f1.ts.net) (love09010224@uos.ac.kr@1.242.174.244)
	by 203.249.96.39 with ESMTP; 26 Dec 2026 04:04:47 +0900
X-Original-SENDERIP: 1.242.174.244
X-Original-SENDERCOUNTRY: KR, South Korea 
X-Original-MAILFROM: love09010224@uos.ac.kr
X-Original-RCPTTO: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org
From: Seojin An <love09010224@uos.ac.kr>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH net] net: 802: fix out-of-bounds write in GARP/MRP PDUs with a tiny MTU
Date: Sat, 26 Dec 2026 04:04:36 +0900
Message-ID: <20261225190436.809863-1-love09010224@uos.ac.kr>
X-Mailer: git-send-email 2.43.0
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

garp_pdu_init() and mrp_pdu_init() allocate dev->mtu bytes on top of
LL_RESERVED_SPACE() and then reserve the headroom. A VLAN device accepts
an MTU of 0, in which case only the rounding done by the slab allocator
leaves room for the PDU. If the headroom fills the slab object on its own,
reserving it and adding the PDU header moves skb->tail past skb->end.

From then on skb_tailroom() is negative. The append helpers compare it
with unsigned lengths, so all their checks pass and the attributes are
written over skb_shared_info and past the end of the object:

  BUG: KASAN: slab-out-of-bounds in mrp_pdu_append_vecattr_event
  Write of size 2 at addr ffff888002aa76c0 by task swapper/0/0
  Call Trace:
   <IRQ>
   mrp_pdu_append_vecattr_event (net/802/mrp.c:398 net/802/mrp.c:435)
   mrp_attr_event (net/802/mrp.c:508)
   mrp_join_timer (net/802/mrp.c:588 net/802/mrp.c:605)
   call_timer_fn (kernel/time/timer.c:1749)

skb_release_data() then follows the overwritten skb_shared_info and the
kernel panics. An unprivileged user can trigger this from a user and
network namespace.

Always leave at least ETH_ZLEN bytes for the PDU. This is enough for the
headers, one VLAN ID attribute and the end marks, so skb_tailroom() stays
valid and long PDUs are split as intended. Read LL_RESERVED_SPACE() only
once. Tunnels raise needed_headroom while transmitting, so a second read
could reserve more than was allocated. Raising the minimum MTU of VLAN
devices instead would reject configurations that work today.

The bug was found with AI-assisted code review, which was also used to
draft the fix and this description. I reviewed both, had the mistakes in
them corrected, and stepped through the MVRP case in gdb with and without
the fix.

GVRP and MVRP both reproduced the panic as an ordinary user on unmodified
x86_64 builds of the net tree, with and without KASAN. With the fix, the
same test runs cleanly and sends all 150 VLAN IDs in well-formed PDUs at
MTUs of 0, 59, 61 and 1000. The needed_headroom race was only found by
reading the code.

Full x86_64 allmodconfig and allyesconfig builds with W=1 show no new
warnings. The kernel selftests do not cover this code and were not run. A
reproducer is available to the maintainers privately.

Fixes: eca9ebac651f ("net: Add GARP applicant-only participant")
Fixes: febf018d2234 ("net/802: Implement Multiple Registration Protocol (MRP)")
Cc: stable@vger.kernel.org
Signed-off-by: Seojin An <love09010224@uos.ac.kr>
---
 net/802/garp.c | 6 ++++--
 net/802/mrp.c  | 6 ++++--
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/802/garp.c b/net/802/garp.c
index de6b96bd4..2dafd164f 100644
--- a/net/802/garp.c
+++ b/net/802/garp.c
@@ -219,18 +219,20 @@ static void garp_attr_destroy_all(struct garp_applicant *app)
 
 static int garp_pdu_init(struct garp_applicant *app)
 {
+	int hlen = LL_RESERVED_SPACE(app->dev);
 	struct sk_buff *skb;
 	struct garp_pdu_hdr *gp;
 
 #define LLC_RESERVE	sizeof(struct llc_pdu_un)
-	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
+	/* A tiny MTU must still leave room for one attribute. */
+	skb = alloc_skb(max(READ_ONCE(app->dev->mtu), ETH_ZLEN) + hlen,
 			GFP_ATOMIC);
 	if (!skb)
 		return -ENOMEM;
 
 	skb->dev = app->dev;
 	skb->protocol = htons(ETH_P_802_2);
-	skb_reserve(skb, LL_RESERVED_SPACE(app->dev) + LLC_RESERVE);
+	skb_reserve(skb, hlen + LLC_RESERVE);
 
 	gp = __skb_put(skb, sizeof(*gp));
 	put_unaligned(htons(GARP_PROTOCOL_ID), &gp->protocol);
diff --git a/net/802/mrp.c b/net/802/mrp.c
index 160a3b145..2d7a1d867 100644
--- a/net/802/mrp.c
+++ b/net/802/mrp.c
@@ -308,17 +308,19 @@ static void mrp_attr_destroy_all(struct mrp_applicant *app)
 
 static int mrp_pdu_init(struct mrp_applicant *app)
 {
+	int hlen = LL_RESERVED_SPACE(app->dev);
 	struct sk_buff *skb;
 	struct mrp_pdu_hdr *ph;
 
-	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
+	/* A tiny MTU must still leave room for one attribute. */
+	skb = alloc_skb(max(READ_ONCE(app->dev->mtu), ETH_ZLEN) + hlen,
 			GFP_ATOMIC);
 	if (!skb)
 		return -ENOMEM;
 
 	skb->dev = app->dev;
 	skb->protocol = app->app->pkttype.type;
-	skb_reserve(skb, LL_RESERVED_SPACE(app->dev));
+	skb_reserve(skb, hlen);
 	skb_reset_network_header(skb);
 	skb_reset_transport_header(skb);
 

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.43.0

