Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192768;
	b=hHZjL+o40kQtbGEGgOTam/s82EFY4CFGDDzjoNiyMsmjhOMoAAMP+LZ8r4NMLh04/sc2
	 rR5y2eUbyWoADA7INXKy7ZDYy1MvLtOcIBncyGK3WL+yvzgPkCbjEMhCzlsnIQu42+053
	 jHV+N6SPFEnceeTEKVuoJp7tjAznD9V1nj6w5+mAaOmXSYpiNFmZ99ExPmwABvIJbUkBZ
	 +jbYeFLoEVlS7BHfz8sJwWbSEBrqrN6cEqQqVGKDJP53mkqFfRZ2CuZV+XjLHyFdM/imd
	 b4ihfAYlLdRpHTCzgGL8rPfHZgRzwzX6rr+44njSMEJRIx9ZKiq3ffcbOvVIRRsO+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
	b=H5oruUwaWNXEozESOI7fqdMmwZHSKznNmprkksDxz+Yrb/ornJMNYel9U1DJdAnktMSb
	 8zNYgOUor8mQnyssbdF249NyqVwxcATcmGOXw1KUr9b7GNE9o6mAbjwP+2wBN8o/hKPSz
	 4HIZj+yzrRsvvBCq5NqqcSJ2KJmzhPqvNs85Uc6p/YOzBzosdf+nIu+2zpWruksqu3IyV
	 gUeHHeQGSjmgRPReUDqT0T48S8gYqAPSZpn0ST3W9b+cRvfkOyG29Jce8euz9aJ8A4gg2
	 fsOF+VSGGn0eHs24ywPUO2DyZUOJXnpBWEynb8qbjOOToSUIAPvlZyU/j0F+t2uo8cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAWsCBiE;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE96606A32F
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 06:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CAWsCBiE
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4cde045b023so3090653fac.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 22:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192767; x=1796797567; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
        b=CAWsCBiEbY5JOcM0YXwFgvoZQpBjmVpQBfiQDEoNEp7JPqPU2/iIAHGZbbGXwm25nR
         5suhg/uoJ1DBAbXEAogQo5F2UChWSIzV+OFtyY5N3K72VBSmpmdDbbXnwaTsPkH8VvF7
         77SXvwUWPLmladtJ9XUQbLTlHcHDVR5O46safcIOrJIyTWloQ/Z099AhamRWsp3XC0/9
         mVU/U+amXCKp3dZaxJFEI7ECUrcoHZbK+xU/rTzbmTMMBDbozXNrlK3zgHINHYS+1b/5
         PQuoh+yB82DfKXITNEtV1kFGD+XZtvGof3+MgYPoDzmiAxUfboaukGeCRE1fplQDRcjq
         CVRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192767; x=1796797567;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wed7YN090XJI15BSLSspXyr4CEJasWUhNpVfyB1hb9Q=;
        b=SWsz8AxUPN3vhALloD3EbnhRjTADqB+vwhDmtQCfM5CEhOqEfhC/j0HWovX1o8UfGP
         VoodgYy91fNaoaaa/wTlKWHk51tDGqcQh5MoK2BfOq1H96BxQY/fecGilQPzqSkH1BEi
         +vJDeAdTjoYeaZAqeyFV0EMmyyg4+UgdPOfMS/VhT6nHiOEVM5lylrYSluQYgd8aSept
         r6yl9RR0toSvEh5WRd+0ZK3/1JBUMsB1rRKfOj7Em8RIkP49EvCj7J+Eu9ha3FEeSnih
         XS/xMmdRHnhClDtBGzMFadTrfn6I9ntfVOjPixpkg598k2zT0d59xK73FoaAmIH9NpDE
         B9XQ==
X-Gm-Message-State: APuU4Z9XxJAE4TBhDl0WOcQmBiNNzV96bIPERNavkcSSeqHLWxY55arR
	+W7BtyrI4/NqIe9r/kTtaOCq8qhPvNsj9jQ+7CNkppsAN6oy0QARUOkQ
X-Gm-Gg: AZFdTZfePYlHZA7/p9uHHP5aYMET0bJbfAig87iXDkCcqhTHvYL6+sDsOpkbJHvypFH
	JBiaDCc+46NNj9fYCwJYHB6E8kv8qnbTbSvX0Jtl3XygfyyqqqS6gng7Q5aAu0JQmzShKdH5/H8
	EUjSOqpz3705EZRQXSgVGfmjWzZ2UTf5xZyGPC7HHZ2jC1vbOG8HCQL5GNY6641qrImRj4rjm5U
	+FqA49xtvEDxlABbGeuToQldQocq8iwCTQtZyRq15x9//vM4mL7wFqyWb0br02kDrYuev/v2MbW
	Jv2tHCX2wPk/vN00I0QiaLdctAnrgEDUIyiAA26ZD1+fyeYR5R3vGwqEpUT0CCfXjLsP86WVSX2
	gd1YccJeCxboW5iPZvSLI25Ayhfpo/OBWZZSUWd9cNGmwamYMkKNdEyV9jidHlhBZb6YYn/JSfw
	xyqtOsm99UXyugLnpgIDyCs75AcvGDDgtiIs9CEeDPd0roJm6un8XklLdLE8RpCd1A2FrPdacik
	N6p5K4iKKp7Ed1mJf3L/5aABATKK5fNmqC9tJwFGFFH2IEJNZKhjNvLwhkhMHKk2Wul54416Epw
	VkxaV1YzzhRn8F1FUnmr84YF2u3C4uv8jjgENNYQLwGcoq/CBaD6CqEJy6o6OKXYKmNavpPqQFV
	keFFtWgL6w3IKbOq8XjpFDjC4RNZJ3lzS+vX4IH32mMUyY9fQO7mbTdirgny6yHwJfuYEefrJrY
	WlZv3vKbeZo+/45fsdKKZ7aAXKaTkeSN1yH3CQUEMguqK60An5Zln7lQ==
X-Received: by 2002:a05:6871:5d18:b0:4d3:7b1a:88ce with SMTP id 586e51a60fabf-4d37b1a9334mr12575696fac.54.1796192766704;
        Tue, 01 Dec 2026 22:26:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d766sm33499846fac.2.2026.12.01.22.26.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:26:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 23:25:44 -0700
Subject: [PATCH net-next v3 3/4] net: stmmac: add common RXALL handling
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
Message-Id: <20261201-submit-sun8i-rxall-v1-v3-3-01aa6280e6ae@gmail.com>
References: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
In-Reply-To: <20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com>
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>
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
 drivers/net/ethernet/stmicro/stmmac/hwif.h        |  2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 52 ++++++++++++++++-------
 3 files changed, 40 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/ethernet/stmicro/stmmac/common.h
index 706feb7bcbed..ab959ee3a5dd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/common.h
+++ b/drivers/net/ethernet/stmicro/stmmac/common.h
@@ -360,6 +360,8 @@ enum rx_frame_status {
 	llc_snap = 0x4,
 	dma_own = 0x8,
 	rx_not_ls = 0x10,
+	/* Complete frame with a wire error, deliverable only with RXALL. */
+	rx_error_frame = 0x20,
 };
 
 /* Tx status */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 9ea76de030e4..81c8ac3756a7 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -354,6 +354,8 @@ struct stmmac_ops {
 				   struct mac_device_info *hw, u32 chan);
 	/* Multicast filter setting */
 	void (*set_filter)(struct mac_device_info *hw, struct net_device *dev);
+	/* Program the MAC receive mode for NETIF_F_RXALL. */
+	void (*set_rx_all)(struct stmmac_priv *priv, bool enable);
 	/* Flow control setting */
 	void (*flow_ctrl)(struct mac_device_info *hw, unsigned int duplex,
 			  unsigned int fc, unsigned int pause_time, u8 tx_cnt);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 70157efc2255..8102a72c52c5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5646,10 +5646,12 @@ static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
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
@@ -5707,6 +5709,21 @@ static struct stmmac_xdp_buff *xsk_buff_to_stmmac_ctx(struct xdp_buff *xdp)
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
@@ -5797,11 +5814,8 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -5995,11 +6009,8 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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
@@ -6161,8 +6172,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 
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
@@ -6462,6 +6475,11 @@ static int stmmac_set_features(struct net_device *netdev,
 			stmmac_enable_sph(priv, priv->ioaddr, sph_en, chan);
 	}
 
+	if (((netdev->features ^ features) & NETIF_F_RXALL) &&
+	    netif_running(netdev) && netif_device_present(netdev) &&
+	    priv->hw->mac->set_rx_all)
+		priv->hw->mac->set_rx_all(priv, features & NETIF_F_RXALL);
+
 	if (features & NETIF_F_HW_VLAN_CTAG_RX)
 		priv->hw->hw_vlan_en = true;
 	else
@@ -8276,6 +8294,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0

