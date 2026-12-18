Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612692;
	b=bOUp/MrTYjHDV+PuhF/coF8FfWNqBS3f6pO9SWsK/APwNHoPBdXMSCGb+gFImHkFQNrs
	 gdEWGJtZF+FtDgU9GI5RLYK6pQGe31W8AD5ww3XFEOU5xOCFhzf5B6wFIKtJc/XWXAe9j
	 1y/wedMrkeHVZMvOzdf6cr+UKBHp3BdPtdR53r3ltCaZb2JRiiE9JycP7cubG9Op08AGo
	 JYDWehaF2v+QgitH8rcCVpO2RTk69txI4i3TBX/Wn/Bgq2PE0N6NQ9USwo5A5Xd43Xvbj
	 nbOjlX4dqJlaYGYjM8qeINoUKpPhoNw2exhTgt9sVm0oSIUGWrQIuWcAaiPWa928jKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
	b=4sbGVyZbd3NnPcQZgPY2+jnflj02sVLtKEShEUzRL2Va/stbuv+0oGN38qoAgGGB+fI+
	 +51amdkSLZSbUADQ7rb9SoqLjzwuWwT9Khfraq+ZG1zwXsh/xj9gagJ3s+rKH6K+vnU5m
	 ql0f9RsnGUkpotWpsMgVGCFXkjsRl74eRVgP3sUAB+k7h24cK9r5lGTwbh+6QYJj+Gx+j
	 nVIpJvFxQ9VHdamS6G67aqe8gyiC2hc8jl2g/ZisGGcL3DDkgzM/CdyXvGB8eH1vqd/vd
	 aJpdCaKd+K/x8x7aABRphaEpw393zynYOoVVXzs6vLkjV8gSgBO9Vw5kBwNdsrSRWsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=GPzXV3oP;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3863D606A33C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3863D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=GPzXV3oP
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso987832a91.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797612691; x=1798217491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
        b=GPzXV3oPbo7uuVgbQrEeon9I2VdcF2o29z2mFSBnG4j1yq8c5kTIK4SMbJ+GcCc/k5
         3HruPUoT/7iAMqc79TJsRhqC5SkPds3hkv+BeKUO25T5Kn7e/LoGBkSQF00UGXcQ3UcV
         bXqbOUsg6+s/7mvyMt4ZVhBFFOwBDiaWkHr+fTuNj5ayLy2TSSz/7FcKDRxq+bzzv0N2
         VejnEhI+MvPkyqGaQwTNkuP2RcqUsYLWH7Xsd8vISldvq+QFS2XXUGeS0Bz8jIEp6TM8
         9XCWSTclSRSXS2v7sb0aGbwoNLBTz4r3AooRbQl+KwZ+6jTwUFnA9n3cLn+ok/MeZDn2
         1NSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612691; x=1798217491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
        b=MJ+1zAn+BepDdSEfYmtBF7CyMr6tYTxghy2sl2eC9JM8qQ2V/xxj/6pqSggL7jhYqR
         eFzury/gMotec+RY7Nj2R0n3bJXDnlHm1SsYJUN0S+XV/4XVLZQVnnyvTDjgHYOd0vLU
         E+MIrQ9N/Tlz+WBttCqxlPeCC6Qd8GNRdgSD+ayyC2m8kha7HJGxY4WUt28uy1U3Hihn
         TdalYWVCyZchBL6NqfHdqQpuH8ZHGEBOJz1toWrjpn9B7Ig803QqKi0iKfRT1gAmM2W1
         hgUHz20l6z4XUo5EopeLDRaSBTWLPS+L8i3U59Y5EG+0eQ8rDI1s/tZvQ9N9ZJhCyYZC
         vwFQ==
X-Forwarded-Encrypted: i=1; AL+hErF3jhX7d9YdmLPLLV+oFKnUEQft6vFXpglDSE0acDqYCx+fiIwbZyK3JITMPaQlhl1n/Kn2gbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwLOUkm70ui+JKHX6UydTdvKmHY4eupHoF8x9p59lQPSvddAjC
	7C9vyjPm6L4IfgWfPRTkLDk+Ljb09tYhrQGQ1Ne2AGotJe7nTqsI5xkmUHEblz1cYe+g
X-Gm-Gg: AZFdTZcJSUR6oJcHII/d2i2RRELW8VElGhk91SYerVOQrlQG1LV10xLWkpVSPYkcpb/
	ySKYq0xtkBlLTXRxYKh4gjwD/EDqqKK1z4qCDQWK9CKvPn1e6xsi6FhiFx9FIszMpOxelzgaibw
	zBfEA+uVq3f/wVvIAVE2nCEpY8uu0pLdGhSBYbxraKEobyxwk9aiz3cFkbcgfbgJDRJr7pvpi0G
	vr8iTO3S9RZ3j5Z16fTd70j3N9qfRBC0bciogkpmzdY9UsXEOGKZzpOJLBUEYc6lK93yGKbRyMt
	FAgzYLwTjfinlokGFq0QtfljI4bEP0qQNWqQ+R+movjd3G/tJ2NjJ2kFtELQ79IwJT7ruo+IJXO
	eT0abTtF08O4Hw48YGOteKIKLHI9GwSyE0kjl+r1qcF901UHQEVkBWy3pr7DkKcUA03YWUMKyb+
	ArTBnVSMGJazi2qbWaY7i3rBe30XD6K7c0FubJETPtgk9E4ECRRnqc59AycwoETFVBCAQ6Tcm/I
	gPi40/PMDPpyRvnBZ9U3dqtc4g90xEmwuNgtN35DJYpCdaRMYOj7zLku6c2N/D1GKujIBiy2R03
	DanG7EVAWboWGzdzJA4VzirCd6CMveR57u4MFkfda+5qJg==
X-Received: by 2002:a17:90b:2552:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9701fa4bemr5230653a91.63.1797612691494;
        Fri, 18 Dec 2026 08:51:31 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm299523a91.7.2026.12.18.08.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:51:31 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-use-after-free of a saved skb's route
Date: Fri, 18 Dec 2026 16:51:25 +0000
Message-ID: <20261218165125.3027985-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

IP-TFS keeps received packets until the drop timer fires: an
out-of-order packet in the reorder window (xtfs->w_saved), and the
first part of an inner packet that spans outer packets
(xtfs->ra_newskb).  These skbs keep the route of the outer packet: the
outer skb itself, or a copy made by iptfs_alloc_skb().  Each also holds
the state through its secpath, so deleting the SA does not free them.

If the network namespace is torn down first, the timer frees them after
struct net is gone.  An IPv6 route's dst_ops is net->ipv6.ip6_dst_ops,
so dst_destroy() reads ops->destroy and ops->kmem_cachep from the freed
struct net:

  BUG: KASAN: slab-use-after-free in dst_destroy+0x76/0x180 net/core/dst.c:113
  Read of size 8 at addr ff110000254b3530 by task swapper/0/0
   dst_destroy net/core/dst.c:113
   dst_destroy_rcu net/core/dst.c:133
   rcu_do_batch kernel/rcu/tree.c:2650
  Freed by task 13:
   kmem_cache_free mm/slub.c:6770
   net_complete_free net/core/net_namespace.c:530
   cleanup_net net/core/net_namespace.c:722
  The buggy address is located 3376 bytes inside of
   freed 9984-byte region [ff110000254b2800, ff110000254b4f00)

A user in a user namespace can trigger this with an IP-TFS SA on
loopback in a network namespace of their own.

IP-TFS input does not use the route, and xfrm_input() drops it from the
inner packets before gro_cells_receive().  Drop it when the packet
enters iptfs_input(), with the same skb_valid_dst() test, so no saved
skb holds a route.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested on ipsec/master 481815c2a56c with KASAN: our fuzzer's program, and
a variant that leaves a partial inner packet, reported every time before
the fix (also as an unprivileged user) and never in 12 runs after it;
inner packets are still delivered.  Mainline and net-next report too.
Separate from "xfrm: iptfs: fix KASAN use-after-free read of a saved
skb's device" (2026-12-17), which misses the partial inner packet; the
two touch neighbouring lines and git am -3 merges them cleanly.

 net/xfrm/xfrm_iptfs.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index a0df08490fb3..9c1fcdcb420a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -10,6 +10,7 @@
 #include <linux/kernel.h>
 #include <linux/icmpv6.h>
 #include <linux/skbuff_ref.h>
+#include <net/dst_metadata.h>
 #include <net/gro.h>
 #include <net/icmp.h>
 #include <net/ip6_route.h>
@@ -1753,6 +1754,14 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
 	struct sk_buff *next;
 
+	/* This packet, or a partial inner packet copied from it, can wait for
+	 * the drop timer until after its network namespace is freed, and its
+	 * route points into that namespace.  IP-TFS does not use the route,
+	 * and xfrm_input() drops it from the inner packets anyway: drop it now.
+	 */
+	if (skb_valid_dst(skb))
+		skb_dst_drop(skb);
+
 	/* Fast path for no reorder window. */
 	if (xtfs->cfg.reorder_win_size == 0) {
 		iptfs_input_ordered(x, skb);
-- 
2.53.0

