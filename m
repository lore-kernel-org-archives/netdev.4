Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361485;
	b=P8tKMQUb5DfKOl1SuBDlsCQ5Wf2NmuQQdsEw/hotPWsVMEhJAeSDrohC/1tp4UynOLW7
	 aANl54X1Fz1jU+CrRPLhjB2nYOeJqyQw30KAAbBCAVNmqVQrX1mQTlJTYrWGsQg962EUh
	 zma9BMbRSX1eIjyMSOrnXXxgy8NWbbl4y/cTZ0VxzewJ7HR+BRKNXPoE7+I63PmHgbe0g
	 brSCl2jWi+zSyLFec9c6S8NxfjUxOZiTx/M2L5XRoXPD/cLWdcxoMdqXhbUlVMoRq0Ptm
	 0Jkk8EBKaGvXGRVAAgK5hAZIkNzFTEW0lboHMelJixvtJMwMpoOL2SlG70Qf2eleo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
	b=qjUB9CQLU8oJFcN9fuBZdoCaZNZCp2oKrEZBT/56/ksLy3hohTkOsRNU7eGueOIglS1V
	 WJqgbulOl0cZa9SUsV6zsz+NSNrhZ/DcJURCIH7sL/9FPvxFllwfoyL4JoGZMRolQZ2hv
	 8urEcantRXHpgI7CerC+N4UJN82/6XS0w6whAnEE1BMI6+Rm3kABvNTcyLstwRp9qrZPV
	 MjvKF9m4zO5vq0CNx+AMuzV1ZRt9sU2Tv1Ox5a/qi7mpnqvXVZnVDsLBeHrs4C3aKK9Ds
	 hywIM+4e1RNPx+G7nbde30DKghHBzjCQtx1hSZhlo/Jrz4BMhSJuq/UgWjfYrSB3jJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ4navrq;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AC8606A32C
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25AC8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ4navrq
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-864d8135184so614474a34.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361484; x=1797966284; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
        b=KJ4navrqgZjXHRGkrLwuyQVFmB6lm0uirYrU5pV9hQxXTQ0SS1/+rmEgLWANbtVW1F
         9vBNA/jI45vlqh/D+PJq/By9dsWu7/iMfp7kbOxu/5U/xODj74N/EmiWfFdW3N6jJzQz
         ZvLrXIt5gjaJLT6P3bmixSLDptHwRf404lsQKVnmCILvlm2z+MA4rQQSjtdtRvH/6bqt
         dtXkbsy8NngMJDFJ9xZIQ8fPJGBsSoy1EYA58rhxIV/1/uWhT6eAlPRmt8V6YMwFDp0c
         9hutEvvBBsb+uBoum9Aoc77dmU2Qw7u3BODc5UzLypX2siezmkqC1edb/J7AqEDtrbzf
         g1lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361484; x=1797966284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XjF0QigsHVO7MYhfCQ/Ejqyi0eRj1ZPXviMUeYvygs=;
        b=z/5QKz6/GiQM0rB7BOggbCaHsF1i0cQLRO3htwSrzdDZSGTpyBYdwRLkJ/NgYNMpMQ
         Ac/6SyP0xJRwQ5Ej0RQlecUAdjBx4GqEhwQAytLhQrTsHXARFOjpjYqnkELy/4ZknwSa
         bm+SgwzHqx5tUJNOQtKmyxCC2jYzuWq8DZxdfcL7ZLlY2jNx7Q8tilPDJ0ZUlAZLAj1E
         5AfgO2w+p5G/GQUw3zt3L+Xf9B0OrJCk/w/zRvfDuWUfiz28vL4dQfRQFZDI+g5f7mhh
         FA3e/ADjQQbyR5MFioxP6g16jzPPsvwL/A2Z9KJngwoEcOmPIxN5/op0EvsJQbLrS0rt
         j/UQ==
X-Gm-Message-State: AB4q+uFHJs3Ki26ZQysEbbmILqIlvgwVZqrFDuTORubn22/keuSq+HGa
	xN1cjEVoLTO+J5dOr3WaDT7Ks2JZORzcGseN+V29hId9rWU8w6XgYVgb
X-Gm-Gg: AZFdTZfPmrSkZDR6Ozi9Y18sPXxR1I32lM48LffuxVaerzUYILqiWuaPVwRvXvWng/t
	SdnGT846lEi5DBlPPsqEwRIehTCo4/sjsif8jP4sWWb5v8pFSMgli7pSe4/DxLUrYeWSAdWA3PJ
	SpOuQwK/DngyOdv2MiIvfRJPRfuCqaZWdZOHDmsQPKt65v01MBq1Vry5kZyM1c6+6JW+qDr/YqM
	OBmOKU/xgEmepw41Umb6FXHqkQFrcvlWIpmBYJsbtoITzSY4VU+yrF+noc/aeJ4Qj24cy3SvJXG
	K/vhua76K64d0IbKfLr/I8IuB45un1VL/PYzV8JYzl331D23pWOlqd+0tXcGYZN3Qk23hIBlbsM
	JPHLa+O+HUrmCtKlqffonREuVDiYS4gaoCb46n7zYyxCZWLBIKVW0B9jhV0W4h33gAElufMoFxS
	D2DEDHWvOZLrS4R4D3DmWw0fooQg2qd/r2AhRn1DQUXnj0eEOm4UpyRR3gEdhm/ivpMGF9vaUvW
	0oQHzhf2Zt+HiS7CTPkU7CzuKox4Nf8U8HDhSO4g4G6wIN2jitPp97PlqSbUB/GiWdggcvPQRzD
	irecyStboizFNe54Z08OnEqJp9BNqKIJf4qCjlT9AW+dhyiMr5n8Z2n9jFmnXRkW/0MikYL5fNh
	A2js/a4kHtBcC96m30kBKMtDUs1eGy9gYIrgGzZJEpdTf45hzYPsq3T9vS80r9Pay1RYYcs96RL
	DbUdhGhjFRo96xFoUXYLVN1u5uGCeGcVuS4a5wYTfDDBgUwEclWdRD5WbwvH8/uG+nXTBx6JMsi
	O2K
X-Received: by 2002:a05:6820:c3ca:b0:71b:d05d:6a3a with SMTP id 006d021491bc7-71f5c9e1338mr38657eaf.1.1797361484005;
        Tue, 15 Dec 2026 11:04:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596200ed8sm2800746a34.24.2026.12.15.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:04:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 12:04:34 -0700
Subject: [PATCH net-next v6 6/7] net: stmmac: add common RXALL handling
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
Message-Id: <20261215-submit-sun8i-rxall-v1-v6-6-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, 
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
index 3ccd84fad2f9..e6b630713a47 100644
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
index 7ee5a25e36ba..1698cba1bd8a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -354,6 +354,10 @@ struct stmmac_ops {
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	/* Change NETIF_F_RXALL on a running MAC, serialized with other
+	 * register updates. core_init() restores dev->features on startup.
+	 */
+	void (*set_rx_all)(struct mac_device_info *hw, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
@@ -451,6 +455,8 @@ struct stmmac_ops {
 	stmmac_do_callback(__priv, mac, host_mtl_irq_status, __priv, __args)
 #define stmmac_set_filter(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_filter, __args)
+#define stmmac_set_rx_all(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, set_rx_all, __args)
 #define stmmac_flow_ctrl(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, flow_ctrl, __args)
 #define stmmac_pmt(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 66de29f9d590..fa17ede76917 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5643,7 +5643,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5654,10 +5654,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5715,6 +5717,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
 	return (struct stmmac_xdp_buff *)xdp;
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
@@ -5803,11 +5820,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6000,11 +6014,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6156,7 +6167,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6166,8 +6177,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6482,6 +6495,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8267,6 +8283,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0

