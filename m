Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.249.96.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604271;
	b=4efwILSduwqGAEU2DfM5gyZJVsa3LvuFNRKhSerFz+hxZtnUb5CLzbrWK0VkO3p5TTEl
	 ySMleVmR0vbrk48BBiwvJI1DCe9V4Xzn/mnLnYcFq8pIWyYAepen0OmGeITHvmQIZP909
	 o+QaK9trzBSsxjmDphS2dSL2iFiKbAe9nVVcXBs7seNddcbON2HS9ud8LZe8Tlj3MetiJ
	 i3zt5WkCzAgNkvBiCwP/8+y/TEqrEGvNVVV5I/704GBlma4F/txnAL/3Y51E+1hfGMTR7
	 02YzmJXqUEVQVSpiB+2kRrh83MCbKSYZ1664YLic02I77898sO8Cez93neK2IK2M2Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604271;
	h=DMARC-Filter:DKIM-Signature:Received:X-Original-SENDERIP:
	 X-Original-SENDERCOUNTRY:X-Original-MAILFROM:X-Original-RCPTTO:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/p57sj/PBOCQ2VZ5pRglneZgCDhouAq1CUfVP7URSL8=;
	b=dOC+a5OsNu9+7u2jTKLGSymXdLpYeB19dufvAR/Mk0CJGsql8V68f6VNjQkVIDOY77zU
	 YiS4vYGxIfELPBx9fD0vIW4rKmcXeCGNqs+2wrkT7tj39ipKP7JprhNWIrNLRYLzL07QP
	 I/HLyc7bxGA5gwxdZr+vsycbHI5NPe73fQuyhp7lgFGPCENQoBco3jKoicTMIaRBWF59G
	 8pcJGzzkpZSFzHIXq8CK6ncE2WbuMPAYGKlD92Jp/ZgvQuzSsfNMlrDOBVEB/66GcMXj2
	 P0q7XD9qJdQinYe5RO4QJGZeCRVBP5/ulMByjO7ODDmdLSXNxKyVl3A7QkYyJLUZPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uos.ac.kr;
	spf=pass smtp.mailfrom=uos.ac.kr;
	dkim=pass header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=NvMK2V6N;
	arc=none smtp.remote-ip=203.249.96.38
Received: from sniper.uos.ac.kr (sniper.uos.ac.kr [203.249.96.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD42606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uos.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uos.ac.kr header.i=@uos.ac.kr header.a=rsa-sha256 header.s=spamsniper-2026 header.b=NvMK2V6N
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=uos.ac.kr;
	s=spamsniper-2026; t=1798604260;
	bh=3v0gtLHKuZWKpxR2dZut27sUN/+0efdIwfAwNvtPQQk=; l=5152;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=NvMK2V6NhFA39OdrFnkQDeqS6mJIxLUBeSPuWtKDWtkqLYBR2x/411KH3hWjW0GIt
	 NFmHcxwCbfalgQXxBZYbz2x6dxyRk1YkNYSTrN/0jmwsb8pOtIK6wGU4b4KoSm7jcn
	 Ko8wpcx4c4QDhmUknVF4Sl4w8MXLmL/E5y1MImyA=
Received: from unknown (HELO localhost.taild276f1.ts.net) (love09010224@uos.ac.kr@1.242.174.244)
	by 203.249.96.38 with ESMTP; 30 Dec 2026 13:17:40 +0900
X-Original-SENDERIP: 1.242.174.244
X-Original-SENDERCOUNTRY: KR, South Korea 
X-Original-MAILFROM: love09010224@uos.ac.kr
X-Original-RCPTTO: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	zhaoyz24@mails.tsinghua.edu.cn,
	netdev@vger.kernel.org
From: Seojin An <love09010224@uos.ac.kr>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	zhaoyz24@mails.tsinghua.edu.cn,
	netdev@vger.kernel.org
Subject: [PATCH net v2] net: 802: fix out-of-bounds write in GARP/MRP PDUs
Date: Wed, 30 Dec 2026 13:17:33 +0900
Message-ID: <20261230041733.1521823-1-love09010224@uos.ac.kr>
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
LL_RESERVED_SPACE() and then reserve the headroom, but dev->mtu can be
almost anything. A VLAN device accepts an MTU of 0, in which case only the
rounding done by the slab allocator leaves room for the PDU. A VLAN on top
of a macsec device with an MTU below VLAN_HLEN gets an MTU close to 2^32,
because vlan_newlink() subtracts VLAN_HLEN without a check. The size then
wraps around to slightly less than the headroom.

If the headroom fills the slab object on its own, reserving it and adding
the PDU header moves skb->tail past skb->end. From then on skb_tailroom()
is negative. The append helpers compare it with unsigned lengths, so all
their checks pass and the attributes are written over skb_shared_info and
past the end of the object:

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

Clamp the MTU used for the allocation to ETH_ZLEN..ETH_MAX_MTU. ETH_ZLEN
bytes are enough for the headers, one VLAN ID attribute and the end marks,
so skb_tailroom() stays valid, and ETH_MAX_MTU keeps the size from wrapping
around. Read LL_RESERVED_SPACE() only once. Tunnels raise needed_headroom
while transmitting, so a second read could reserve more than was allocated.
Raising the minimum MTU of VLAN devices instead would reject configurations
that work today.

The bug was found with AI-assisted code review, which was also used to
draft the fix and this description. I reviewed both, had the mistakes in
them corrected, and stepped through the original MVRP case in gdb.

GVRP and MVRP both reproduced the panic as an ordinary user on x86_64, with
an MTU of 0 and with a wrapped MTU. With the fix, neither case panics or
triggers a KASAN report, and all 150 VLAN IDs are sent. The needed_headroom
race was only found by reading the code. The kernel selftests do not cover
this code and were not run. A reproducer is available to the maintainers
privately.

Fixes: eca9ebac651f ("net: Add GARP applicant-only participant")
Fixes: febf018d2234 ("net/802: Implement Multiple Registration Protocol (MRP)")
Cc: stable@vger.kernel.org
Signed-off-by: Seojin An <love09010224@uos.ac.kr>
---
v2:
 - Also apply an upper bound. The size could still wrap around when the MTU
   of the device is close to 2^32 (Sashiko).
 - Drop "with a tiny MTU" from the subject, update the description.
v1: https://lore.kernel.org/netdev/20261225190436.809863-1-love09010224@uos.ac.kr/

 net/802/garp.c | 11 ++++++++---
 net/802/mrp.c  | 11 ++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/net/802/garp.c b/net/802/garp.c
index de6b96bd4..9f42a9efb 100644
--- a/net/802/garp.c
+++ b/net/802/garp.c
@@ -219,18 +219,23 @@ static void garp_attr_destroy_all(struct garp_applicant *app)
 
 static int garp_pdu_init(struct garp_applicant *app)
 {
+	int hlen = LL_RESERVED_SPACE(app->dev);
 	struct sk_buff *skb;
 	struct garp_pdu_hdr *gp;
+	unsigned int mtu;
 
 #define LLC_RESERVE	sizeof(struct llc_pdu_un)
-	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
-			GFP_ATOMIC);
+	/* A tiny MTU must still leave room for one attribute, and a huge
+	 * one must not make the size wrap around.
+	 */
+	mtu = clamp(READ_ONCE(app->dev->mtu), ETH_ZLEN, ETH_MAX_MTU);
+	skb = alloc_skb(mtu + hlen, GFP_ATOMIC);
 	if (!skb)
 		return -ENOMEM;
 
 	skb->dev = app->dev;
 	skb->protocol = htons(ETH_P_802_2);
-	skb_reserve(skb, LL_RESERVED_SPACE(app->dev) + LLC_RESERVE);
+	skb_reserve(skb, hlen + LLC_RESERVE);
 
 	gp = __skb_put(skb, sizeof(*gp));
 	put_unaligned(htons(GARP_PROTOCOL_ID), &gp->protocol);
diff --git a/net/802/mrp.c b/net/802/mrp.c
index 160a3b145..6f010304e 100644
--- a/net/802/mrp.c
+++ b/net/802/mrp.c
@@ -308,17 +308,22 @@ static void mrp_attr_destroy_all(struct mrp_applicant *app)
 
 static int mrp_pdu_init(struct mrp_applicant *app)
 {
+	int hlen = LL_RESERVED_SPACE(app->dev);
 	struct sk_buff *skb;
 	struct mrp_pdu_hdr *ph;
+	unsigned int mtu;
 
-	skb = alloc_skb(app->dev->mtu + LL_RESERVED_SPACE(app->dev),
-			GFP_ATOMIC);
+	/* A tiny MTU must still leave room for one attribute, and a huge
+	 * one must not make the size wrap around.
+	 */
+	mtu = clamp(READ_ONCE(app->dev->mtu), ETH_ZLEN, ETH_MAX_MTU);
+	skb = alloc_skb(mtu + hlen, GFP_ATOMIC);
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

