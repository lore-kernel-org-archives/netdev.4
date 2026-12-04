Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351883;
	b=wyWF9D1+7yyLl/tJllifM67k4C6yJKvYQz+/2BRW9UGU4dLzoYmSCaKXLAMV6tGsGSF/
	 gAwE1CCwC/ygM1jvozExYCKWaLQPwdHWJLtrE2kLBF8zX55EJYoUyB6MUOldLNtuFkWkc
	 /mtuwyaUi4XqPR21S45MPOZUZbpLZHDLuzNQwf7TTCAig72ZWnWTiKGsROoBTr559cESw
	 +q/xKBpjjR8kIXbF52R/acqgjz1z75h9Nqj97ZQwbc/R02MfvarPZ0mqe5CpBeAqE4xOD
	 Rdzwk61a8fCJ+9VaG3j04rq7afRFEKn5xJeRGGTFVm8Y5O0+gsVoHHoKXsX0p4IOImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
	b=LTJOSHzvidVFGBczTVegl1+VTblpSpdyTDXYq6qYjVrQUiJntRMwteBPle4CrIu/fnxR
	 Cw+YMd/C/ZTRLcRudPe/mhkTich4+bMLoh7QyOztoSLx9vFfu8Um0BBxHwxbadd22sov/
	 dp/PR+iaBghEAAT4dNatF+JkZNUfAK3TFKIG5bWTMptAk1XYj2RJ4+4eEQIfATDtCbg3h
	 Fl3CEFHsA6GJ8w9u4sUofFvlUQszBr/V3/CYPqvHk1ORNGueRS8+VTr0M0XieXsQR28tX
	 qF9qRiLN3r53APGyLR4g5ZmoQYjuHp2dfpegpkvFMXwPNscbgA5n4zXKETld7+gFy9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oN//4o3v";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E8E606A688
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 02:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E8E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oN//4o3v
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b76e3c8cso234480a34.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 18:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796351882; x=1796956682; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
        b=oN//4o3v947Fsy9fscwloTekCekaUBtEP9Xxw5BPwFVezgI0h33wyuXdpgXew+FFTF
         lDB2bV/PxL8OyVAfXzLCSpJI0k9bTyO1cJ39M2cBibbvs+bm8KClldNaub6neFzpq/nd
         VpwKyTdryJm0ag4zyEHmGZIRGnsfRIeKhXJL7zT3hyZM4bv3mpT7Jwwezy/It6/TViEQ
         968XPmPrHlTzCbYJO3Tjlq62ralrLDwDzDqQyFkdFEY4a5qBaKPS9GCQYtC+aGPDbK/g
         1x3wN7Ec/dmfIx9FC1EPia5/Ef3Fkf4QvG97YYEq5+49LXcAQ0KdoFPJ5AnqXDf2x0hK
         ePbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796351882; x=1796956682;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dI+TzrwaEcuR78RJYSGXzBKfYI0MWtV7+Rf9VCZn1rE=;
        b=UqAf5WnBjN6SUjctruF/QMahRlJgYpc4HEk1ExDWDpErU501+0RK5ldv1nAN5Jc8Tz
         7sp0DTsb4c040YOdNpu6YdVJ7yNpJGIrDIFqSoXE1bYSw65FfUOza74Nxh0/yZL5hqFa
         EjNyQdNw5jbbn2DDQK+c1FBJAozh3qiaVtXPDukSP18QUeKOtdljUA/Zd8Jm8IxXXP89
         aFtBW7+8+OENozjDeMsGujkJ4XZ/ZAwu/dtD6HqbPf0YJSNSfG4lVV0WipqXmodPlMK1
         FThAa6sPPc1Av1VLYPIOOb1QasrPSXCCbrABk8sj1ROQmzskp8AkI2EAbPxZ4+2mPmqK
         ka1Q==
X-Gm-Message-State: APuU4Z8cBJj7ftZy18cCHcT+Yagifq5m06q/UxUI0eYQ0e/LW6EaduDu
	tvYpCppBaso975Y7nCE0NY+j28bJB0sEjlB/HFILMAxL5Yf4s+i2EQ1a
X-Gm-Gg: AZFdTZfnzZwXRwCLoAYM8GzclNX5KFAC2+lWhVhLwgO7437pmuBgRbCS0usf5XiOVoL
	5fyFJhY+Ee6qSCc2fKvZbNQqO1fJqvNcDiDRm8fqXFraLXqDtDgfoom6HuH1T/3rrgzVPmRvroi
	XDvgGdSFZbK0oqGYoTC45yHMjP3w9ZZ0YBh4FVUBZhfa7Bdc4rkDVXt9wjJY/Cpw4s9zi+p6zlL
	3Yq4H0eflohzKBaEiFFwWmhxwEmsEeT5vqQO5zxgTNTAytHop41PvFIhbgbhLUViRCrbT43BCi3
	pQ7irL2kwSBAxWrUoE5Mu3BRkUtwon6rjY5aykJcff+y3PIkswTr1keJemyck0cTlL7XcE68m6m
	nsbwOaxwy5jxo/e2X1+LloXOMgZmH/S9RY3wD8QlSRJZhxL8gnFvYNw742oT9ajOLdqvJbQte+j
	blUgzmB/IU+FzTf5tDbehQDyh0IxDNvtEide5asmfxi7+QYzjsAc9/7VDZdDJriOehFfM3SXZZ8
	U4i5UEtqV64eyB76Dvj0OmiyXFJHCw8Qc81ebN+DH/UUDr2rMsXsJaM/CYSduuXBIVG63MkkeN/
	/eOPiNJDnh35G3pfh4Zi6mWVgylDlmQHqrj4/b6XVTO+B62NkBu+Lzp6Vt5V5e1bClzcG6GZLcH
	WYHF0+SxzJxBzwP31U1lXcCJyXtZZjDUqziT7Y15ulAGjyp9kreiS8mIVt0YYApfKm+R7l3zYJU
	/GxU1pT+qQnQfwCVR0whdBPZP4woKanihme+TV53jllLRvgn+biM/F7Y4=
X-Received: by 2002:a05:6830:349a:b0:862:bc33:da97 with SMTP id 46e09a7af769-863f891c591mr761626a34.4.1796351881773;
        Thu, 03 Dec 2026 18:38:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm876971a34.22.2026.12.03.18.37.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:38:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 03 Dec 2026 19:37:47 -0700
Subject: [PATCH net-next v4 4/5] net: stmmac: add common RXALL handling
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
Message-Id: <20261203-submit-sun8i-rxall-v1-v4-4-af22aec6ae13@gmail.com>
References: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
In-Reply-To: <20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com>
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
 Willem de Bruijn <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>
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
index 08de79107c50..91025ebd1afb 100644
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
index 6849b58ba2f8..5f910df7f765 100644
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
index 99252fb83675..842d6d7f82a4 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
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
@@ -6468,6 +6481,11 @@ static int stmmac_set_features(struct net_device *netdev,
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
@@ -8282,6 +8300,8 @@ static int __stmmac_dvr_probe(struct device *device,
 	}
 
 	ndev->features |= ndev->hw_features | NETIF_F_HIGHDMA;
+	if (priv->hw->mac->set_rx_all)
+		ndev->hw_features |= NETIF_F_RXALL;
 	ndev->watchdog_timeo = msecs_to_jiffies(watchdog);
 #ifdef STMMAC_VLAN_TAG_USED
 	/* Both mac100 and gmac support receive VLAN tag detection */

-- 
2.53.0

