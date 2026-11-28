Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795872908;
	b=AXZjyQeC/wOjH4t4Z1qL+H2fyLsjRuKDQwQYahwzT24ev0MZvVP8P05AqMM//uEWMS6p
	 CR6NwlnCpawn38aKnKM73QJplSc52795deCMuLVaDsx6MFW6Ugi1JTGks/Q0vZTjeohkS
	 KF/xnpHwhz7K5q3G4vRsmgcEhB+6+AQsfZerkQfo3N3ixUO/MfTQ2CouoVbTCYeJjWGcb
	 RdvS5a11WyeDx4J4jHPdVio2ujBI2JQxrKQaJAuxzf8mBLiGg3NrIwpxT4iiHWljfnb0s
	 KpDDFgOIkv6enMGAPSm4FKVIZSeN2FDhxJ9UjATS3vd3FrImaOFBVnjRgow/He54EXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795872908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4FtfN8L9+6gP5bWFBYQKEK99xwzUrxvf5q+hYLwXrRc=;
	b=043QfPS0edZbCntVs4AZxDzL2rN0+lsgS4VYPN7k8G4vSZMNxobc+bPOupJF74T29yAS
	 qgx6aVygTbb3LVg+9GzTv7/ILqDvYghtEsdRNkyFvYm8XJckXn5QbBt8SZshqlXuR17k0
	 WxhglslvxFEho6PtXBGW67CxHQM8wm7TLBM5VL7CiG+qZac6id8+oe6WM3HubkGRlFik1
	 b+sBItub7yRkcpo0Kf4K8VOsl2GKdzw42dPMpI3XLXTPNbLJuM64y3qVSwbTguHPtqWrf
	 87eMZjkUv8Py4snqD/DuiJErpjjWBlGuCoJLsZ7usU6PTIae0T1ohFrKjmfGnllgdkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UrUxlvD8;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5291A606A329
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 13:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5291A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=UrUxlvD8
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so10579962a12.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 05:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795872907; x=1796477707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FtfN8L9+6gP5bWFBYQKEK99xwzUrxvf5q+hYLwXrRc=;
        b=UrUxlvD8ggdAkcLLiD79CHi/8ZBqGwFFBGuGmU3S1udhlhaiBu6htch7edQ1IXxH98
         214BJbT3JvljX3l7f8cuwJ6IUgrbUbjYwlmEE+o+GKWZquU9TZN7L27r5e9q9XOSyIoZ
         sXzJuPy9OkK1oGqq1cMewUT3oQB8gBuuUmp43XArlIOaDEMFlUnwzex+pjcPMyAdGGuz
         u8pfJ36UjAtYzsqJh5Xq0sIDEC1WaGUcCklF06i0aenSCXnRMY4V+eMhRH3eO8Qk4o/+
         WNOguhGlLtc/VpIr1QY1k/NgA0eHDmWBVWjnXhl7mBrCqNUsoTPf/J70ARNsclibaoj5
         Uw8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795872907; x=1796477707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FtfN8L9+6gP5bWFBYQKEK99xwzUrxvf5q+hYLwXrRc=;
        b=buPVTWc02HSxo+AZxEydCRwA7OR9ffAF/XpSsGI1dgR4E7LVk9YY+j0RTpinPo1EnS
         mniha34xcE+eXLmHvqcuNFpZx90uqS2F+Q1zr0jgYBN4/9uapeDVGnZdYy+0KT4cIZmJ
         dDwY2oAupuAZq0HN+/PGT/m5OTJ0z7J3bUwOuf6xoGKhse8v5k2w3UWkKl32S1rhjjVM
         BAIIghObPo/eiFEr7wwDnWjKeZRgkW28We5MkwHWS4tNQ8H7iPl55+pPW1h5nhrv6Gyn
         R9SMShCKyBM3X2UJNT8zkpyBag6DudKIpbS4zmwd2q0hFcdtrIYbTtZ4IsKj7kZTV6Uk
         9rBQ==
X-Gm-Message-State: APuU4Z+wUHLTD9I/SS5r/J/yuSV7ZA6VLXvWZ0ecz3aIptIQ2/dqYuL5
	jwsQTbOtYO/r62yRwWeAJRqZQatPm9ZqU/Sv0cr2QglyC+KYo5tjuD4djiRqhv3yrA==
X-Gm-Gg: AZFdTZfxODUPbGOFXI3bVYjJj2Pu0x4FJcAJA7OVhYqhhpSaL39FWTLsPmVB6+gqpQ7
	aIajswwjXBrubzaGXkUAzc1pJfZ51foidMw45V59vNkD/XwuEuLzZLlamD76fnc9dxpof+X/wcK
	vo+OcMNaT3v/DJa+DhVbOnmazLqMKvSc1MMekMO/YEvIggoXyKDjeI7BHIoF/koQF2DKmfUeZA8
	KZAzKX4mWt3m416P0bP4ZiJrfsp19m71Qcv2qaZkQdX1armZDFMOHPv0KGEZcGBXy+RW8YSj+T3
	l8pC1MAVZByqg7cBPhQsTL5LijU+ZZOlVXudJveZrb8TKuQZnKCv7zN8IHft7t4Y26ZaRWu7Yi0
	4a6FJQfg+Ea0eF4wzQPPWyqkxYHUSbUa5FAR1JfeRUQ9Aj7pXAYr1CzY76ZWyC+wjqs7SEwl57k
	VhyuHQEDYSLkJmuwGyD25m/OvJ5iXKERYC0t8foGmBwg4U6bMmBs5gZV0MUDbBpSXAtDoAe2L/F
	fwaSlJiSIfaiw/goU0DRrO6RkAR8w+bWb/VGOkJb91I3N3nRg8NZkQ7riP0mfZ8B0treM5IakKk
	yrSofLZGmNkjmgelUa+8ZrE3dNC3Ej50TYEd343HY8FYM+Sdv4+y6EIYO41sKrh0gcvHDmrNcDe
	bGY+S/ME1UsxBWo/AO19a3BYan+9sVKJ6Na5//Gn2JdeJSRlmPFM8/jb691nrEdKAoJwUfFXnbv
	s+/GqsiKgD5bGqOYGXYZZVFZvJjtftxbBjQQf+0QDpqnPXEKHFDZ1y7YnuDZ4zk7+acMmZORtWT
	MDRIz2pzBtE2fT5Jir2DzZcMcgDcWDBMZMmfjO6OFuyf/XVBAVMHY1pah0y1AXWqdw2AbtdgjVl
	9KX0npqoGDZYQrifhnF49u4Ec2w4eCruspsCaGe491SUu22e0rIBXKZZO3AjN658+nzkYgKqots
	=
X-Received: by 2002:a05:6402:2422:b0:6bb:579a:c53f with SMTP id 4fb4d7f45d1cf-6bb579ac84emr5194763a12.18.1795872906656;
        Sat, 28 Nov 2026 05:35:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p200300f247080f000000000000000a27.dip0.t-ipconnect.de. [2003:f2:4708:f00::a27])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1d49d992sm5282111a12.26.2026.11.28.05.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 05:35:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Linus Walleij <linusw@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>
Subject: [PATCH net v2 3/3] net: dsa: forward a marked frame only while its port is in a bridge
Date: Sat, 28 Nov 2026 14:35:03 +0100
Message-ID: <20261128133503.3887987-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128133503.3887987-1-julius@bairaktaris.de>
References: <20261128133503.3887987-1-julius@bairaktaris.de>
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

The tag_dsa, tag_sja1105 and tag_vsc73xx_8021q taggers build a tag that
has the switch forward a frame in the domain of the port's bridge when
skb->offload_fwd_mark is set, which the bridge does for a port with TX
forwarding offload. They read the bridge number and device with
dsa_port_bridge_num_get() and dsa_port_bridge_dev_get() and assume that
the port is in a bridge.

It need not be. A frame the bridge marked can still be in a qdisc of the
port when the port leaves the bridge, and a frame received on a bridged
port still carries the mark its tagger set on reception when tc
redirects it to another port. With no bridge, sja1105_imprecise_xmit()
and vsc73xx_xmit() pass NULL to br_vlan_enabled(), which with
CONFIG_BRIDGE_VLAN_FILTERING reads the bridge's private area:

  BUG: KASAN: null-ptr-deref in br_vlan_enabled+0x21/0x60
  Read of size 8 at addr 0000000000000e48 by task vinject/142
  Call Trace:
   br_vlan_enabled+0x21/0x60
   vsc73xx_xmit+0x130/0x1c0
   dsa_user_xmit+0x265/0x4c0
   dev_hard_start_xmit+0xde/0x5b0
   __dev_queue_xmit+0x15f3/0x34f0
   tcf_mirred_to_dev+0x9cc/0x15a0

and dsa_xmit_ll() sends a FORWARD tag for bridge number 0, which names
the last physical switch instead of a virtual bridge device. Each
helper also reads dp->bridge on its own, so a port that leaves between
the two reads gives a bridge number without a bridge device.

Read dp->bridge once in each of the three taggers, and forward on
behalf of the bridge only when the frame is marked and the port is in a
bridge. Otherwise the frame takes the tagger's path for a port in no
bridge, which sends it to the port the stack chose. The bridge stays
valid while the tagger uses it: dsa_port_bridge_destroy() waits with
synchronize_net() before it frees it.

A marked frame that is still queued when its port joins another bridge
is forwarded in the domain of that bridge. That needs the queued frames
dropped when the port's TX forwarding offload ends, which this change
does not do.

Found by the hosted Sashiko review of v1 of "net: dsa: do not run
queued FDB events after the port left the bridge" [1], and the tc
redirect by an LLM review (Claude) of this change.

In QEMU with KASAN, with dsa_loop given the vsc73xx-8021q or the dsa
tagger and TX forwarding offload (test-only changes): 40 broadcasts from
the bridge held in a tbf qdisc on two user ports that then leave the
bridge oops as above with vsc73xx-8021q in 3 of 3 boots, and with dsa
go out as FORWARD tags for bridge 0 (28, 26 and 28 frames) in 3 of 3
boots; frames received on a bridged port and redirected by tc to a port
in no bridge oops as above in 3 of 3 boots. With this change, neither
oopses in 5 of 5 boots each, the frames go out with the VLAN of their
port in no bridge (vsc73xx-8021q, counted in one boot of each), and
with dsa the frames sent after the leave carry FROM_CPU tags (29, 28
and 29 frames) in 3 of 3 boots.

Fixes: d82f8ab0d874 ("net: dsa: tag_dsa: offload the bridge forwarding process")
Fixes: b6ad86e6ad6c ("net: dsa: sja1105: add bridge TX data plane offload based on tag_8021q")
Fixes: 6c87e1a47928 ("net: dsa: vsc73xx: introduce tag 8021q for vsc73xx")
Link: https://lore.kernel.org/all/20261121185821.1471559-1-julius@bairaktaris.de/ [1]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new.

 net/dsa/tag_dsa.c           | 15 ++++++++++-----
 net/dsa/tag_sja1105.c       | 23 ++++++++++++++---------
 net/dsa/tag_vsc73xx_8021q.c | 14 ++++++++------
 3 files changed, 32 insertions(+), 20 deletions(-)

diff --git a/net/dsa/tag_dsa.c b/net/dsa/tag_dsa.c
index d5ffee35fbb5..ee3d94a6b608 100644
--- a/net/dsa/tag_dsa.c
+++ b/net/dsa/tag_dsa.c
@@ -130,13 +130,20 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 				   u8 extra)
 {
 	struct dsa_port *dp = dsa_user_to_port(dev);
+	const struct dsa_bridge *bridge;
 	struct net_device *br_dev;
 	u8 tag_dev, tag_port;
 	enum dsa_cmd cmd;
 	u8 *dsa_header;
 
-	if (skb->offload_fwd_mark) {
-		unsigned int bridge_num = dsa_port_bridge_num_get(dp);
+	/* Forward on behalf of the bridge only while the port is in one: the
+	 * frame can have been marked before the port left it, or on reception
+	 * and kept by a redirect that bypassed the bridge
+	 */
+	bridge = READ_ONCE(dp->bridge);
+	br_dev = bridge ? bridge->dev : NULL;
+
+	if (skb->offload_fwd_mark && bridge) {
 		struct dsa_switch_tree *dst = dp->ds->dst;
 
 		cmd = DSA_CMD_FORWARD;
@@ -145,7 +152,7 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 		 * packets on behalf of a virtual switch device with an index
 		 * past the physical switches.
 		 */
-		tag_dev = dst->last_switch + bridge_num;
+		tag_dev = dst->last_switch + bridge->num;
 		tag_port = 0;
 	} else {
 		cmd = DSA_CMD_FROM_CPU;
@@ -153,8 +160,6 @@ static struct sk_buff *dsa_xmit_ll(struct sk_buff *skb, struct net_device *dev,
 		tag_port = dp->index;
 	}
 
-	br_dev = dsa_port_bridge_dev_get(dp);
-
 	/* If frame is already 802.1Q tagged, we can convert it to a DSA
 	 * tag (avoiding a memmove), but only if the port is standalone
 	 * (in which case we always send FROM_CPU) or if the port's
diff --git a/net/dsa/tag_sja1105.c b/net/dsa/tag_sja1105.c
index bfe1f746f55b..f149852c5d83 100644
--- a/net/dsa/tag_sja1105.c
+++ b/net/dsa/tag_sja1105.c
@@ -209,11 +209,10 @@ static u16 sja1105_xmit_tpid(struct dsa_port *dp)
 }
 
 static struct sk_buff *sja1105_imprecise_xmit(struct sk_buff *skb,
-					      struct net_device *netdev)
+					      struct net_device *netdev,
+					      const struct dsa_bridge *bridge)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
-	unsigned int bridge_num = dsa_port_bridge_num_get(dp);
-	struct net_device *br = dsa_port_bridge_dev_get(dp);
 	u16 tx_vid;
 
 	/* If the port is under a VLAN-aware bridge, just slide the
@@ -222,14 +221,14 @@ static struct sk_buff *sja1105_imprecise_xmit(struct sk_buff *skb,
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
@@ -268,12 +267,17 @@ static struct sk_buff *sja1105_xmit(struct sk_buff *skb,
 				    struct net_device *netdev)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 queue_mapping = skb_get_queue_mapping(skb);
 	u8 pcp = netdev_txq_to_tc(netdev, queue_mapping);
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
 
-	if (skb->offload_fwd_mark)
-		return sja1105_imprecise_xmit(skb, netdev);
+	/* Forward on behalf of the bridge only while the port is in one: the
+	 * frame can have been marked before the port left it, or on reception
+	 * and kept by a redirect that bypassed the bridge
+	 */
+	if (skb->offload_fwd_mark && bridge)
+		return sja1105_imprecise_xmit(skb, netdev, bridge);
 
 	/* Transmitting management traffic does not rely upon switch tagging,
 	 * but instead SPI-installed management routes. Part 2 of this
@@ -296,6 +300,7 @@ static struct sk_buff *sja1110_xmit(struct sk_buff *skb,
 {
 	struct sk_buff *clone = SJA1105_SKB_CB(skb)->clone;
 	struct dsa_port *dp = dsa_user_to_port(netdev);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 queue_mapping = skb_get_queue_mapping(skb);
 	u8 pcp = netdev_txq_to_tc(netdev, queue_mapping);
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
@@ -303,8 +308,8 @@ static struct sk_buff *sja1110_xmit(struct sk_buff *skb,
 	__be16 *tx_header;
 	int trailer_pos;
 
-	if (skb->offload_fwd_mark)
-		return sja1105_imprecise_xmit(skb, netdev);
+	if (skb->offload_fwd_mark && bridge)
+		return sja1105_imprecise_xmit(skb, netdev, bridge);
 
 	/* Transmitting control packets is done using in-band control
 	 * extensions, while data packets are transmitted using
diff --git a/net/dsa/tag_vsc73xx_8021q.c b/net/dsa/tag_vsc73xx_8021q.c
index f4736a1a7a0f..575dd2f99aeb 100644
--- a/net/dsa/tag_vsc73xx_8021q.c
+++ b/net/dsa/tag_vsc73xx_8021q.c
@@ -12,18 +12,20 @@ static struct sk_buff *
 vsc73xx_xmit(struct sk_buff *skb, struct net_device *netdev)
 {
 	struct dsa_port *dp = dsa_user_to_port(netdev);
+	const struct dsa_bridge *bridge = READ_ONCE(dp->bridge);
 	u16 queue_mapping = skb_get_queue_mapping(skb);
 	u16 tx_vid = dsa_tag_8021q_standalone_vid(dp);
 	u8 pcp;
 
-	if (skb->offload_fwd_mark) {
-		unsigned int bridge_num = dsa_port_bridge_num_get(dp);
-		struct net_device *br = dsa_port_bridge_dev_get(dp);
-
-		if (br_vlan_enabled(br))
+	/* Forward on behalf of the bridge only while the port is in one: the
+	 * frame can have been marked before the port left it, or on reception
+	 * and kept by a redirect that bypassed the bridge
+	 */
+	if (skb->offload_fwd_mark && bridge) {
+		if (br_vlan_enabled(bridge->dev))
 			return skb;
 
-		tx_vid = dsa_tag_8021q_bridge_vid(bridge_num);
+		tx_vid = dsa_tag_8021q_bridge_vid(bridge->num);
 	}
 
 	pcp = netdev_txq_to_tc(netdev, queue_mapping);
-- 
2.53.0

