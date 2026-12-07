Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670845;
	b=vnURpt8VxQP24002hDwKW4T0n3AgljbxWncivySZ+y8uZjNDeuPYD5mbUhb60vG+D7m4
	 mozVVOtT/dyx5RtsbSocGlZW0ZJQAxJQqKlYx8/+VYQ9ieQkwuXRGIl0KsbUmz7pDfRUg
	 FBBLymyiGWt0lT1qtH8rjeHdg+m6g7LWJdntukBzAdgCVHY9ZpnjjZkssV2d28haWg5Rl
	 yge9h7Jre3liW2ZVxusicjkR5j+e7RnW9KuzahDm4dwyNmaOCz+sEfP1XnSgIR+gXAg5t
	 cG4dl10pGsKaaK7YiqhONPwGa+ZA8czis3E4VM9UocG3KNSB2EW+LNp18sJVLRC9FTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=18Kw6YJ96sgsMx9N/Oo097IkhYYCv4syTAAGJvAwZ2E=;
	b=2EDTIKCd3vlpIMng74g8tfkn0M/iTzG14rLyKE2YveWc/iyBO1DdI+J3SLpnadkDnl6b
	 Tr84hcIn5w/eqC6yioXO67Vd/MJV0Xg8744aVp9Urmj2c9+l0NeIXsAiZ2JCJLZtEAqh6
	 5VLLfsoZM+1XoKHZw3MbEC+HPAEPKil/GYGpvI23Ug5L7U1WosfqnP1e56bkoAtgO1Vse
	 a+cUrsRByllKbVkaIwCeG00CxfvqIg7BEupl07HzonCd2c9gCWEHpcezxANonReOV6TWd
	 AnGt2V17PZ7XckVO7QzE4GHIJKcqonprcyY3YKx0W1btvy5vF5IrBKCA2Fy1BkBDBYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuLI3rsv;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4606B606A334
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 19:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4606B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vuLI3rsv
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57e468d51b1so1580010b6e.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 11:14:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670844; x=1797275644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18Kw6YJ96sgsMx9N/Oo097IkhYYCv4syTAAGJvAwZ2E=;
        b=vuLI3rsvFtAXY+PpmMYq0fnPqUHL+OODDq0PjRRusJE/SzaZPea5ZEdx2q5HHTLShS
         A2avHEV/Yo3IZsOi2rNY5DICSmcJ/+5Jy5EFg+Q52NM4CXaYvAYFFfAOKfK2W/aSL0/h
         Yeww+qRkWLxORu5BlymuseHvMGjlzqBvqmoZgtmATyWn8exFEsg+U0P89TAUcZgK1En2
         B7MO37SOgpDOC0LsaSSWXhcLHiQtKXa/i6uivSyx9ty5cNJ50/EDwCzGMoWqGU10R82G
         kR49TEvB4sbA4iCVc7xaeelufkPJomweCtg5uA38yZLiqbt94HyPYPtpGV+xS8uL69XU
         jj4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670844; x=1797275644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18Kw6YJ96sgsMx9N/Oo097IkhYYCv4syTAAGJvAwZ2E=;
        b=Xswnbt+ylszhrdTNKkCmkmxd5kdwDQGT1I4xRsM9JLOftNto9jE49WbJsnOwgHpH/7
         7nz1e5/Y0d6TsXIRQrbwl45fP9djwLdpyhsNMfsEVggh51OUr/w/gWbE+KfNcfCCvivp
         Y9vgL4uM7pbSS6ksW5yK7voJDvgni0aE176psxR9Sxm2b/ISM7SFC7iQlgwmGMRhF7yv
         OlO02h47wLqrakUW7dT5y4CViLLjq+jU2hweveGzD5VBIZRsFgz9pvCUEYTJhDfT86Md
         797uAmRG/qt95ydVYopz5VvILgXxWvh4S/wQn50pDe4RQtdwtJhN9bwqgbLLcdfJKI7Z
         uA2A==
X-Gm-Message-State: APuU4Z+9e0RWuu4UCGqBSn/xZu5vjQWTudhe5zezHW5pYrE1KnckGeyA
	przN3JQyO4Tm1CehO2zexewLWrKcXWchdWv+IMgz0i/QBFBWPd+VWAMK
X-Gm-Gg: AZFdTZeqDuk1Qu+Gf37TCsm3oGy+1lI8qg3TOq/7WvgEAeQVVAHbJfSsvz2yD5Wu6X8
	5BkGnu7P74DdwNJ7bWfOesPVG3JAtUgZenK/5+vXw3GdH2I7JEJ7baLIwkeG5SoseBMPebso98Z
	Tpo8LFGSBU4aVR287kw8oY+xwsUOjA9BBDLHrQOtJx25SR5N9tb9r73LLISE76jYxYjEiREHYFM
	RP5nG5SQkXJQXEJzQu0ftDZ9vxIGkWBfuS1k6ytt4SdxyzqCE09RL0AIjZry/bZUsv+04BX3DFC
	KLiRG36WMFkAgdZsGHVrbHnBuJfK9AA56bN1YWljH6Rxd+TUpBXNZNTrttzyuAiIYFqcqznjBKv
	yir/yJOIG2I70bcukiuQQMAalPPZWNTi/hCnNK6MP47P7RIpEK0eYRNV/WWlD926MrrL1Fjf342
	AqOY1VbbEiGViIKGG70GuEwXBM9LTCotiY3xjhe4MK8u/4P1f0Jvz7b1yBS0lGXz0Nq0VkHJdKq
	RpmIO2Wv5qOJAjFXTtMIhdwaFDTJoN6hsZoEzxzBTGYKe5pGtLl16/mpbif6wk4Grjy14WsyQCu
	kvVz4cwB/jfiu+KIUjuc0LuaeITEigJWX1dHHhpurlhXgmrxCeDM9fQbgrGRjHtk360FSWDIJFz
	H8VGU3DuTrdoZZCOdtJqQ24e6d17eaXMu9ktaq9ojnVA1YjsKoopbgCs731S9yRudyyUjJKfqU6
	IbRcPQ7xRbyXIhC7kkHeTOUyWXXLBAGh10QjNXC6/8RHsQK1KwhhaM/sc=
X-Received: by 2002:a05:6808:30a1:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-57f207123ccmr12104076b6e.28.1796670844114;
        Mon, 07 Dec 2026 11:14:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6ae158sm7791944b6e.10.2026.12.07.11.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:14:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 12:12:29 -0700
Subject: [PATCH net-next v5 5/6] net: stmmac: add common RXALL handling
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
Message-Id: <20261207-submit-sun8i-rxall-v1-v5-5-218cf8d99913@gmail.com>
References: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
In-Reply-To: <20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com>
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
Cc: Jakub Kicinski <kuba@kernel.org>, 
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
index ae25a3f64fed..3760e77da34f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5641,7 +5641,7 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
 	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-	    (status & csum_none))
+	    (status & (csum_none | rx_error_frame)))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5652,10 +5652,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5713,6 +5715,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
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
@@ -6001,11 +6015,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6157,7 +6168,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		skb->protocol = eth_type_trans(skb, priv->dev);
 
 		if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
-		    (status & csum_none))
+		    (status & (csum_none | rx_error_frame)))
 			skb_checksum_none_assert(skb);
 		else
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -6167,8 +6178,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6474,6 +6487,9 @@ static int stmmac_set_features(struct net_device *netdev,
 		priv->hw->hw_vlan_en = false;
 
 	phylink_rx_clk_stop_block(priv->phylink);
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev))
+		stmmac_set_rx_all(priv, priv->hw, features & NETIF_F_RXALL);
 	stmmac_set_hw_vlan_mode(priv, priv->hw);
 	phylink_rx_clk_stop_unblock(priv->phylink);
 
@@ -8284,6 +8300,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0

