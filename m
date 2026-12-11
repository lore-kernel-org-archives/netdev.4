Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976268;
	b=oSWPDoDB2BPLplYA+JT5wKnPaBje824uTrJiKTTlHXevjyLmHqrCSrQMbvxdAkaXP2hi
	 NnvR81+VaaD3JnXjC0xOn2tVUmiKJhPu53FJhcctVFUaQqZleAcyl6TzcnFYuunX15Gh6
	 zRbAEMfgUk3uM1BJrGfIIXWPmzk5718IzR2P1HqXdv7qqt8150YRXm6uywskUoegX98PT
	 MyJiPr3xiujDMjqAJ5JuC1LzygIp9eiVsBzVfwnECe8RKApa8ZpDrKD1S7mIZ9pAwAmPj
	 UIqrl+j4p2hkmqnhSszdI33aPofcqMaAVoJj5ZQ5C/MMeK2OEW4XMbCXXJlRcyLuoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0NjuBWRvKlME+Pa+byfIVjvP3+PSU8Ft3ssEyZpt3R8=;
	b=eQCCNx0IF/wVb/1yzmptSYTme04QCsAb4Nae3hgZKmBP4NgchdvtADSCVxSlvTkwCj69
	 8Ln883dk3ckbl83UdiMgZNgLanvjLY/SZCAvrBkafK6Hiqh3K1qTCiU2LoKDLgPb1i+rM
	 GgJ9t8PPJZdWZcWgmY6/Vf1qJw0oileeyyaEoNoExCUsmkzHrpYlYuRYQF3jNVyTdxQB9
	 GEEpATkul6GyO0EKFc/y55f/NUOc+7Lw0eIirn7asv3WGHZuwyqRxrsnTIATQhC3W6k6m
	 NcPnD4Uhx8pmXSb3mFO0w6rOURcOkbKINXCXYcP8PjvSisdF5sSYWvvPIA8ovruXVAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncZpuXO6;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB70606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ncZpuXO6
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so488529b3a.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976267; x=1797581067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0NjuBWRvKlME+Pa+byfIVjvP3+PSU8Ft3ssEyZpt3R8=;
        b=ncZpuXO6qP9kxRHjXVKKiiWLVAUadKgjLz6NIB0xDnNbu8pQxfAsodAshdfTxkc3uF
         anYBaJehp2aqvjLR+XFom2FAlYi7YQm251xpo1o55EoDjms5LCLBrreydODr274UoDis
         Uny41QN5rYzS1bLwZ6w+AexrKVJl3KgaRGWA3cTgOgdIqGhxcnvntkiymR0jkjG6/RGV
         etvAEQ5bnSkvRTEw8xkILO/TPATv1YreqTf5BoayCOBGOj+YqE1tiLYNec/Ymn1zOzV5
         h7DLo10ZE0N3uo50BDBoIODjpXpMj7yxgAN2cMA1f4jEkcaMF0P6l9MENqPhl/vDVBaz
         qIVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976267; x=1797581067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0NjuBWRvKlME+Pa+byfIVjvP3+PSU8Ft3ssEyZpt3R8=;
        b=FKCJUNdgDdooaIa3jqr8xwKMmlxydcG6N8T3c5nc8CX1mfFGzGLRW1Za3gcsdnp0LR
         IyUO5ajH53/eP8EmyOXfKTQMmXMM1qx760GvfdyTWYPRmvqVDUxqURgPLyIX+SqvIrh0
         Cx8TeWNTNvlsEDkagIo0EbmarhAyUQRALYjPeIc7Yy6flEBOE9ksdwnGDn0b5dHuGt9k
         JFI/rudAdZPZspIDeuFfBhRN5/dnj8WmY3r5FKCVTj0wrDjU1QrPUKMl7tQa2hqJxBO7
         cGdO4vy8rY5UR/rxkgaCO1iL6N2P/8KY0JRaXa2WxgR7MHlTmxx/PlHNNx9zu6IDZu1Y
         KSmw==
X-Gm-Message-State: AB4q+uFcdY2H5NWw7vKITw4o8T3ubqwlaKWLOmEFaw+bR+5l/e6nGPT/
	BvCWDdlvHdyRIYjtRnq0KYDlsd6fsP4/FOm2QCZNBIbwvj5svMOtjbghqDNUhg==
X-Gm-Gg: AZFdTZeqGSXEyuftw1cD+g2HDfrzLMrJQm9j9FLMqwg2Mwt8oxMxNcLQ+5tyWanA7Vo
	382nh23M0Gbgv/FGjnI0qlaWtBvqndKuAAja/Fis3yGTph2kXF0/g2U3xV4kk5Q6mOYX2sdPwYh
	We1EuaNwhY7HGZ0TZxdAGaREHQHzwn1O4U4th6BfW0ybhc4g9oAsH43LUanJiPNCgLALv0gFwGP
	wZlzDMFjXfAk/wJhJKjrKC/4NokX52yKkvGxx38xquAtBu4jbr6vhnsc+/02rXPm+vpk0q9hkpn
	iJlj6xY8rHDPKCg3nuqXBHjKhl6Q5tU8Fbteldn9qOKl2pulGRnTzI1RwwVhUJEwPIuahw3kGvO
	JdAZZDkj6QD1ykriMwuc5ScFlYI5lk80jOupkf6gPjfDIPjiH0TyFhfHUFcNsUPLmppartBiUhS
	5vBdlPNISMuuEqcjmEQjYrsa7taelCNdEITjv71TRT3J2p8tne4XXXMu3uN1EGmodX9M+p1lhb9
	u5CC+nPfR7IKnH7U69fhBvFQOevVBNbdhmMdMm0b0Bzzm1gT8guJBqyffc7qAovLteeANMk8Q4s
	qPqOEGQqok38xKaX+EJU4Q0CvZB+QXznDjzlHETRQX4rh1cdCIJxAwgm
X-Received: by 2002:a05:6a00:8c6:b0:8e3:ea71:84d0 with SMTP id d2e1a72fcca58-8e7c134ff99mr2004559b3a.0.1796976266516;
        Fri, 11 Dec 2026 00:04:26 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2456657sm1144547b3a.33.2026.12.11.00.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:04:26 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Vikas Gupta <vikas.gupta@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net 1/2] bng_en: Linearize TX SKB if the fragments exceed the max
Date: Fri, 11 Dec 2026 16:03:53 +0800
Message-ID: <20261211080403.1140438-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211080403.1140438-1-mmyangfl@gmail.com>
References: <20261211080403.1140438-1-mmyangfl@gmail.com>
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

ndo_features_check is not called for every skb that reaches
ndo_start_xmit. Direct transmitters such as pktgen and netpoll call
ndo_start_xmit without passing through validate_xmit_skb(), and skbs
produced by software GSO segmentation are not checked again. A skb with
more than TX_MAX_FRAGS is silently truncated modulo 32, so the chip
consumes fewer descriptors than the driver recorded and the completion
accounting diverges.

Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
support, linearize the SKB and warn once to let the user know. Drop the
SG check in ndo_features_check() as ndo_start_xmit covers everything.

Fixes: 4d6a60057c34 ("bng_en: Add RX support")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/broadcom/bnge/bnge_txrx.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
index 472b02cc43b3..a97039b5507d 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
@@ -1479,6 +1479,15 @@ netdev_tx_t bnge_start_xmit(struct sk_buff *skb, struct net_device *dev)
 	txr = &bn->tx_ring[bn->tx_ring_map[i]];
 	prod = txr->tx_prod;
 
+#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
+	if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS) {
+		netdev_warn_once(dev, "SKB has too many (%d) fragments, max supported is %d.  SKB will be linearized.\n",
+				 skb_shinfo(skb)->nr_frags, TX_MAX_FRAGS);
+		if (skb_linearize(skb))
+			goto tx_free;
+	}
+#endif
+
 	free_size = bnge_tx_avail(bn, txr);
 	if (unlikely(free_size < skb_shinfo(skb)->nr_frags + 2)) {
 		/* We must have raced with NAPI cleanup */
@@ -1651,10 +1660,6 @@ netdev_features_t bnge_features_check(struct sk_buff *skb,
 	u32 len;
 
 	features = vlan_features_check(skb, features);
-#if (MAX_SKB_FRAGS > TX_MAX_FRAGS)
-	if (skb_shinfo(skb)->nr_frags > TX_MAX_FRAGS)
-		features &= ~NETIF_F_SG;
-#endif
 
 	if (skb_is_gso(skb))
 		len = bnge_get_gso_hdr_len(skb) + skb_shinfo(skb)->gso_size;
-- 
2.53.0

