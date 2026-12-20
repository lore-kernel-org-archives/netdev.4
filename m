Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735557;
	b=eATVF/SHXV4s1Y/oR9NzsPy7W9jSfVhXaUJmDY991GkI2Ogp9OMAdHX07xaq/B/Q0tjM
	 +OrPCrPcKfBzo8TJcBY545ZZAGHBUaJO7kC0+urXUPdRMkqRN+hYN7cUlu8PYyLrBbO4M
	 9s/5b2ztOQwNv1ZV1mJjpvqqVZ0Uu4A2uX6uGl/TYnJmShtEB00WvnfXXlWDAWyjVLSPA
	 IccX6gNhPo9cG+bEWMYf1Vsj2pUCwSP8ztFP8c9cosC/OHyyUDzZpDkKA/a5mgvfSby9h
	 7qeha+TtxXrLnI1iQ+D1ispMl9Ttdkcz7DjBJbQr403ESyb8CWSslNrurKUQbry3ZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
	b=ONxAxllGC/B+tnR8Gp+CDHs1x3us3W2YR4xeQS6Dxv+jLjIm7RDFhg88ojLgctavfFMU
	 ot5ZOOJxUF9SsxmcENS25JQiv+YNtm5nV66Drt8ECmxI8BF63bshqaty+8Al4TodBDc/d
	 QmwOU6VSZWd9uC+nuks0DiKOqS/onLFjRe7RKxAQu+z1vc3j06JJQaaVlEkZ9D2E3W+Ws
	 EMr67Fj2B/MHL6TjXzJNyXzDEkZBDFrYB8d9TYkq3Kc7pPxCm3cNTvhM9Igx7kLqRaP0d
	 aEEy1nf4You8ivnAvXz+gcloTGVH3MDObSq4C1fb3BHc2Nvmcb5XcQzR+I2AeO1VnyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsiUGtTB;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABDD606A33B
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 02:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABDD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsiUGtTB
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86448194350so1986389a34.0
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 18:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735555; x=1798340355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
        b=RsiUGtTBA2RC/ZIiZmHRHGeTqiNIPquOgBADq/06t4zPaWHuU/1l7VUeFXNWIbmJid
         cmPJRfuYwv79pP1L5/iO4iAn6iboO/yFhNXModLvcizRZpZqpdNBtbV5qHUGpFR390AP
         6VeSCJUxgAMt4yme/q4JsJisnqtYDr/gJhgremLpcL4e1cTM/P1qn0GCzhjVODTDKcht
         bekL9T6OejZ8E7K22Y67lIpfrvQf7C//P+/F6u5P+7dYlCVDeXaG7hehp3dOac+pClvO
         A7j5Fq/uPqTaobfmwuGfWOAe5R+zdor6tX5n0dauuTgmuZigcwekSQIKqKu0EI6b65M8
         9XfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735555; x=1798340355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRQethY/fHhVqbJKlp9+T2if5znYFoO2Qwz0Kgqinzk=;
        b=r5ccGXFhBDJBmjk96YrWuPtDW3B1CZgXkMQEix9Z2vTnKMHejFfv9nZCNYw8d2HuCV
         rFXh5bQ/9EBZt/6oyxGafCFYMt0eLLOdTS7lkJE2AsVigGwvQdvNPcqtm20ztG4+O5cN
         rVDOSlXzlidxb0zv8PjadwJ2d6vTO6MDC/a1SPIWkjjpD8XvtnerMGpYJoTGZ60ZqUfF
         ajIPA+Kqzelw190I6ONcXFvNN7hGGZ/++/X5OxT5CTN1P9TIdmAuRhM6fa1FjUOoaN71
         p3NoAJwOwOS89KIRdgRfEMnBqhq64rDIqOrestVBTWfqur979rGdOzxF7BY+K015dj/+
         icdw==
X-Gm-Message-State: AB4q+uFN9p4jLzW3B33IbHEDVT3yQHRxW8rqnPLESubtGIJadojgzdzD
	M/ZnBErZ08Sg53FjKY/TVo1Sel/zVa90fy/c3BnRNZWzWIXULaB85zMMkqbBJGJFjZk=
X-Gm-Gg: AZFdTZc6lcq/FcTbeTntBq3LWOq9Kqtb9kCRItcOm+YTc3zPrUyNnPjwTlq1xX49XD0
	wTs3fRfJUh/3n3qRj7pSyyzFE0RsuzIEO6/mV7aOQcFZ2dK3JkB89fNtUmLC6Q9eUA811s6fjZ9
	Rhrgf1dXIDzhdNWF92FyVwDArya4EgOD7pupJW2+EK2Kix1MSYWK29KOc7tnJFhMlZzxAJ2BSd5
	QBmg9qgzvXFQaT6nBcnWlf66Irg0TMFvYPQ5MSLHpVTD+wMc0Jn13w8H63Zhn/ddQ4Jwyy+CU9S
	cpgxKCu/TuEYJypH0O3uHeodxI5p55Y7aLPOFZqbKEKhkEix4bCn79tUD1ex0rcPJnLUqvMAqsZ
	7LE59eVIS+1Nq6ZQvERrForzO4lMj3HXbPgtKmEIEmLjCCUrs/bWNELvAF02dzMYozcR+ri+YQc
	KUYiLJWE0HA5ARjl4mNpwe/hZc5E0VjuotZFyr0anCfis8fSusn77FqzzFV9y+lCR8SS549voTz
	xNw8TKyfKsdQIQySu3671P3HmySAAJVf1fFsk5jamLtL0HRSq2cJM9D6RrHz4Ro2qUhSrforjRL
	lx7ql1VYrHH9HEWh5ixg7Fiiml+MmfeB/X2ofWfdCdV1k/1SL9r+yWSr9CZRTjFWrzZ54Zpb9Sj
	BEy2p6oPccSOx3DvG/7y4CP2fZQZzIeBS+yxLUdiX3nuFkaQLurUS1sqqmvaJSiFYP6aV5lTXXV
	JNXxkizkrPPTCqqDh8JDjQadoEPsB3qJHlgCe9Q1FtT31Zk1AAQN5q56uDivqI7nlhQOkXgKFCv
	d4=
X-Received: by 2002:a05:6830:2684:b0:81d:c548:292f with SMTP id 46e09a7af769-8664ba81cccmr3024451a34.12.1797735555512;
        Sat, 19 Dec 2026 18:59:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 19:59:01 -0700
Subject: [PATCH net-next v7 6/7] net: stmmac: add common RXALL handling
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-6-7caa457267d8@gmail.com>
References: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
In-Reply-To: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allow a MAC to distinguish complete frames with wire errors from
descriptors that must always be discarded. When rx-all is enabled,
deliver the former without trusting their checksum or counting them
as good packets. Keep counting the errors in either mode.

Apply the same policy to page-pool and zero-copy RX. Advertise rx-all
only when the MAC supplies the receive-mode callback; leave it off by
default.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/net/ethernet/stmicro/stmmac/common.h      |  2 +
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  6 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 54 +++++++++++++++--------
 3 files changed, 44 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 443f45b1a925..2e0444a6e89a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -372,6 +372,8 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	/* Complete frame with a wire error, deliverable only with RXALL. */
+	rx_error_frame = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index bae4ea8f637a..bc2663ac5588 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -360,6 +360,10 @@ struct stmmac_ops {
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev,
 			   struct netdev_hw_addr_list *uc,
 			   struct netdev_hw_addr_list *mc);
+	/* Change NETIF_F_RXALL on a running MAC, serialized with other
+	 * register updates. core_init() restores dev->features on startup.
+	 */
+	void (*set_rx_all)(struct mac_device_info *hw, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
@@ -457,6 +461,8 @@ struct stmmac_ops {
 	stmmac_do_callback(__priv, mac, host_mtl_irq_status, __priv, __args)
 #define stmmac_set_filter(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_filter, __args)
+#define stmmac_set_rx_all(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, set_rx_all, __args)
 #define stmmac_flow_ctrl(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, flow_ctrl, __args)
 #define stmmac_pmt(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index d36b0fae8025..5506cc2b9718 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5640,7 +5640,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5651,10 +5651,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb_record_rx_queue(skb, queue);
 	napi_gro_receive(&ch->rxtx_napi, skb);
 
-	u64_stats_update_begin(&rxq_stats->napi_syncp);
-	u64_stats_inc(&rxq_stats->napi.rx_packets);
-	u64_stats_add(&rxq_stats->napi.rx_bytes, len);
-	u64_stats_update_end(&rxq_stats->napi_syncp);
+	if (likely(!(status & rx_error_frame))) {
+		u64_stats_update_begin(&rxq_stats->napi_syncp);
+		u64_stats_inc(&rxq_stats->napi.rx_packets);
+		u64_stats_add(&rxq_stats->napi.rx_bytes, len);
+		u64_stats_update_end(&rxq_stats->napi_syncp);
+	}
 }
 
 static bool stmmac_rx_refill_zc(struct stmmac_priv *priv, u32 queue, u32 budget)
@@ -5720,6 +5722,21 @@ static int stmmac_get_rx_status(struct stmmac_priv *priv, struct dma_desc *p)
 	return stmmac_rx_status(priv, &priv->xstats, p);
 }
 
+static bool stmmac_rx_discard(struct stmmac_priv *priv, int status, u32 *rx_errors)
+{
+	if (likely(!(status & (discard_frame | rx_error_frame))))
+		return false;
+
+	if (status & discard_frame) {
+		if (!priv->hwts_rx_en)
+			(*rx_errors)++;
+		return true;
+	}
+
+	(*rx_errors)++;
+	return !(READ_ONCE(priv->dev->features) & NETIF_F_RXALL);
+}
+
 static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
@@ -5808,11 +5825,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
-		if (unlikely(!error && (status & discard_frame))) {
-			error = 1;
-			if (!priv->hwts_rx_en)
-				rx_errors++;
-		}
+		if (!error)
+			error = stmmac_rx_discard(priv, status, &rx_errors);
 
 		if (unlikely(error)) {
 			xsk_buff_free(buf->xdp);
@@ -6005,11 +6019,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 
-		if (unlikely(!error && (status & discard_frame))) {
-			error = 1;
-			if (!priv->hwts_rx_en)
-				rx_errors++;
-		}
+		if (!error)
+			error = stmmac_rx_discard(priv, status, &rx_errors);
 
 		/* We do not support SG in XDP mode */
 		if (unlikely(!error && (status & rx_not_ls) &&
@@ -6161,7 +6172,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6171,8 +6182,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
 		skb_record_rx_queue(skb, queue);
 		napi_gro_receive(&ch->rx_napi, skb);
-		rx_packets++;
-		rx_bytes += len;
+		if (likely(!(status & rx_error_frame))) {
+			rx_packets++;
+			rx_bytes += len;
+		}
 next:
 		in_progress = false;
 		skb = NULL;
@@ -6494,6 +6507,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8276,6 +8292,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0

