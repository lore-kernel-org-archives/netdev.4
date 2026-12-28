Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487002;
	b=sy6oBfwLwCIW3XnLg9LySOkjSNwqlse8i8Suhkt7C0CKmlPvyzVL4t9fErI4TqQ4CR1z
	 T7vc/yNLf21/E97VvUszs6bkHOBX7yx6nBkiRKHgDZaFdeCXKjl9nvAZzZSbyzShzUB5/
	 /0cwwT5tSNELDPhZZmsPTtDt2kRUCNiGS/uoX1oAL8g4r4DK/RKUSFY5bPxaWMt+CuJYV
	 w95hnSq+XWDCULtaHI3LpNYrSv4NEunnIduHLrtnz8VYRNkPoX3SJMpHAzMaWIypn4X/V
	 whfhSER3w03o9nHx4Ls6EAoRo5iQwtPZscQ6bTZ8DAXFyIkjBu04SEuGKtCd0Umzv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lWhlPhBJ9biCfEtEx8Fac0xnhhCPOdvoeX3jfdqF6FM=;
	b=j0Z2MQywjMw5XNBRhL9/gZtkdFpXX2VYGrV57wMHZsBAzTQb75Uu6WOv+upl9seeWfYE
	 zJsD704CwJfp6mo0I6tW1vxIRJ/obJpXIiUnay5jmVVxrMZX7VvBHAPSZdbZF4+aaJYHq
	 kabNsKPMZ4O+kGv8j5V3dBzqLhmNxQJ9CfpmYAhti9S8uAE9w/0jg5MnnwxK7UC2baJRk
	 OvwcPvCLMGezaCm6/Y9mydXLj86JdZ/ZjJlPQxAxS2XFNSL1EPWzbcF2c0i+DfCdyg+VN
	 K+iqj7T4sIAqXXeBUYSaWxbQx9Vur4nXYHsU1qEuQD76+RgIGjuUvH0h4nSJKvUHL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSY8cIlc;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474E9606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSY8cIlc
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3583631f8f.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487000; x=1799091800; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lWhlPhBJ9biCfEtEx8Fac0xnhhCPOdvoeX3jfdqF6FM=;
        b=JSY8cIlcimwC/yoXhnjVQNlmriu7aq6eIg27nX2859cfUfhApDWYWQ8vx0G4Ybn/fC
         LPRb9qo6YkZFMwnxR36iIHNg4dgGE4/jAzpDKZ+D4WAhS3CUKBt4n8Q/7QCbnsTPl/pd
         LY+vDTDm2DZDXI+Hqu2ozzbeCSjk551Bm22JKZqUtOdQXUJHPyj9ZXke77ok2QYci6Nf
         KtzRbgwOunIJqczdeQa2Xn6wlp7gdAzd8+kXh///BPQP659uokWSOVqpVRRXv+RX2FYU
         ueLDUND6Hxc7DUkXH6MxXFinCjSaSLaXk18/YLRucuXoKKY5E3MZf6Nk7lu8Q8bPkK99
         Lu2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487000; x=1799091800;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lWhlPhBJ9biCfEtEx8Fac0xnhhCPOdvoeX3jfdqF6FM=;
        b=CszvY60+yXZJEfkwjWHhHFtLPFWr082Jhj4kzfoJk9r1xJJv6Dj2IFIYZTdY3OvkuL
         SHlmleRJ5074Sy1I0+COKOc/23JnEnPlLQlP64j+BRv7iMyYFr/hMtaBYvkNzVnMXn7w
         ju6rm9C32YcryZx26Z39rc8NmDBrL9AYmmGTV5LvMxJTXfeej0zWCMNuA2oLw9dhcg7n
         DlRC2H214COOonzHXM+uQ5vHVTVJzBKg/gYaGBwPqtDTVp8fd+BKznV5vm9qY4rYF5nF
         iXmNb8AruM0HnXhWAouG4qBFKe2xFlDGdpmWXfKmSwQpGgKBhP5tBsfhmbKQeSwzMKM0
         C86A==
X-Forwarded-Encrypted: i=1; AL+hErGs4qxLUf9/oS3WEI0eKPnpIgahBeqlJx9dnKBETHGxaMy3DBm7slBUNXykg0Cd6/fkeA8CQCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyjqsezMzycRVZohj6fPKI8LlmRABQ1OjvgEIOvVIl+QANqwBd
	Ya23eKenjuDIzMeOE7mvEahs8QOv+kYPRdTfQX0LYkWPmSgDrOEVc8W1
X-Gm-Gg: AZFdTZezOpQw+xxM6XHs1APZ4PcTAfsnB6n7zykXALBdwLjfL6lci8wG64ftcMwiPGd
	iV7q+BTLp2iQxs0DRBknK0X80B/D5C/qWQMz63EoFYYqvuaQQUCw4CB6o+uI9qVcmJjBY/1yMEw
	XTmo1vZjuJW26NZ46wcEdQsPQAuaMf43hUzQm84bOzxKoRBlDzFMwF/zhqZscHG7z9yJNkcBpb6
	S51XE8ojcF4v+TBEL4aEOtcaPabz4PrRyw/1GVe3Gj3jOpUT2y2rFhejFLSxg73Se9fajHYmDXZ
	MpvfCouScHkMN5t/wrzictzSXB6dqfUdyAkivkoge1OCnlLbkv6RzasacaC0sBdPdYydNioV1im
	WO92euhWB+UrUF9rCIz1xXgPNTrIMLDmnL9x7F9WRPDB1gzbaJPxbnyVfxx0Vu7lp//HdPIaoWm
	VM5Wsh358b9oNpKfML3aLlP471Fxd1uvLc2x18wPKAyKxBhb2v4kiFcUauP3pjnYUprXiOMw3Xg
	N1gz0cBnkKvKw6kcYsmW3iGWlB98S8iPG/OLVYthurSx92HoVCPDe7rPOEzJsFLMfBJfo0BGALX
	xJmgSOGPdr7/l16pOU+sng83SDggMq1souBQ7bpIOEws9IYv
X-Received: by 2002:a05:6000:610:b0:4f1:558a:6508 with SMTP id ffacd0b85a97d-4f1558a655amr21494371f8f.0.1798487000498;
        Mon, 28 Dec 2026 11:43:20 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm38249948f8f.18.2026.12.28.11.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:43:20 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Mahesh Bandewar <maheshb@google.com>,
	netdev@vger.kernel.org
Subject: [PATCH net] ipvlan: pull the L3 header relative to the network header
Date: Mon, 28 Dec 2026 22:42:00 +0300
Message-ID: <20261228194305.385455-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipvlan_get_L3_hdr() uses pskb_may_pull() with L3 sizes. In L2 mode the
xmit path calls it with skb->data at the Ethernet header, so the last 14
bytes of the L3 header may still sit in the frags and stale headroom data
is parsed instead. The address lookup then fails, and in private mode the
packet bypasses the isolation check and reaches the other slave through
the lower device.

Use pskb_network_may_pull().

Found by Sashiko. Tested in QEMU with 5000 byte
packets that have 14 linear bytes, sent between two slaves in private
mode: 10 of 10 were delivered before, none after the change.

Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/ipvlan/ipvlan_core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_core.c b/drivers/net/ipvlan/ipvlan_core.c
index 9bdfe403b..685b101dc 100644
--- a/drivers/net/ipvlan/ipvlan_core.c
+++ b/drivers/net/ipvlan/ipvlan_core.c
@@ -154,7 +154,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 	case htons(ETH_P_ARP): {
 		struct arphdr *arph;
 
-		if (unlikely(!pskb_may_pull(skb, arp_hdr_len(port->dev))))
+		if (unlikely(!pskb_network_may_pull(skb, arp_hdr_len(port->dev))))
 			return NULL;
 
 		arph = arp_hdr(skb);
@@ -166,7 +166,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 		u32 pktlen;
 		struct iphdr *ip4h;
 
-		if (unlikely(!pskb_may_pull(skb, sizeof(*ip4h))))
+		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip4h))))
 			return NULL;
 
 		ip4h = ip_hdr(skb);
@@ -184,7 +184,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 	case htons(ETH_P_IPV6): {
 		struct ipv6hdr *ip6h;
 
-		if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h))))
+		if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h))))
 			return NULL;
 
 		ip6h = ipv6_hdr(skb);
@@ -198,7 +198,7 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 		    ip6h->nexthdr == NEXTHDR_ICMP) {
 			struct icmp6hdr	*icmph;
 
-			if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph))))
+			if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph))))
 				return NULL;
 
 			ip6h = ipv6_hdr(skb);
@@ -206,8 +206,9 @@ void *ipvlan_get_L3_hdr(struct ipvl_port *port, struct sk_buff *skb, int *type)
 
 			if (icmph->icmp6_type == NDISC_NEIGHBOUR_SOLICITATION) {
 				/* Need to access the ipv6 address in body */
-				if (unlikely(!pskb_may_pull(skb, sizeof(*ip6h) + sizeof(*icmph)
-						+ sizeof(struct in6_addr))))
+				if (unlikely(!pskb_network_may_pull(skb, sizeof(*ip6h) +
+							    sizeof(*icmph) +
+							    sizeof(struct in6_addr))))
 					return NULL;
 
 				ip6h = ipv6_hdr(skb);
-- 
2.43.0

