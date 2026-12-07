Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610270;
	b=mYInlLPEPygy8q2VpGmPkQvlSST3+rtFI/WBv+uSE3/KKdL0gxUtZTNZNJ0qWiMCjo8y
	 Zx+6Whhzoz4nHhQvdU2LhH82+Qsw9iPA1AyE2l3Y9umBxwXxAxwpil4mI173NBowyKUg8
	 1G0byzvL6hYB6vzYe5mUJxmH0ROwvu0ZCd1nRCyG4w1iLkFTRZ3O+1rGH/maretwYwfVH
	 Rfoj6OlSSmeU/6S7n1UfF2AG5bETklsKs2PYI+tKrDb2BVCHcwKSWjGiIV5wCjkSs7Uvm
	 PY3WAEB8MJQcOqKKONuO8goRs9aQio9HaWpVSKJSC1Eg4MVmICZyQ3/Eo/9j4djWznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nXvRtvlxlSiSXlLe0EFFhcDenvhE6UCffGxgoj4cf4A=;
	b=1X3etN/WlM2/UY54gBnZ1u++MphYNEw/0T+kWlQ0dEp5F4dWSuX4KitA1EIe4dhoMsPN
	 9eQB5/RdmmoWWElk+LhZIMOIMA5n06nvL3zsC3syLOEg1ukrGTXLDbjS71WofOVc5TLlb
	 z0KmS4CcTq8pqCvl0LR6rhpEl1h/5Wkvhv9rzmmQ2pj9X+2HgYb9kNct84TKeyYLf2VCo
	 xnlkr/r7BLn9NU88qfu8uqxuTUKOm3B4kbwUxSFrfwPwJ02PHxm6MhUljjj6QmW0fwlek
	 7VSarp+yq6kTvmTPUAEYxFM8LZE89Mue/yLZG6/CgZU6dbG7QoVfS0DHXFhc+MUVXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=brgzlWCc;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A0A606A33C
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A0A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=brgzlWCc
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so4616059eec.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1796610268; x=1797215068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nXvRtvlxlSiSXlLe0EFFhcDenvhE6UCffGxgoj4cf4A=;
        b=brgzlWCczXMSdQ+1cVuAj60A/aoSF04EeuzLTKVGO4kWi5/KGGalyAT9Jz/th2Sbo+
         EiOX5TzyoEZfYwszhYRh6ooMwag+BpN/T4COMUE0yoiK1Yusv50ps/u8mENVyBqFTXSN
         9z/+tpocKgXy7vw8gcUreH6wh3fxTay19WmRa+GyB5r89N31glLk6Lsd5mDxgQMzLVQ7
         bNtg1Wv3dLblORpSAE68KJIgfKLbZ3Qh/mB2iUtVmGD1Y/BlAicihP9N/LMehsFIBKOD
         SNMKvhmyOWt3gJzr/REW9Go9acABvCPzdop6Rxb40y0huHr7RaDbN3B6g2NXkYpGoj5S
         cW1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610268; x=1797215068;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXvRtvlxlSiSXlLe0EFFhcDenvhE6UCffGxgoj4cf4A=;
        b=aNS4jgA8JAwUlxy4PYJEnMZNuKR/K6sNyYDMmxIBJSRUAtIV4ZptDn0/wwur0VDh6p
         GSidm0SPY44Y2zNCPU6tjV5eon3KZ/nTDlp06/mfSDj1tO8EnkYWW+r9FeiQgf/SRHQ6
         POAQcmxdU/v+JL9VZ8Yvi4tQ1vB3muEec9oMoBAjWXRr7oOzXhln0tZh1VeHteUrjoW4
         6xoVjnKOPgyrBsQGdp8PKEF15yDT/AGiyNHxFT4nawbYJH78GumT9OoDh4H+ef6/zS92
         UeGLv5BKI+p8kwTVEx7satMKpFS/+X6emZ+dCFgSSTV+nR6thV61yPc4UCdyrglX10Uz
         t8KQ==
X-Gm-Message-State: AB4q+uGApsjbf7tlAZaJgPM62vsMeLo5xcvAfdhAxgHvxR+LqA+jkApf
	+zqtY/qlhOXB97MEEqyNgU2U9LG+SaGPPpxTRyauoX8OFvyTnXoq9SKzMxDu06Gy9/FXz3Emopi
	VbakQTw==
X-Gm-Gg: AZFdTZeUz1FZxqnwh1PKfXH5WNj/Y7AsxqSJWV0PUABlvpvb8sTJr0mmKI73NHyTqAW
	847Zu5qSJXNFhiSqFUeIHPT1ZgIHgYNB0k6hMhVOdrq0J6O4PP8YSHZKCJVnEi2Pli2DQQZED8p
	NVa6Cr6ULyppZFnUB7aPV4TlmKR7Z697h7mos3aW2+ZrZkz05ViyHOe4gSFZpeCorNnh12k98cx
	GbxoQxzn3+zmh+RTQFpSYWIUabvzGkYLJ6BDwU/fhu4oiafXFFVqW2XD3u24qnOj1LWPrGFW6V+
	+yE5e3nZAfeTBthnQApF1rC5J4JSVzPRd3T+OgTs7SJ489EmdC6TCcWpcJPPXTyQhydOQD8UZ+B
	tEN8bz/mals2QSjOS1wEuGKl+4vnqRQZK3wST5bT8pG9eqhEXIOJl0nWEef3Eo+j4fDch2Kyne4
	B6pu86cj5UB9kxDsyg+vUdAilNumhcIrhlVMgWxH3o1qS4PMH60N8EUObuqnkF/nuZ7QGh0mCJS
	2Ui42Acw3IqFTRPktF3mpHmdLwcZABRMPMSGGeg9XxvOjZx4nOCKfZy1OutpfHHebcp0cgBEmTX
	lclTJe5k+qPKtNEzYYyZW4I6LM3gQzPxUwDenAs=
X-Received: by 2002:a05:7300:3119:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-3875213a1f7mr10260630eec.13.1796610267941;
        Sun, 06 Dec 2026 18:24:27 -0800 (PST)
Received: from enjou-Legion-Y7000P-2019 ([174.136.206.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm33130869eec.16.2026.12.06.18.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:27 -0800 (PST)
From: Ren Wei <weir@nebusec.ai>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	vega@nebusec.ai,
	sashiko-bot@kernel.org,
	rakukuip@gmail.com,
	weir@nebusec.ai
Subject: [PATCH net v2] net: erspan: avoid out-of-bounds reads on short non-IP frames
Date: Mon,  7 Dec 2026 10:24:18 +0800
Message-ID: <20261207022418.3759355-1-weir@nebusec.ai>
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

From: Luxiao Xu <rakukuip@gmail.com>

erspan_build_header() and erspan_build_header_v2() unconditionally read
the inner IPv4 tos or IPv6 traffic-class field based on the outer tunnel
address family flag (is_ipv4), and dereference eth->h_proto and the
following 802.1Q TCI without verifying frame length or linear data.

In addition, erspan_xmit(), gre_tap_xmit(), ip6erspan_tunnel_xmit(),
and ARPHRD_ETHER ip6gre_tunnel_xmit() rely on pskb_inet_may_pull(),
which requests zero network-layer bytes for ETH_P_8021Q/ETH_P_8021AD
frames. Short or truncated VLAN frames can therefore enter transmit,
causing ip6gre_tunnel_xmit() to dereference unpulled IPv4/IPv6 headers,
or reaching downstream ip6_tnl_xmit(), ip_tunnel_xmit(),
ip_md_tunnel_xmit(), and ip_tunnel_get_dsfield(), which call
skb_protocol(skb, true) after GRE/ERSPAN headers have been pushed.
Because skb_protocol(skb, true) walks VLAN tags from skb->data instead
of skb_mac_header(skb), those helpers read into the pushed tunnel
headers and inner MAC bytes and can reclassify a short non-IP VLAN frame
as ETH_P_IP or ETH_P_IPV6, reading unpulled bytes past skb->len. Even
with skb_mac_offset(skb), shared tunnel helpers can still encounter
unpulled inner headers (e.g., for ETH_P_IPV6 payloads when CONFIG_IPV6
is disabled).

Fix the full transmit chain:
- Add ip_tunnel_eth_prepare() in include/net/ip_tunnels.h and use it in
  erspan_xmit(), gre_tap_xmit(), ip6erspan_tunnel_xmit(), and
  ARPHRD_ETHER ip6gre_tunnel_xmit() (skipping VLAN walking in
  ip6gre_tunnel_xmit() for non-Ethernet devices) to ensure ETH_HLEN bytes
  are linear, walk VLAN tags from ETH_HLEN with skb->mac_len cleared,
  reject truncated VLAN tags, and pull any inner IPv4/IPv6 base header
  before updating the network header.
- Add erspan_get_tos() and erspan_get_vlan_tci() in include/net/erspan.h
  using skb_header_pointer() so ERSPAN header construction safely
  handles non-IP, VLAN-tagged, and non-linear skbs (preserving existing
  ETH_P_8021Q-only extraction for ERSPAN VLAN TCI/En), guard
  erspan_fb_xmit() length checks with skb_header_pointer(), and drop the
  obsolete is_ipv4 parameter from the ERSPAN builders and their callers.
- Add ip_tunnel_payload_protocol() and ip_tunnel_hdr_ptr() in
  include/net/ip_tunnels.h using skb_mac_offset(skb) for ARPHRD_ETHER
  devices and bounds-checked skb_header_pointer() access (allowing valid
  linear headers between skb->head and skb_tail_pointer(skb), such as
  pulled outer IP headers on WireGuard receive), and use them in
  ip_tunnel_get_dsfield(), ip_tunnel_xmit(), ip_md_tunnel_xmit(),
  tnl_update_pmtu(), and ip6_tnl_xmit() (both NBMA lookup and hop-limit
  inheritance).

Note on concurrent mailing-list work: Anton Danilov's ip6_gre/erspan
series -- v6 (<20261008012554.202925-1-littlesmilingcloud@gmail.com>),
net-next v7 (<20261201005941.1536429-1-littlesmilingcloud@gmail.com>),
and net-next v8 (<20261202123613.1708463-1-littlesmilingcloud@gmail.com>)
-- overlaps in include/net/erspan.h (patches 1-2) and net/ipv6/ip6_gre.c
(patch 3). However, v8 targets net-next (reworking the exported
ip6_tnl_xmit() signature), remains under review with open questions on
QinQ COS consistency, protocol-read splits in patch 3, and ip6erspan
PMTU accounting in patch 4, and explicitly leaves the IPv4 transmit path
(erspan_xmit(), gre_tap_xmit(), ip_tunnel_xmit(), ip_md_tunnel_xmit(),
and ip_tunnel_get_dsfield()) for future follow-ups. This single patch is
not superseded by v8 and does not replace v8's net-next ip6erspan VLAN
TC/MTU feature changes or selftest (patches 4-5): it fixes both IPv4 and
IPv6 short-frame and stacked-VLAN/QinQ out-of-bounds reads together for
net and -stable without changing ip6_tnl_xmit()'s ABI, so v8 can rebase
on top of it (or adapt the IPv4 side if net-next merges first).

Fixes: 84e54fe0a5ea ("gre: introduce native tunnel support for ERSPAN")
Fixes: f551c91de262 ("net: erspan: introduce erspan v2 for ip_gre")
Fixes: 7ae29fd1be43 ("ip_tunnel: allow to inherit from VLAN encapsulated IP")
Fixes: b09ab9c92e50 ("ip6_tunnel: allow to inherit from VLAN encapsulated IP")
Fixes: 3f8a8447fd0b ("ip6_gre: use actual protocol to select xmit")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004145205.226974-1-littlesmilingcloud@gmail.com
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
---

Changes in v2:
- Move the Ethernet/VLAN ingress helper into include/net/ip_tunnels.h as
  ip_tunnel_eth_prepare() under #ifdef CONFIG_INET and remove
  <net/ip_tunnels.h> from include/net/erspan.h, fixing the CONFIG_INET=n
  build error in net/sched/act_tunnel_key.c reported by kernel test robot:
  https://lore.kernel.org/oe-kbuild-all/20261130185021.1198OdiG-lkp@intel.com/
- Extend ip_tunnel_eth_prepare() to gre_tap_xmit() and ARPHRD_ETHER
  ip6gre_tunnel_xmit() (and avoid VLAN walking for non-Ethernet ip6gre
  in ip6gre_tunnel_xmit()), closing short VLAN frame overreads in
  ip6gre_tunnel_xmit() / prepare_ip6gre_xmit_ipv4() / ip6gre_xmit_ipv6().
- Add ip_tunnel_hdr_ptr() (accepting linear headers between skb->head and
  skb_tail_pointer(skb) so pulled outer headers on WireGuard receive
  remain valid) and use it / skb_header_pointer() across
  ip_tunnel_get_dsfield(), ip_tunnel_xmit(), ip_md_tunnel_xmit(),
  tnl_update_pmtu(), erspan_fb_xmit(), and ip6_tnl_xmit()'s NBMA branch
  so unpulled or short inner IPv4/IPv6 headers (including CONFIG_IPV6=n
  builds) never read past skb->tail.
- Address the 802.1AD / erspan_get_vlan_tci() review comment:
  ip_tunnel_eth_prepare() and erspan_get_tos() accept eth_type_vlan() so
  inner IP headers behind any VLAN tag are pulled and checked safely,
  while erspan_get_vlan_tci() is documented to match ETH_P_8021Q only to
  preserve existing ERSPAN En/VLAN 802.1Q wire semantics.
- Fix reverse-xmas-tree local declaration ordering in tnl_update_pmtu(),
  ip6_tnl_xmit(), and erspan_build_header().
- Document the scope, applicability, and merge/supersession boundary with
  Anton Danilov's ip6_gre/erspan series, including net-next v8
  (<20261202123613.1708463-1-littlesmilingcloud@gmail.com>).
- Link to v1: https://lore.kernel.org/r/c06f54ca06d68861e2b56ffcd25b2cedac04476a.1795833342.git.rakukuip@gmail.com
 include/net/erspan.h     |  86 +++++++++++++++++---------
 include/net/ip_tunnels.h |  88 +++++++++++++++++++++++---
 net/ipv4/ip_gre.c        |  33 +++++-----
 net/ipv4/ip_tunnel.c     | 129 +++++++++++++++++++++++++++++++--------
 net/ipv6/ip6_gre.c       |  20 +++---
 net/ipv6/ip6_tunnel.c    |  42 +++++++++----
 6 files changed, 295 insertions(+), 103 deletions(-)

diff --git a/include/net/erspan.h b/include/net/erspan.h
index c6209e7b6c96..03df01c5dd42 100644
--- a/include/net/erspan.h
+++ b/include/net/erspan.h
@@ -60,7 +60,9 @@
 
 #include <linux/ip.h>
 #include <linux/ipv6.h>
+#include <linux/if_vlan.h>
 #include <linux/skbuff.h>
+#include <net/dsfield.h>
 #include <uapi/linux/erspan.h>
 
 #define ERSPAN_VERSION	0x1	/* ERSPAN type II */
@@ -170,35 +172,69 @@ static inline u8 tos_to_cos(u8 tos)
 	return cos;
 }
 
-static inline void erspan_build_header(struct sk_buff *skb,
-				u32 id, u32 index,
-				bool truncate, bool is_ipv4)
+static inline u8 erspan_get_tos(const struct sk_buff *skb)
+{
+	struct ipv6hdr _ip6h, *ip6h;
+	struct iphdr _iph, *iph;
+	__be16 proto;
+	int nhoff;
+
+	nhoff = skb_network_offset(skb);
+	if (nhoff < 0)
+		return 0;
+
+	proto = eth_type_vlan(skb->protocol) ?
+		__vlan_get_protocol(skb, skb->protocol, NULL) : skb->protocol;
+
+	switch (proto) {
+	case htons(ETH_P_IP):
+		iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);
+		return iph ? iph->tos : 0;
+	case htons(ETH_P_IPV6):
+		ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h), &_ip6h);
+		return ip6h ? ipv6_get_dsfield(ip6h) : 0;
+	default:
+		return 0;
+	}
+}
+
+/* Extract the 802.1Q C-tag TCI for ERSPAN En/VLAN header fields; other VLAN
+ * tags such as 802.1AD stay unpopulated here while inner IP headers behind any
+ * eth_type_vlan() tag are still validated and read safely.
+ */
+static inline bool erspan_get_vlan_tci(const struct sk_buff *skb,
+				       u16 *vlan_tci)
 {
-	struct ethhdr *eth = (struct ethhdr *)skb->data;
-	enum erspan_encap_type enc_type;
-	struct erspan_base_hdr *ershdr;
 	struct qtag_prefix {
 		__be16 eth_type;
 		__be16 tci;
-	} *qp;
+	} *qp, _qp;
+
+	qp = skb_header_pointer(skb, 2 * ETH_ALEN, sizeof(_qp), &_qp);
+	if (qp && qp->eth_type == htons(ETH_P_8021Q)) {
+		*vlan_tci = ntohs(qp->tci);
+		return true;
+	}
+
+	return false;
+}
+
+static inline void erspan_build_header(struct sk_buff *skb,
+				       u32 id, u32 index, bool truncate)
+{
+	enum erspan_encap_type enc_type = ERSPAN_ENCAP_NOVLAN;
+	struct erspan_base_hdr *ershdr;
 	u16 vlan_tci = 0;
-	u8 tos;
 	__be32 *idx;
+	u8 tos;
 
-	tos = is_ipv4 ? ip_hdr(skb)->tos :
-			(ipv6_hdr(skb)->priority << 4) +
-			(ipv6_hdr(skb)->flow_lbl[0] >> 4);
-
-	enc_type = ERSPAN_ENCAP_NOVLAN;
+	tos = erspan_get_tos(skb);
 
 	/* If mirrored packet has vlan tag, extract tci and
 	 * preserve vlan header in the mirrored frame.
 	 */
-	if (eth->h_proto == htons(ETH_P_8021Q)) {
-		qp = (struct qtag_prefix *)(skb->data + 2 * ETH_ALEN);
-		vlan_tci = ntohs(qp->tci);
+	if (erspan_get_vlan_tci(skb, &vlan_tci))
 		enc_type = ERSPAN_ENCAP_INFRAME;
-	}
 
 	skb_push(skb, sizeof(*ershdr) + ERSPAN_V1_MDSIZE);
 	ershdr = (struct erspan_base_hdr *)skb->data;
@@ -266,32 +302,22 @@ static inline u8 erspan_detect_bso(struct sk_buff *skb)
 
 static inline void erspan_build_header_v2(struct sk_buff *skb,
 					  u32 id, u8 direction, u16 hwid,
-					  bool truncate, bool is_ipv4)
+					  bool truncate)
 {
-	struct ethhdr *eth = (struct ethhdr *)skb->data;
 	struct erspan_base_hdr *ershdr;
 	struct erspan_md2 *md2;
-	struct qtag_prefix {
-		__be16 eth_type;
-		__be16 tci;
-	} *qp;
 	u16 vlan_tci = 0;
 	u8 gra = 0; /* 100 usec */
 	u8 bso = 0; /* Bad/Short/Oversized */
 	u8 sgt = 0;
 	u8 tos;
 
-	tos = is_ipv4 ? ip_hdr(skb)->tos :
-			(ipv6_hdr(skb)->priority << 4) +
-			(ipv6_hdr(skb)->flow_lbl[0] >> 4);
+	tos = erspan_get_tos(skb);
 
 	/* Unlike v1, v2 does not have En field,
 	 * so only extract vlan tci field.
 	 */
-	if (eth->h_proto == htons(ETH_P_8021Q)) {
-		qp = (struct qtag_prefix *)(skb->data + 2 * ETH_ALEN);
-		vlan_tci = ntohs(qp->tci);
-	}
+	erspan_get_vlan_tci(skb, &vlan_tci);
 
 	bso = erspan_detect_bso(skb);
 	skb_push(skb, sizeof(*ershdr) + ERSPAN_V2_MDSIZE);
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 5cccf4c0e691..6c8a5b871ab3 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -525,6 +525,44 @@ skb_vlan_inet_prepare(struct sk_buff *skb, bool inner_proto_inherit)
 	return SKB_NOT_DROPPED_YET;
 }
 
+static inline bool ip_tunnel_eth_prepare(struct sk_buff *skb)
+{
+	__be16 type = skb->protocol;
+	int maclen = ETH_HLEN;
+	int nhlen = 0;
+
+	if (!pskb_may_pull(skb, ETH_HLEN))
+		return false;
+
+	skb_reset_mac_header(skb);
+
+	if (eth_type_vlan(type)) {
+		skb->mac_len = 0;
+		type = __vlan_get_protocol(skb, type, &maclen);
+		if (!type)
+			return false;
+
+		switch (type) {
+#if IS_ENABLED(CONFIG_IPV6)
+		case htons(ETH_P_IPV6):
+			nhlen = sizeof(struct ipv6hdr);
+			break;
+#endif
+		case htons(ETH_P_IP):
+			nhlen = sizeof(struct iphdr);
+			break;
+		}
+
+		if (!pskb_may_pull(skb, maclen + nhlen))
+			return false;
+
+		skb_set_network_header(skb, maclen);
+		return true;
+	}
+
+	return pskb_inet_may_pull(skb);
+}
+
 static inline int ip_encap_hlen(struct ip_tunnel_encap *e)
 {
 	const struct ip_tunnel_encap_ops *ops;
@@ -567,18 +605,54 @@ static inline int ip_tunnel_encap(struct sk_buff *skb,
 	return ret;
 }
 
+static inline __be16 ip_tunnel_payload_protocol(const struct sk_buff *skb,
+						const struct net_device *dev)
+{
+	int mac_off = (dev && dev->type == ARPHRD_ETHER &&
+		       skb_mac_header_was_set(skb)) ?
+		      max(skb_mac_offset(skb), 0) : 0;
+
+	return vlan_get_protocol_offset_inline(skb, skb->protocol,
+					       mac_off, NULL);
+}
+
+static inline const void *ip_tunnel_hdr_ptr(const struct sk_buff *skb,
+					    const void *hdr, size_t len,
+					    void *buf)
+{
+	const unsigned char *end = skb_tail_pointer(skb);
+	const unsigned char *p = hdr;
+
+	if (likely(p >= skb->head && p <= end && (size_t)(end - p) >= len))
+		return p;
+
+	if (p >= skb->data && p <= end)
+		return skb_header_pointer(skb, p - skb->data, len, buf);
+
+	return NULL;
+}
+
 /* Extract dsfield from inner protocol */
 static inline u8 ip_tunnel_get_dsfield(const struct iphdr *iph,
 				       const struct sk_buff *skb)
 {
-	__be16 payload_protocol = skb_protocol(skb, true);
+	__be16 payload_protocol = ip_tunnel_payload_protocol(skb, skb->dev);
 
-	if (payload_protocol == htons(ETH_P_IP))
-		return iph->tos;
-	else if (payload_protocol == htons(ETH_P_IPV6))
-		return ipv6_get_dsfield((const struct ipv6hdr *)iph);
-	else
-		return 0;
+	if (payload_protocol == htons(ETH_P_IP)) {
+		const struct iphdr *p;
+		struct iphdr _iph;
+
+		p = ip_tunnel_hdr_ptr(skb, iph, sizeof(_iph), &_iph);
+		return p ? p->tos : 0;
+	} else if (payload_protocol == htons(ETH_P_IPV6)) {
+		const struct ipv6hdr *p;
+		struct ipv6hdr _ip6h;
+
+		p = ip_tunnel_hdr_ptr(skb, iph, sizeof(_ip6h), &_ip6h);
+		return p ? ipv6_get_dsfield(p) : 0;
+	}
+
+	return 0;
 }
 
 static inline __be32 ip_tunnel_get_flowlabel(const struct iphdr *iph,
diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index 5485586fa0e6..bf5ad9edea06 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -111,9 +111,6 @@ static struct rtnl_link_ops ipgre_link_ops __read_mostly;
 static const struct header_ops ipgre_header_ops;
 
 static int ipgre_tunnel_init(struct net_device *dev);
-static void erspan_build_header(struct sk_buff *skb,
-				u32 id, u32 index,
-				bool truncate, bool is_ipv4);
 
 static unsigned int ipgre_net_id __read_mostly;
 static unsigned int gre_tap_net_id __read_mostly;
@@ -579,31 +576,37 @@ static void erspan_fb_xmit(struct sk_buff *skb, struct net_device *dev)
 	}
 
 	nhoff = skb_network_offset(skb);
-	if (skb->protocol == htons(ETH_P_IP) &&
-	    (ntohs(ip_hdr(skb)->tot_len) > skb->len - nhoff))
-		truncate = true;
+	if (nhoff >= 0 && skb->protocol == htons(ETH_P_IP)) {
+		struct iphdr _iph, *iph;
+
+		iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);
+		if (iph && ntohs(iph->tot_len) > skb->len - nhoff)
+			truncate = true;
+	}
 
-	if (skb->protocol == htons(ETH_P_IPV6)) {
+	if (nhoff >= 0 && skb->protocol == htons(ETH_P_IPV6)) {
+		struct ipv6hdr _ip6h, *ip6h;
 		int thoff;
 
 		if (skb_transport_header_was_set(skb))
 			thoff = skb_transport_offset(skb);
 		else
 			thoff = nhoff + sizeof(struct ipv6hdr);
-		if (ntohs(ipv6_hdr(skb)->payload_len) > skb->len - thoff)
+		ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h), &_ip6h);
+		if (ip6h && ntohs(ip6h->payload_len) > skb->len - thoff)
 			truncate = true;
 	}
 
 	if (version == 1) {
 		erspan_build_header(skb, ntohl(tunnel_id_to_key32(key->tun_id)),
-				    ntohl(md->u.index), truncate, true);
+				    ntohl(md->u.index), truncate);
 		proto = htons(ETH_P_ERSPAN);
 	} else if (version == 2) {
 		erspan_build_header_v2(skb,
 				       ntohl(tunnel_id_to_key32(key->tun_id)),
 				       md->u.md2.dir,
 				       get_hwid(&md->u.md2),
-				       truncate, true);
+				       truncate);
 		proto = htons(ETH_P_ERSPAN2);
 	} else {
 		goto err_free_skb;
@@ -708,7 +711,7 @@ static netdev_tx_t erspan_xmit(struct sk_buff *skb,
 	bool truncate = false;
 	__be16 proto;
 
-	if (!pskb_inet_may_pull(skb))
+	if (!ip_tunnel_eth_prepare(skb))
 		goto free_skb;
 
 	if (tunnel->collect_md) {
@@ -736,13 +739,11 @@ static netdev_tx_t erspan_xmit(struct sk_buff *skb,
 		__clear_bit(IP_TUNNEL_SEQ_BIT, flags);
 	} else if (tunnel->erspan_ver == 1) {
 		erspan_build_header(skb, ntohl(tunnel->parms.o_key),
-				    tunnel->index,
-				    truncate, true);
+				    tunnel->index, truncate);
 		proto = htons(ETH_P_ERSPAN);
 	} else if (tunnel->erspan_ver == 2) {
 		erspan_build_header_v2(skb, ntohl(tunnel->parms.o_key),
-				       tunnel->dir, tunnel->hwid,
-				       truncate, true);
+				       tunnel->dir, tunnel->hwid, truncate);
 		proto = htons(ETH_P_ERSPAN2);
 	} else {
 		goto free_skb;
@@ -764,7 +765,7 @@ static netdev_tx_t gre_tap_xmit(struct sk_buff *skb,
 	struct ip_tunnel *tunnel = netdev_priv(dev);
 	IP_TUNNEL_DECLARE_FLAGS(flags);
 
-	if (!pskb_inet_may_pull(skb))
+	if (!ip_tunnel_eth_prepare(skb))
 		goto free_skb;
 
 	if (tunnel->collect_md) {
diff --git a/net/ipv4/ip_tunnel.c b/net/ipv4/ip_tunnel.c
index 1052af6245df..47e37d6972e5 100644
--- a/net/ipv4/ip_tunnel.c
+++ b/net/ipv4/ip_tunnel.c
@@ -537,8 +537,12 @@ static int tnl_update_pmtu(struct net_device *dev, struct sk_buff *skb,
 		skb_dst_update_pmtu_no_confirm(skb, mtu);
 
 	if (skb->protocol == htons(ETH_P_IP)) {
-		if (!skb_is_gso(skb) &&
-		    (inner_iph->frag_off & htons(IP_DF)) &&
+		const struct iphdr *iph4;
+		struct iphdr _iph;
+
+		iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph), &_iph);
+		if (!skb_is_gso(skb) && iph4 &&
+		    (iph4->frag_off & htons(IP_DF)) &&
 		    mtu < pkt_size) {
 			icmp_ndo_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(mtu));
 			return -E2BIG;
@@ -595,10 +599,21 @@ void ip_md_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 	inner_iph = (const struct iphdr *)skb_inner_network_header(skb);
 	tos = key->tos;
 	if (tos == 1) {
-		if (skb->protocol == htons(ETH_P_IP))
-			tos = inner_iph->tos;
-		else if (skb->protocol == htons(ETH_P_IPV6))
-			tos = ipv6_get_dsfield((const struct ipv6hdr *)inner_iph);
+		if (skb->protocol == htons(ETH_P_IP)) {
+			const struct iphdr *iph4;
+			struct iphdr _iph;
+
+			iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph),
+						 &_iph);
+			tos = iph4 ? iph4->tos : 0;
+		} else if (skb->protocol == htons(ETH_P_IPV6)) {
+			const struct ipv6hdr *ip6h;
+			struct ipv6hdr _ip6h;
+
+			ip6h = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_ip6h),
+						 &_ip6h);
+			tos = ip6h ? ipv6_get_dsfield(ip6h) : 0;
+		}
 	}
 	ip_tunnel_init_flow(&fl4, proto, key->u.ipv4.dst, key->u.ipv4.src,
 			    tunnel_id_to_key32(key->tun_id),
@@ -642,12 +657,23 @@ void ip_md_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 	tos = ip_tunnel_ecn_encap(tos, inner_iph, skb);
 	ttl = key->ttl;
 	if (ttl == 0) {
-		if (skb->protocol == htons(ETH_P_IP))
-			ttl = inner_iph->ttl;
-		else if (skb->protocol == htons(ETH_P_IPV6))
-			ttl = ((const struct ipv6hdr *)inner_iph)->hop_limit;
-		else
+		if (skb->protocol == htons(ETH_P_IP)) {
+			const struct iphdr *iph4;
+			struct iphdr _iph;
+
+			iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph),
+						 &_iph);
+			ttl = iph4 ? iph4->ttl : ip4_dst_hoplimit(&rt->dst);
+		} else if (skb->protocol == htons(ETH_P_IPV6)) {
+			const struct ipv6hdr *ip6h;
+			struct ipv6hdr _ip6h;
+
+			ip6h = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_ip6h),
+						 &_ip6h);
+			ttl = ip6h ? ip6h->hop_limit : ip4_dst_hoplimit(&rt->dst);
+		} else {
 			ttl = ip4_dst_hoplimit(&rt->dst);
+		}
 	}
 
 	headroom += LL_RESERVED_SPACE(rt->dst.dev) + rt->dst.header_len;
@@ -691,7 +717,7 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 
 	inner_iph = (const struct iphdr *)skb_inner_network_header(skb);
 	connected = (tunnel->parms.iph.daddr != 0);
-	payload_protocol = skb_protocol(skb, true);
+	payload_protocol = ip_tunnel_payload_protocol(skb, dev);
 
 	memset(&(IPCB(skb)->opt), 0, sizeof(IPCB(skb)->opt));
 
@@ -712,18 +738,35 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 			md = true;
 			connected = true;
 		} else if (payload_protocol == htons(ETH_P_IP)) {
+			const struct iphdr *iph4;
+			struct iphdr _iph;
+
+			iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph),
+						 &_iph);
+			if (!iph4)
+				goto tx_error;
+
 			rt = skb_rtable(skb);
-			dst = rt_nexthop(rt, inner_iph->daddr);
+			dst = rt_nexthop(rt, iph4->daddr);
 		}
 #if IS_ENABLED(CONFIG_IPV6)
 		else if (payload_protocol == htons(ETH_P_IPV6)) {
 			const struct in6_addr *addr6;
+			struct ipv6hdr _ip6h, *ip6h;
 			struct neighbour *neigh;
 			bool do_tx_error_icmp;
-			int addr_type;
+			int nhoff, addr_type;
+
+			nhoff = skb_network_offset(skb);
+			if (nhoff < 0)
+				goto tx_error;
+
+			ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h),
+						  &_ip6h);
+			if (!ip6h)
+				goto tx_error;
 
-			neigh = dst_neigh_lookup(skb_dst(skb),
-						 &ipv6_hdr(skb)->daddr);
+			neigh = dst_neigh_lookup(skb_dst(skb), &ip6h->daddr);
 			if (!neigh)
 				goto tx_error;
 
@@ -731,7 +774,7 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 			addr_type = ipv6_addr_type(addr6);
 
 			if (addr_type == IPV6_ADDR_ANY) {
-				addr6 = &ipv6_hdr(skb)->daddr;
+				addr6 = &ip6h->daddr;
 				addr_type = ipv6_addr_type(addr6);
 			}
 
@@ -759,11 +802,25 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 	if (tos & 0x1) {
 		tos &= ~0x1;
 		if (payload_protocol == htons(ETH_P_IP)) {
-			tos = inner_iph->tos;
-			connected = false;
+			const struct iphdr *iph4;
+			struct iphdr _iph;
+
+			iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph),
+						 &_iph);
+			if (iph4) {
+				tos = iph4->tos;
+				connected = false;
+			}
 		} else if (payload_protocol == htons(ETH_P_IPV6)) {
-			tos = ipv6_get_dsfield((const struct ipv6hdr *)inner_iph);
-			connected = false;
+			const struct ipv6hdr *ip6h;
+			struct ipv6hdr _ip6h;
+
+			ip6h = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_ip6h),
+						 &_ip6h);
+			if (ip6h) {
+				tos = ipv6_get_dsfield(ip6h);
+				connected = false;
+			}
 		}
 	}
 
@@ -807,8 +864,14 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 		goto tx_error;
 	}
 
-	if (payload_protocol == htons(ETH_P_IP) && !tunnel->ignore_df)
-		df |= (inner_iph->frag_off & htons(IP_DF));
+	if (payload_protocol == htons(ETH_P_IP) && !tunnel->ignore_df) {
+		const struct iphdr *iph4;
+		struct iphdr _iph;
+
+		iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph), &_iph);
+		if (iph4)
+			df |= (iph4->frag_off & htons(IP_DF));
+	}
 
 	if (tnl_update_pmtu(dev, skb, rt, df, inner_iph, 0, 0, false)) {
 		ip_rt_put(rt);
@@ -829,11 +892,23 @@ void ip_tunnel_xmit(struct sk_buff *skb, struct net_device *dev,
 
 	tos = ip_tunnel_ecn_encap(tos, inner_iph, skb);
 	if (ttl == 0) {
-		if (payload_protocol == htons(ETH_P_IP))
-			ttl = inner_iph->ttl;
+		if (payload_protocol == htons(ETH_P_IP)) {
+			const struct iphdr *iph4;
+			struct iphdr _iph;
+
+			iph4 = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_iph),
+						 &_iph);
+			ttl = iph4 ? iph4->ttl : ip4_dst_hoplimit(&rt->dst);
+		}
 #if IS_ENABLED(CONFIG_IPV6)
-		else if (payload_protocol == htons(ETH_P_IPV6))
-			ttl = ((const struct ipv6hdr *)inner_iph)->hop_limit;
+		else if (payload_protocol == htons(ETH_P_IPV6)) {
+			const struct ipv6hdr *ip6h;
+			struct ipv6hdr _ip6h;
+
+			ip6h = ip_tunnel_hdr_ptr(skb, inner_iph, sizeof(_ip6h),
+						 &_ip6h);
+			ttl = ip6h ? ip6h->hop_limit : ip4_dst_hoplimit(&rt->dst);
+		}
 #endif
 		else
 			ttl = ip4_dst_hoplimit(&rt->dst);
diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index b5d6ed8f0c36..bec826cb5d49 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -885,7 +885,8 @@ static netdev_tx_t ip6gre_tunnel_xmit(struct sk_buff *skb,
 	__be16 payload_protocol;
 	int ret;
 
-	if (!pskb_inet_may_pull(skb))
+	if (dev->type == ARPHRD_ETHER ? !ip_tunnel_eth_prepare(skb) :
+					!pskb_inet_may_pull(skb))
 		goto tx_err;
 
 	if (!ip6_tnl_xmit_ctl(t, &t->parms.laddr, &t->parms.raddr))
@@ -894,7 +895,9 @@ static netdev_tx_t ip6gre_tunnel_xmit(struct sk_buff *skb,
 	if (t->parms.collect_md)
 		tun_info = skb_tunnel_info_txcheck(skb);
 
-	payload_protocol = skb_protocol(skb, true);
+	payload_protocol = dev->type == ARPHRD_ETHER ?
+			   ip_tunnel_payload_protocol(skb, dev) :
+			   skb->protocol;
 	switch (payload_protocol) {
 	case htons(ETH_P_IP):
 		ret = ip6gre_xmit_ipv4(skb, dev);
@@ -935,7 +938,7 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 	__u32 mtu;
 	int nhoff;
 
-	if (!pskb_inet_may_pull(skb))
+	if (!ip_tunnel_eth_prepare(skb))
 		goto tx_err;
 
 	if (!ip6_tnl_xmit_ctl(t, &t->parms.laddr, &t->parms.raddr))
@@ -1004,15 +1007,14 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 		if (md->version == 1) {
 			erspan_build_header(skb,
 					    ntohl(tun_id),
-					    ntohl(md->u.index), truncate,
-					    false);
+					    ntohl(md->u.index), truncate);
 			proto = htons(ETH_P_ERSPAN);
 		} else if (md->version == 2) {
 			erspan_build_header_v2(skb,
 					       ntohl(tun_id),
 					       md->u.md2.dir,
 					       get_hwid(&md->u.md2),
-					       truncate, false);
+					       truncate);
 			proto = htons(ETH_P_ERSPAN2);
 		} else {
 			goto tx_err;
@@ -1038,14 +1040,12 @@ static netdev_tx_t ip6erspan_tunnel_xmit(struct sk_buff *skb,
 
 		if (t->parms.erspan_ver == 1) {
 			erspan_build_header(skb, ntohl(t->parms.o_key),
-					    t->parms.index,
-					    truncate, false);
+					    t->parms.index, truncate);
 			proto = htons(ETH_P_ERSPAN);
 		} else if (t->parms.erspan_ver == 2) {
 			erspan_build_header_v2(skb, ntohl(t->parms.o_key),
 					       t->parms.dir,
-					       t->parms.hwid,
-					       truncate, false);
+					       t->parms.hwid, truncate);
 			proto = htons(ETH_P_ERSPAN2);
 		} else {
 			goto tx_err;
diff --git a/net/ipv6/ip6_tunnel.c b/net/ipv6/ip6_tunnel.c
index 64a184bca467..017e48cd348f 100644
--- a/net/ipv6/ip6_tunnel.c
+++ b/net/ipv6/ip6_tunnel.c
@@ -1116,7 +1116,7 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 	u8 hop_limit;
 	int err = -1;
 
-	payload_protocol = skb_protocol(skb, true);
+	payload_protocol = ip_tunnel_payload_protocol(skb, dev);
 
 	if (t->parms.collect_md) {
 		hop_limit = skb_tunnel_info(skb)->key.ttl;
@@ -1128,15 +1128,21 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 	/* NBMA tunnel */
 	if (ipv6_addr_any(&t->parms.raddr)) {
 		if (payload_protocol == htons(ETH_P_IPV6)) {
-			struct in6_addr *addr6;
+			struct ipv6hdr _ip6h, *ip6h;
 			struct neighbour *neigh;
-			int addr_type;
+			struct in6_addr *addr6;
+			int nhoff, addr_type;
 
-			if (!skb_dst(skb))
+			nhoff = skb_network_offset(skb);
+			if (nhoff < 0 || !skb_dst(skb))
 				goto tx_err_link_failure;
 
-			neigh = dst_neigh_lookup(skb_dst(skb),
-						 &ipv6_hdr(skb)->daddr);
+			ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h),
+						  &_ip6h);
+			if (!ip6h)
+				goto tx_err_link_failure;
+
+			neigh = dst_neigh_lookup(skb_dst(skb), &ip6h->daddr);
 			if (!neigh)
 				goto tx_err_link_failure;
 
@@ -1144,7 +1150,7 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 			addr_type = ipv6_addr_type(addr6);
 
 			if (addr_type == IPV6_ADDR_ANY)
-				addr6 = &ipv6_hdr(skb)->daddr;
+				addr6 = &ip6h->daddr;
 
 			memcpy(&fl6->daddr, addr6, sizeof(fl6->daddr));
 			neigh_release(neigh);
@@ -1249,12 +1255,22 @@ int ip6_tnl_xmit(struct sk_buff *skb, struct net_device *dev, __u8 dsfield,
 	skb_dst_set(skb, dst);
 
 	if (hop_limit == 0) {
-		if (payload_protocol == htons(ETH_P_IP))
-			hop_limit = ip_hdr(skb)->ttl;
-		else if (payload_protocol == htons(ETH_P_IPV6))
-			hop_limit = ipv6_hdr(skb)->hop_limit;
-		else
-			hop_limit = ip6_dst_hoplimit(dst);
+		int nhoff = skb_network_offset(skb);
+
+		hop_limit = ip6_dst_hoplimit(dst);
+		if (nhoff >= 0 && payload_protocol == htons(ETH_P_IP)) {
+			struct iphdr _iph, *iph;
+
+			iph = skb_header_pointer(skb, nhoff, sizeof(_iph), &_iph);
+			if (iph)
+				hop_limit = iph->ttl;
+		} else if (nhoff >= 0 && payload_protocol == htons(ETH_P_IPV6)) {
+			struct ipv6hdr _ip6h, *ip6h;
+
+			ip6h = skb_header_pointer(skb, nhoff, sizeof(_ip6h), &_ip6h);
+			if (ip6h)
+				hop_limit = ip6h->hop_limit;
+		}
 	}
 
 	/* Calculate max headroom for all the headers and adjust
-- 
2.43.0

