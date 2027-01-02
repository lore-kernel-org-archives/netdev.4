Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912431;
	b=I38KjulIwGtqaWGNfsYxZD29tXgXw7oU1iZ8uiJ18L8/CKzD7AAmdHfdog0d/83TTalE
	 0L4HkecJDUfuhnajMRpw8y0XnjKZTjzcXWjAu8AC6gPRPQWApnKL4JSLGHZVAStGyv74m
	 PhAYzW9C4GAk0SM7PoMOpHut+5gxbFaOjh0DdvVy1fXFU0Q8yzwGo2xleO57cxglpy0Ir
	 ibCTzEJ9QqCI/UBCqvvv1N6q6SNnKHtY0WuQdONvOIa0OVCSOgIVX4KFOla14p2Qer/Ls
	 7dvkNf/AOb7nvlrXrli+XNsulesxanB26GjJCDqofNJk9zpzz+CN/wxykXhOAweQPCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0LQCg8PoWqY8oJFpDW0+iPOotAHz8VJH4FhNW0QJHIQ=;
	b=K/lwWGsNw3EilHj57B0jq1763uBEqvd7F4o4uYPO7jWl/ZSmsJLRatCc7K2DpSZ1eyuV
	 trDNdD5cbJ04xRVZunFkhUVPTfuQ2Vgj3rt3MPDXqCuV0HKoDo0/MHPkoT2y+AbCTF+aq
	 V2l3B0lQ+z686nXbzGULNGXhn5Y0GMt3fKD2EVjvB4+RLWm0NdL+VH00iPNNI9uFjQH2w
	 PJMBOAV/6N/IQA5GFOqlv0l/rLMYNaLbtcUCNrvMK7v1F0cdioQmudLSk7yE8/vvVqBWH
	 9GXa023NBsElHmu0CZsSicTYaNit46dXsgIPGCsS2G0aLwJXkFH/Hj3JrIKXoid5Mgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RroGFSvq;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF41606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RroGFSvq
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so3305444b3a.2
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 09:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798912430; x=1799517230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0LQCg8PoWqY8oJFpDW0+iPOotAHz8VJH4FhNW0QJHIQ=;
        b=RroGFSvqKuVI858zZpsQB4zewf4t1639BB6KpkTYccpjppueQD2Taypz033zUS35MR
         miELJXjeJYsfzUjyxnfkk5+vFMKRSZF3yROrpHO23PsksU/ICqr38aeLyFV0Qo2G4o38
         /ISYYM5M21NAxZZCyCbfwXWGRkxhXOdGiQJmsVj9d2NjzxtjcqI9pgTp9FEtW4j6hc6u
         0/lVVi6L2dH/wFkd9DPGHIe7iQ4GxqxH34IPmnQIEw55mBc8DHqJJQSgtdfsUUywTnDq
         9t+u++4CwCgzlykLoq2uVwn27KlGZPZr7rd+hPuVZhgex5CWGDSdND74tE7OR8QJMS+M
         5U/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798912430; x=1799517230;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LQCg8PoWqY8oJFpDW0+iPOotAHz8VJH4FhNW0QJHIQ=;
        b=B8n+XaIgqxV1woMCUzmmEv5rp0D60ynsGaNhGJ77d+PXs2ZC4LGZIkMMvuYiBJUDbU
         Uw7Ad/imFk/cMMOH6/E1m1gavD4A/nniW+ORv7Fa6FGuXgGmrTsq2VWzvj4nCWUHlJ93
         ja/2jdBBQpbmffRrbzZpbbGfTNUHsOK7GOQsGUiclKBcPTswewdmGCWiRZlhhTFn+3f9
         WoY2HToJ4bx0Vhe1dzXE+IIObWurvRC/N2IBAFeT6mkWjMYYmaKsGDf1XENAPfX08Wyg
         7FYTuIOXPA4mDoantdkgrtIushJBiJ6UcPxg/7P1UP5+9jH+UmHnGBSxs1iUVCsVHM0E
         ujpw==
X-Forwarded-Encrypted: i=1; AL+hErF8dEIJTEGzK/7jLKL5H/UC/C7iBMlQ0/vctwMpvt++pPYRaRmVgdZWXemtJghLxOlFnBweDmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfV2AbFpZLyBSrfkyHPHr4jm0RnwGimIkiA9QovPtflstJTmZR
	SGuJ3YMR7SmsIbKUQ8jNj8EaQnC4CLQe5kgcDERgTA9s3k5KKGJZi6Vv2i2kihzb
X-Gm-Gg: AZFdTZc7vm6o2w+gbi2WZGuB0stqngto6B8pFObS3hRiMfJJWNwmrNmbVEVxCc7dCrv
	jE6Br45XBAAk8k8MO+4M2+aD4akppelW0VRSMXOJrmCGS5P4AicmawxfeQiZB23EDfOUij1NPaN
	iYtq69gJtOYkiEenPamuO37cxgC8Ov/rJPpEYl/Zcol784m0lTptT58V1meWPI9tChZCMiMkeVn
	g6Tlnk3MP5pqYawz1821mL8kxnFvfM7bFc9EWPbZk2vzPvvT0uLD3WHisrzn2fURmhGDWNtfU/l
	oU57wXvYWOSdYjkNeIPihWt2bTYUR03+kb4UDB63qpY4PpPIAeYMMMYeUeOApBue3mKTK6Obxqq
	32CB/OFWkWhro+eDxNZPw8tsEN8Kei7Vpz73lsvGG5RqBlOYHJjhIWFn6VKpmZUA4kkLPPq3xAg
	0R8zNoRPJWKM+SG4yb0E6HfC0LDXx6MzfzzDhtB57ptgbnqoU81JV3nmJqo0WK4pPd4YOkrOpp6
	S2D4XOrkId6Pe/MqzUFOvOT7m7zdq6X8C2EP0DHK6mdafunfwcJgyB4/EXbF7pR57UOpz1W+zfu
	rCKqriwbrO2nN23K0/rJhHVnwbf0qJNk+U+YVCXdVirw2FD2ABhvTxCEGCqulyT2VdtIkYzwEyo
	6X85dgT8Pa5MV9EtDb5wPUA==
X-Received: by 2002:a05:6a00:a0b:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8f2749f7a17mr26247115b3a.0.1798912430059;
        Sat, 02 Jan 2027 09:53:50 -0800 (PST)
Received: from blacktop.gemsbok-skate.ts.net ([2406:7400:51:ccb2:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm31045202b3a.21.2027.01.02.09.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:53:49 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: recompute gso_segs of untrusted packets in __dev_direct_xmit()
Date: Sat,  2 Jan 2027 23:23:41 +0530
Message-ID: <20270102175342.687162-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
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

A GSO packet built from a virtio-net header is marked SKB_GSO_DODGY and
has gso_segs == 0. On the normal transmit path, __dev_queue_xmit() calls
qdisc_pkt_len_segs_init(), which computes the real value before
validate_xmit_skb() compares it with dev->gso_max_segs.

__dev_direct_xmit() skips that step. A packet socket that uses both
PACKET_VNET_HDR and PACKET_QDISC_BYPASS can hand the driver a packet with
more segments than the driver said it can handle: gso_within_dev_limits()
sees 0, and only then does tcp_gso_segment() fill in gso_segs. With
gso_max_segs set to 16 on a veth device, a packet of 60 segments goes out
in one piece on the bypass path, while the normal path splits it.

dpaa2-eth, for one, sizes a per-CPU array by that limit and has no other
check.

Call qdisc_pkt_len_segs_init() here too, as generic_xdp_tx() does since it
validates its packets. This path doesn't send packets that need software
segmentation, so an oversized one is now dropped and send() fails with
ENOBUFS. As with other packets dropped here, a PACKET_TX_RING socket keeps
the frame at the head of its ring. Packets whose headers are malformed, or
whose estimated size on the wire is over QDISC_PKT_LEN_MAX, are dropped
too, as on the normal path. Other packets are sent as before.

Found by code review with an AI coding assistant, which also helped to
write the fix. The Sashiko review bot described the same problem in the
thread linked below. Reproduced on veth under QEMU, without changing the
kernel. With the fix the 60 segment packet is refused and a 10 segment one
is still sent, and the psock_snd selftest cases give the same results as
before. Not tested on a physical NIC.

Fixes: d346a3fae3ff ("packet: introduce PACKET_QDISC_BYPASS socket option")
Link: https://lore.kernel.org/netdev/179370865864.488856.15971001209426521133@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 net/core/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 307c78b6c..6c05b796b 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5155,6 +5155,7 @@ int __dev_direct_xmit(struct sk_buff *skb, u16 queue_id)
 {
 	struct net_device *dev = skb->dev;
 	struct sk_buff *orig_skb = skb;
+	enum skb_drop_reason reason;
 	struct netdev_queue *txq;
 	int ret = NETDEV_TX_BUSY;
 	bool again = false;
@@ -5165,6 +5166,13 @@ int __dev_direct_xmit(struct sk_buff *skb, u16 queue_id)
 
 	skb_reset_mac_header(skb);
 
+	reason = qdisc_pkt_len_segs_init(skb);
+	if (unlikely(reason)) {
+		dev_core_stats_tx_dropped_inc(dev);
+		kfree_skb_reason(skb, reason);
+		return NET_XMIT_DROP;
+	}
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.43.0

