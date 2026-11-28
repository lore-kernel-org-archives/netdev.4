Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884726;
	b=NYOnNNZLZg/skc0fTvds3D9oJwJBnuM0o1/RwWpGLA2G6WqDQ/mpAajcZsRshRsONV4B
	 n+Tfil2ZL0cATJCFZL9YUIgQiO+nPnLHC6EWXOT4YQqX6GtmWiX0akZHahIcik1ZIr72k
	 ABY2jD2EcHKife3zOdiPnC/tMCw10017eM4wRqqQQOJs4vzyPshiccecdR8FgavKUNX3/
	 77mZ9Hg12nlV4Nq4dC/BV5an1TRs2PW64sPtE6oaOy8+nY2v8hwFesEwpMXy2VouenJJA
	 0uBQIvsZ7DUg4hNYYIX5YuQigLaTVo27tZ3WEQaEeLmJRYSiMOVJKGUZrc6xEXUpAKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V56w7wMavbydLwToobqRbdRknwC+tiNiRclQamsepb0=;
	b=Ak4tnDDcFJZoZnA+Yfw4FWOUnSr8aApRKYS13+eU93uIYiRFrTg3ux2FgxteuQHPK931
	 KBRuGDmyUEYBbBk+V420CdQ2p0V68jfaQMtK2tebuDLBfjp5lELXWxZDNTD59HNSend4/
	 SJ/uZHkJexxu0aPLCT9+niufos3J4aH86zMMPRdM16SirUDZT22iCrw0PFr+WcrnsW0h+
	 tCNIQdgU1vBVUFSwN6UM/2qf1XrZMh/aLGy5iXBRDLD0EOCM2d0Juo1EmStiks76LzR26
	 02RHiWCaFVVq3oIyLVXmspBFjlWxvy9uv3oIQaM4H6iOPSJns9iO30R4jPP+23vkojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sh0tZ5+T;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F483606A335
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 16:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F483606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sh0tZ5+T
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c40e30c26a4so1791653066b.0
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 08:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884725; x=1796489525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V56w7wMavbydLwToobqRbdRknwC+tiNiRclQamsepb0=;
        b=sh0tZ5+TuxHJHbm7BXCSs6h3bgEj1kKGYSz8Y7J6QW5Y3lcAiFBYtZxGESrlIzKJ1T
         9MIafGTnK/YoSGgqA28kqWvBrNCDK4ZTzF9cLmPWvkTs4CT8aS3YJJuE7nMLUMUHkvme
         dgkbAy/Avl44czUVqraOWWfGy/P4kGPntrriWaFL6ULPeK/a0DS0Q9qwKWJJp13eynco
         FfiI2aAOM4Nqea1gKYqctpfOLjTN5UkNixPtvpV0u6MM9UmtMCJ25JmsUCHcJTcW2FHv
         ajJM68WPDqWbthI2hV+e/m0PHoPUX+R7BmqdrkSdac9hhL9VmyhjPT6oJAfziLOfkoQh
         0R3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884725; x=1796489525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V56w7wMavbydLwToobqRbdRknwC+tiNiRclQamsepb0=;
        b=t0RcvDyklcvSZLllpDI1pQtmeCzr8f1yIc7UdRP1BEjsarQXLtzjLvsLedO1eDJ6Wn
         3ybD2cxK0fRn9RH2/hXvdmoTjGteHWoib8Qv5N8iy/qGi+idOU4IIKRyLWQ0+V9kaVka
         FeJHvhSmzWZP4GiZr9SfZmQmtcOHLccLhxY5c0uSl+0qdrDjmaEsBY5qo8YtwKdI53Cd
         jiuBTyQ5+s9R7SJkExaL6XUtp5MLafQPNosTLjh74R9a5a+63tIVoAQ3Hw2zr6Z+pZT6
         D0DO8jjtnBRY+8QHSbvPydRDEGW4OZmdl04kU9dg2wlIVx8QpS65k9hUSnCCJMUjPuJw
         5f7Q==
X-Forwarded-Encrypted: i=1; AL+hErF4ardQxi+GcMx+WkMu1NQg2iEmiPO7bfbFLGhZc2Y7JINlHBkiTPL2n+WYsXyjuPnXeAa9mpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pgwxCkShp8bjlvDSLqRl4Aya6pqa/badCmyPNGFEVPcK9JScq
	bFr4YKDKmKBXMrlk/sq1CGFfHWAojmjJFuT+8gM1yYUnCUAi7Mt31aVZwchDCy3sDQ==
X-Gm-Gg: AZFdTZdFIB0m/5dlioQKRCUs16aAtzs6ndzsTJQm7k06NF3Cz1Uy2QMw/7BSdAS8ZP8
	Zv+6fMSdGP41F81+ln1alJQf1cGgyg61dv6yYSLjXYKrSIFkzH4amScuPxWtwA9qx2Zc5XYTqVz
	WHuHBmg8dM9dYZ+ALn+awHz1mYgZdd01tcg2mrxHfNLNGCIHFHBWwX4WOutwlgptc7mKBppWxl8
	AzNPPFM2QQ5BrXrknCuyG/C7t5SQVxjMSYzOvZ3aWphGqH8o4grQJyngI6j2lm8BRc+mkxqHPhS
	JUs+RUWgv8DaRVT4qaFdD1Yy/JT1/8K1C/qD1K59H5aGmvKqNNW3ZoQ9R2rxKw7C3oEcJFnIpXR
	sVRchcEZVeyJk9pPfsMfkVf0h46hptC0N8bplsC9rwUbZxJkzPOSX77AEdym4oOM/pK7DD2xT8y
	uv5vRwXnIM4UGfkCJwA49B9vPWMhRFV6X7yBQeZvxHPJxHNbfqclEYBGsqu0pZ7SmamCedwN3l6
	LVnZdSfySa3R8b3uQsQ3dj2MmaDztnYb/7CBcLBHEv2B0CUKkY7ZGkyrsDRK3oGeE8gKGoP2rpU
	nZ6LTrB7qZl0kn/1Q0QabxckL1Z2ZEF36chI7kfcmvtiTmgqnrE3Vg5y9YXUeeNL9e3sBgHcasO
	Ybtr0jaXzUbooDjHF9U3uNZMU+pWK2uyTf66NuZ19LsZovOdExVFqJRPcvn9NNtt99Qi3dgB2pe
	3WpF1fpvYAIO8sneRW8T9wJNczd3Amk8+2mrxUiUy3zvilJpDii5gSP9kfio7OxTBJiXek8r3tN
	IX4bGlJmzfkzkX/6pZJxB0ywpZYgil5ryj/RARvV/zHhtFN0sV9FAL9z+qcnIJVHWDSAhlRF7YE
	oqh028awpdgfJA==
X-Received: by 2002:a17:907:c0a:b0:c51:5589:31dd with SMTP id a640c23a62f3a-c5155898474mr2079891366b.22.1795884724884;
        Sat, 28 Nov 2026 08:52:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954627766b.36.2026.11.28.08.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:52:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/6] net: dsa: tag_sja1105, tag_vsc73xx_8021q: read the bridge once in xmit
Date: Sat, 28 Nov 2026 17:52:01 +0100
Message-ID: <20261128165206.3248835-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128165206.3248835-1-julius@bairaktaris.de>
References: <20261128165206.3248835-1-julius@bairaktaris.de>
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

A frame received on a port that offloads a bridge carries
offload_fwd_mark (dsa_default_offload_fwd_mark()). A tc mirred redirect
or mirror, or an nft netdev fwd or dup, from that port to a standalone
port of the same switch keeps the mark, and vsc73xx_xmit() and
sja1105_imprecise_xmit() then look up the bridge of the standalone port:
dsa_port_bridge_dev_get() returns NULL and br_vlan_enabled() dereferences
it, in softirq, for every such frame. The same happens when a port leaves
its bridge while a frame that the bridge marked is still queued for it.
Both taggers also read dp->bridge twice, once for the device and once
for the number.

Read dp->bridge once. When the port is not in a bridge, it is a
standalone port, so send the frame in its standalone VLAN, to the port
alone, with the PCP of its TX queue, as for a frame without
offload_fwd_mark.

Both drivers are fixed in one commit because they share the mechanism.

Found by an LLM review (Claude), and reproduced in QEMU with dsa_loop.

Fixes: b6ad86e6ad6c ("net: dsa: sja1105: add bridge TX data plane offload based on tag_8021q")
Fixes: 6c87e1a47928 ("net: dsa: vsc73xx: introduce tag 8021q for vsc73xx")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 net/dsa/tag_sja1105.c       | 21 ++++++++++++++-------
 net/dsa/tag_vsc73xx_8021q.c | 14 +++++++++-----
 2 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/net/dsa/tag_sja1105.c b/net/dsa/tag_sja1105.c
index bfe1f746f55..6c267a2a232 100644
--- a/net/dsa/tag_sja1105.c
+++ b/net/dsa/tag_sja1105.c
@@ -209,27 +209,34 @@ static u16 sja1105_xmit_tpid(struct dsa_port *dp)
 }
 
 static struct sk_buff *sja1105_imprecise_xmit(struct sk_buff *skb,
-					      struct net_device *netdev)
+					      struct net_device *netdev, u8 pcp)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
-	unsigned int bridge_num = dsa_port_bridge_num_get(dp);
-	struct net_device *br = dsa_port_bridge_dev_get(dp);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 tx_vid;
 
+	/* The bridge marked the frame, then the port left it: the port is
+	 * standalone now, send the frame to it alone.
+	 */
+	if (unlikely(!bridge))
+		return dsa_8021q_xmit(skb, netdev, sja1105_xmit_tpid(dp),
+				      (pcp << VLAN_PRIO_SHIFT) |
+				      dsa_tag_8021q_standalone_vid(dp));
+
 	/* If the port is under a VLAN-aware bridge, just slide the
 	 * VLAN-tagged packet into the FDB and hope for the best.
 	 * This works because we support a single VLAN-aware bridge
 	 * across the entire dst, and its VLANs cannot be shared with
 	 * any standalone port.
 	 */
-	if (br_vlan_enabled(br))
+	if (br_vlan_enabled(bridge->dev))
 		return skb;
 
 	/* If the port is under a VLAN-unaware bridge, use an imprecise
 	 * TX VLAN that targets the bridge's entire broadcast domain,
 	 * instead of just the specific port.
 	 */
-	tx_vid = dsa_tag_8021q_bridge_vid(bridge_num);
+	tx_vid = dsa_tag_8021q_bridge_vid(bridge->num);
 
 	return dsa_8021q_xmit(skb, netdev, sja1105_xmit_tpid(dp), tx_vid);
 }
@@ -273,7 +280,7 @@ static struct sk_buff *sja1105_xmit(struct sk_buff *skb,
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
 
 	if (skb->offload_fwd_mark)
-		return sja1105_imprecise_xmit(skb, netdev);
+		return sja1105_imprecise_xmit(skb, netdev, pcp);
 
 	/* Transmitting management traffic does not rely upon switch tagging,
 	 * but instead SPI-installed management routes. Part 2 of this
@@ -304,7 +311,7 @@ static struct sk_buff *sja1110_xmit(struct sk_buff *skb,
 	int trailer_pos;
 
 	if (skb->offload_fwd_mark)
-		return sja1105_imprecise_xmit(skb, netdev);
+		return sja1105_imprecise_xmit(skb, netdev, pcp);
 
 	/* Transmitting control packets is done using in-band control
 	 * extensions, while data packets are transmitted using
diff --git a/net/dsa/tag_vsc73xx_8021q.c b/net/dsa/tag_vsc73xx_8021q.c
index f4736a1a7a0..d65e5ddaa8c 100644
--- a/net/dsa/tag_vsc73xx_8021q.c
+++ b/net/dsa/tag_vsc73xx_8021q.c
@@ -17,13 +17,17 @@ vsc73xx_xmit(struct sk_buff *skb, struct net_device *netdev)
 	u8 pcp;
 
 	if (skb->offload_fwd_mark) {
-		unsigned int bridge_num = dsa_port_bridge_num_get(dp);
-		struct net_device *br = dsa_port_bridge_dev_get(dp);
+		const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 
-		if (br_vlan_enabled(br))
-			return skb;
+		/* The port may have left the bridge since the bridge marked
+		 * the frame: then it goes to the port alone.
+		 */
+		if (bridge) {
+			if (br_vlan_enabled(bridge->dev))
+				return skb;
 
-		tx_vid = dsa_tag_8021q_bridge_vid(bridge_num);
+			tx_vid = dsa_tag_8021q_bridge_vid(bridge->num);
+		}
 	}
 
 	pcp = netdev_txq_to_tc(netdev, queue_mapping);
-- 
2.53.0

