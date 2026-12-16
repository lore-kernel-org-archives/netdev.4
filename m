Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452040;
	b=vTCMQxCymUmi+fbh3DN+/XZhVPIm8Ls2iau2BwdjUt8phv6vdhM/GajzsJfA+WPfBxtK
	 RVChr6tt2yoaHA1u5tU9swxxDn3+6742rwlajNv2ZLt7UuOntM2LnNcU8m72G4F+3wS/r
	 V/NSFfXFwkp7ePqEjCh1vH7mTyyBe4e258EXo+NrZru3oXsURjjV1z/JQWRgT37DzxM5B
	 6TscH/2MXieGyu6NUmurmYFMAYpgI1LTvXexadiHIQNLd+6/3Ep34abHMJUkeiXfK1Ac9
	 bKTUHQ6jmGO3ZWkz2DUNr5BKJyrImpoHWbG8WcJyDchhbWCUD1gxQBpDb9093zwMeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7xpIbVI3Yp/hbf+y3CwivzLc93XF1pNtxfMA0PlG5oI=;
	b=lbpxu8CYkER2P+1WyyQwUzkFro5Zt6/o7U2IbJqUSM7+xV99hyIyNBAt8ohkjJFQzqmV
	 oPr1tjkJkcYyW057LCwkgNN2vzILQ+L+AvYJvH4rZTfp4kRjf4uUCxRghO9jfWutJAog/
	 OqHB+PI31AE58oxlPAiAkhNz8LmCxv5wSgpd+JxFAgqoD2kdc8fljmwnARy3JLo6U2Jy9
	 qCZteLl5z/0qMJ915nD2T646einnQrdfX5HJ2c9jZgKwNV6uA98v0aE0usLCaR8Sj1XOJ
	 rqd3Q2+qxXcqArY/xSx7KmUmPiMBuLwbBPgtwXQV/X7EqhxlkYQZJttXWFMSqPGwoMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m81/qkhi";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC9ED606A6A1
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC9ED606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m81/qkhi
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so1657533a91.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452034; x=1798056834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xpIbVI3Yp/hbf+y3CwivzLc93XF1pNtxfMA0PlG5oI=;
        b=m81/qkhi8lXSe5gponb05RnzITA9W08kv0gLDeOTEPgpcR2gatlvhQufRDI+smJp3j
         of46SHxvQMV/Nn2seYz5GX2X+oQldjhROaA3mPjLj6aD2Lhj+dzwWh3NtFjb+I8KvseR
         EU9vHyO0DXYtJpzCzxEgLehjzEyP3ma6NfF1GOwX4LmaRJko8VU9ONvWGNCe7uqRtKXK
         NhyaNErYVA0I9Gw1JiwkI4XKQXimiy8XVpkncVvQw6LL9e4rer61cq6YBGclw31tLSQx
         FizMjbIxO0irylvluKL5owhmOZyeAL6UJMhcIA4Sb+u2YAP2yPfhadCU6ZqdbgQ/3RgE
         Fndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452034; x=1798056834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xpIbVI3Yp/hbf+y3CwivzLc93XF1pNtxfMA0PlG5oI=;
        b=J8cUikJ3wbCy31dPRowIapDCB/8MtUvqNtqLHbyL2GulpcNc+vFZQKgixZ3SxgAYyw
         hlQiI+nFwhMyFuyO1ISx6ZdHFe0bd+4I70tucUvFEqUE2jeohC1RlzzCdlXdGrdd2N/D
         t2jKEtTT81/zB87VNOALl0QWAoyYc0w70hB1MWIBYcjVY3c5tyiRubKQvHlrd4QsDB6g
         5xGrJ4igSrcGv3TZsNezSRkMmn8cERMbx1vGaK8Dozgq0K7FCESsW5rEGw7nEsW+vkeE
         /8fbt4oGJcr+UiJYuhxTYugWtPtlMgCdL6VadJVhLhFUVv0VLlj4/ZxQC7XLq7dotMZD
         L7+Q==
X-Gm-Message-State: AB4q+uExe1Z6TNBmemf909bZmJ/xOwW/uOyl/uKF+rRkEuYTywzZo2/L
	te4H+90mWbHWF/aTp/uA3TzHNWlBT/eJW3+CmGNrIj5wVuc8eR3rO2ovk2d45g==
X-Gm-Gg: AZFdTZfHds8BAoCUxCZnLHoHS1jUOc+WeLQSnNrszoq0TegbFvKiA3n53NJkInY4oqJ
	jGm8Fy9kln5vkgrfchFFe/IOv8MP2QDIN30l/YXuX64uzEIwRkwXG0QGzIWq/sWmi8hq1Jio2ie
	GaoDk0JhNX9LM2aWMqTrXSQN+G1NhI2CiO7CPNOyNuzbiqmihHtDKXzCSyNZDeW7vXt0uc+Dj9O
	gavYqjaSoIPjSdCAbewg3KB7Ll3etuQiDZTriWtXGKxWWbfvTrR/BrCF1C6/FeKRPMOJs5eeA0A
	GzmR9s5+cyZtHNx4SCoDWsqHUOsNoLUDDiQm+mQ+NKWeupaDpMmVMWGM8mpA6FpmHtzxT/buKiu
	12clor9YOL5O6Eg2ltbt9eUUZSvUvxC3lE4pDh3xc8hCVL6cUa61IilkWDtkQLvq7aN0M9gScmn
	ziu6j04tCFrt1pc2Kxxq7I1uqBqUuHCHDMOpJgBABDBy+09lWptBUSj18E8558d301x4+RV5y1V
	/lCo0fixNnWFK8WMRn37xWdPqd9G4/O5gEc5rAKkULROZlZIfZsyZ0mSTcaCdCGhboglPFXGo5F
	ONbY9MRo8gZofRhnwb/AzBjBKWgmzxMA7daDd9GHLO9cuA/kjNLQFZxAZDTNeS1xcj9bzAK12Do
	qjls=
X-Received: by 2002:a17:90b:384d:b0:3b4:1934:721a with SMTP id 98e67ed59e1d1-3b9461a59f9mr4020155a91.60.1797452033984;
        Wed, 16 Dec 2026 12:13:53 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm6058470b3a.43.2026.12.16.12.13.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:13:53 -0800 (PST)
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
	Rahul Gupta <rahul-rg.gupta@broadcom.com>,
	Bhargava Marreddy <bhargava.marreddy@broadcom.com>,
	Ajit Kumar Khaparde <ajit.khaparde@broadcom.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v2 2/2] net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max
Date: Thu, 17 Dec 2026 04:13:01 +0800
Message-ID: <20261216201304.3185090-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216201304.3185090-1-mmyangfl@gmail.com>
References: <20261216201304.3185090-1-mmyangfl@gmail.com>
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

The chip supports at most SG_MAX_SKB_FRAGS (17) fragments in one skb.
With CONFIG_MAX_SKB_FRAGS introduced, an skb that carries more fragments
than SG_MAX_SKB_FRAGS + 1 goes straight to the driver unchecked and
writes past desc->frags[] in hix5hd2_fill_sg_desc().

Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
support, linearize the SKB.

Fixes: 3948b05950fd ("net: introduce a config option to tweak MAX_SKB_FRAGS")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 25 +++++++++++--------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 12a5657653f8..b8bc4e9cfd78 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -743,6 +743,12 @@ static netdev_tx_t hix5hd2_net_xmit(struct sk_buff *skb, struct net_device *dev)
 	u32 cmd;
 	int ret;
 
+#if (MAX_SKB_FRAGS > SG_MAX_SKB_FRAGS)
+	if (skb_shinfo(skb)->nr_frags > SG_MAX_SKB_FRAGS)
+		if (skb_linearize(skb))
+			goto drop;
+#endif
+
 	/* software write pointer */
 	pos = dma_cnt(readl_relaxed(priv->base + TX_BQ_WR_ADDR));
 	if (unlikely(priv->tx_skb[pos])) {
@@ -759,20 +765,14 @@ static netdev_tx_t hix5hd2_net_xmit(struct sk_buff *skb, struct net_device *dev)
 
 	if (skb_shinfo(skb)->nr_frags) {
 		ret = hix5hd2_fill_sg_desc(priv, skb, pos);
-		if (unlikely(ret)) {
-			dev_kfree_skb_any(skb);
-			dev->stats.tx_dropped++;
-			return NETDEV_TX_OK;
-		}
+		if (unlikely(ret))
+			goto drop;
 		addr = priv->tx_ring.phys_addr + pos * sizeof(struct sg_desc);
 	} else {
 		addr = dma_map_single(priv->dev, skb->data, skb->len,
 				      DMA_TO_DEVICE);
-		if (unlikely(dma_mapping_error(priv->dev, addr))) {
-			dev_kfree_skb_any(skb);
-			dev->stats.tx_dropped++;
-			return NETDEV_TX_OK;
-		}
+		if (unlikely(dma_mapping_error(priv->dev, addr)))
+			goto drop;
 	}
 	desc->buff_addr = cpu_to_le32(addr);
 
@@ -790,6 +790,11 @@ static netdev_tx_t hix5hd2_net_xmit(struct sk_buff *skb, struct net_device *dev)
 	netdev_sent_queue(dev, skb->len);
 
 	return NETDEV_TX_OK;
+
+drop:
+	dev_kfree_skb_any(skb);
+	dev->stats.tx_dropped++;
+	return NETDEV_TX_OK;
 }
 
 static void hix5hd2_free_dma_desc_rings(struct hix5hd2_priv *priv)
-- 
2.53.0

