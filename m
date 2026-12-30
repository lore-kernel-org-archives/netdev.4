Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615779;
	b=EMj3eRm5vV+Mk9biqBFX1iry8yGzZ8XYy0p1Hd2rKgUNgrCuY0AlYJnIfVtUXyu+UoGV
	 A6FBJpk7wkBiiIr5oy6Wuc0MoXuv3XX6/jPnwCpr0Ks1aLQygMJ4Owe0EOdzdqIyQOLMA
	 mxyDYsjWzY5un2YvmKEGMkHEIUiMXmEZav3r4Ww7Q7tbjhgX/RfoQCfpXtGSekrOz7RRp
	 hUazenriTY1bd9/h+oA2xbewEoITHJVMg98SEka11Klm02aqKjWJKQ2/CwsncwK2sBct1
	 cYoPHLpdrjkocxxx3tquQ2TjsAEBI9Zl0DLgCh/8ydA9CwhqkHVb0ym/NtDH/rmBkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615779;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qYEEdvTWwEL/n4080tN3fC8gmz1nDjUuBNTWFfNu4fM=;
	b=ppGvI9OkMB5gDGChI4H+NLMNo4sgY7HLU9rSBLidOsNayQmQG9GN0MOWdfE58wbMhO9z
	 wt6AQGYLJEnN6lSP4pxSH8sqOYpmQYCvSpsDK/E5Ru193+BDGzn7vB84aeN5CPLJSbtYH
	 StgXFMP2WQci/bKg4SAhCKK/pTjOlvuQOlCmE+EP6OGc57l1LoiJ/5+6KiJV2lF4XPVwb
	 Bx68vgYOM3WIXYP1cXDryWV+E6FqDKxk/VdR5S2hGmdQMijZJ12n2p7msCTekxUb0Oj2L
	 kXggsNNPD6kunJdxsHzRJ9fGEChinZPkazO/VzvcCy0wPD2+08dzU5thhH7yjxFgNyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hilXx0wS;
	arc=none smtp.remote-ip=95.215.58.50
Received: from out-50.mta1.migadu.com (unknown [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAB7606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 07:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hilXx0wS
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lc6tpfhixQil+TY1PBkn8ANaCjGCwUhf/78RRa7bwNQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798615777; v=1; x=1799220577;
 b=hilXx0wSMp36QThrQUd/vn2bZZGrG4vV2h9ND0hIuSjYR8v1WVX6XqO3eyoSpsgEy47luQE7
 j1puQN3vN6F3mpAJk7LG/gVgDDsNHbCAsRdSKQtsfNGiMNUhwJZwzLvkLehDp0anCzGqdNe/djk
 kivmlrkk7arGMfRH8RE070NU=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27d5062545607fd3;
	Wed, 30 Dec 2026 07:29:36 +0000
X-Mizu-Trace-ID: 27d5062545607fd3
X-Migadu-Flow: FLOW_OUT
From: Qingfang Deng <qingfang.deng@linux.dev>
To: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	wireguard@lists.zx2c4.com,
	netdev@vger.kernel.org
Cc: Antonio Quartulli <antonio@mandelbit.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH net] wireguard: receive: let the stack verify inner checksums
Date: Wed, 30 Dec 2026 15:29:26 +0800
Message-ID: <20261230072926.25330-1-qingfang.deng@linux.dev>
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

WireGuard assumes that a valid AEAD tag is enough to skip checksum
verification at every layer of the inner packet. The tag establishes
that the packet arrived as the peer sent it. A peer can, however,
forward a TCP/UDP packet whose checksum was already wrong before
encapsulation. The tag still verifies, and CHECKSUM_UNNECESSARY causes
the TCP/UDP stack to skip checksum validation.

Stop advertising NETIF_F_RXCSUM and leave the checksum state cleared by
wg_reset_packet() intact. The inner packet then reaches GRO with
CHECKSUM_NONE and a zero csum_level so the stack can verify checksums
as usual.

Cc: stable@vger.kernel.org
Fixes: e7096c131e51 ("net: WireGuard secure network tunnel")
Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
---
 drivers/net/wireguard/device.c  | 3 +--
 drivers/net/wireguard/receive.c | 8 --------
 2 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index 67b07ee2d660..7bb413f63a9d 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -274,8 +274,7 @@ static const struct device_type device_type = { .name = KBUILD_MODNAME };
 static void wg_setup(struct net_device *dev)
 {
 	struct wg_device *wg = netdev_priv(dev);
-	enum { WG_NETDEV_FEATURES = NETIF_F_HW_CSUM | NETIF_F_RXCSUM |
-				    NETIF_F_SG | NETIF_F_GSO |
+	enum { WG_NETDEV_FEATURES = NETIF_F_HW_CSUM | NETIF_F_SG | NETIF_F_GSO |
 				    NETIF_F_GSO_SOFTWARE | NETIF_F_HIGHDMA };
 	const int overhead = MESSAGE_MINIMUM_LENGTH + sizeof(struct udphdr) +
 			     max(sizeof(struct ipv6hdr), sizeof(struct iphdr));
diff --git a/drivers/net/wireguard/receive.c b/drivers/net/wireguard/receive.c
index 824bbefce61c..c154dfda53c8 100644
--- a/drivers/net/wireguard/receive.c
+++ b/drivers/net/wireguard/receive.c
@@ -373,14 +373,6 @@ static void wg_packet_consume_data_done(struct wg_peer *peer,
 		goto dishonest_packet_type;
 
 	skb->dev = dev;
-	/* We've already verified the Poly1305 auth tag, which means this packet
-	 * was not modified in transit. We can therefore tell the networking
-	 * stack that all checksums of every layer of encapsulation have already
-	 * been checked "by the hardware" and therefore is unnecessary to check
-	 * again in software.
-	 */
-	skb->ip_summed = CHECKSUM_UNNECESSARY;
-	skb->csum_level = ~0; /* All levels */
 	skb->protocol = ip_tunnel_parse_protocol(skb);
 	if (skb->protocol == htons(ETH_P_IP)) {
 		len = ntohs(ip_hdr(skb)->tot_len);
-- 
2.53.0

