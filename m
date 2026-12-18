Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624990;
	b=K3y1cf/f3zLEM/It2nmXmkYsUuVrflUP0lptMclwu1tIBK8iJ00XIyqNfiZOvJJTgph/
	 +M7beTQ2NCjiaS0BSQiCPQqJOhzxSxCHGw6B/NpV5IatTpg9pZuznD0j94iFlWuhvKMXl
	 aqWx/b+VyF/3MPiO4yiSMsZMMJ3l/TKIGz6VDI75kxbeGJyMIKO74PgVOXf5sGdL/hI90
	 XnoEqIeE6zuQVBQRe9BL9l0M3sPveXWKe0sGiJFy5BjSh0YDm79h0Rt3k7at2BfQiCdcJ
	 1uTGgbS1uJz1HCbfUe51fJTBhd8Alko2cpY+0R3x22WYzqrToWMTX+9ioebLvoTRHUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i1Se2jLgCvqhn59BmjTCHwGPq3fcokSFbbpFiRzxNCU=;
	b=lFrtmywYEAkhWazXyzQ4/BTNbeLKNMpeDFvVvEaSJu+GcgokntcC51Q6oLk/0UQZYT49
	 RwOV/Y0QbBHYzAODd18YQbYph45SQXo5CxmfTB8G0uqorT+Zq2rylBf2iajhSYKbjkP+m
	 qBf9ActPTvl/Ky1no3SbovdJH0P0N35Qi71xl08NQOcIJSG0/IN698yHmyqPPw/ZG3+Bi
	 Yv7unLoWM6SRdeHgG0OulFFlmVMqeptxE8FvAW+LCwqqx/AkKPZBRQ8kS5TQCpa0PHw15
	 W8xn/Lto1lsgCLa+WQH/VoshF1hfIc1cV6yIPhjls0QP3p3N0cyuUzDHEA8twf6EwbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StkxD7TQ;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5134F606A32D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5134F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=StkxD7TQ
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1193595b3a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624989; x=1798229789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1Se2jLgCvqhn59BmjTCHwGPq3fcokSFbbpFiRzxNCU=;
        b=StkxD7TQOtd7/LQgNcsxIA7lt73wsX6F+bzNS/HaRx/rJ67Xl432jZhKIEuP4Z1anU
         lzKaQ2Ht4kgGlRyN0rG2DmrLGy23ribMf5fvhuu2iua4RZosRMSkDFfJ1foDZ3teSv69
         NienPb3nguzUAyJ6lUtTDjU6y2laqdHkErvWPklc5hVmqAi56k6etLHQs5c18wLf5TZn
         od6jdQVXoR8IRZ5ptf+GwfDuPwpx35bZrKEj7Jd7X7SSRs3KgNXqZ3sZINGEYCT9VcFA
         7DiZNdepkOf8g/oD6ZN4SatW5tTABNRTJv1pyXs7FLkS+JfTAYGrg3PwjCmjdTDBjg3O
         I2hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624989; x=1798229789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1Se2jLgCvqhn59BmjTCHwGPq3fcokSFbbpFiRzxNCU=;
        b=0lS5yvQgsk6WwrNskX9bl9+jyB1MyqKwTs8hbq3wsZ0SChrbQq2AfgRKfv/wMnjNRn
         RlAk+m9RxbaBAv4AEOLTMKKaqkDi6yx7YZSywRtjJsPM9h/s5WqJzrTkkz99NshQ5c+1
         krLNvLhxja/Z9duCutYiCaIuTox+7EOeBg7HKC/i55eGGD/oOm0P7/jUA7t65N/FPQ4V
         IFYZ66J/rCb58dvTi2d71/93Yy0gF0ohrY3g4A/+A0/tOqt+jij2DWZX8tlIOyPwDHK5
         KwH7mbE2oEyEAHHxgXcBWipquelVoCyT7LEwsuNjpFNUKCoLDY9zRjjGBgRwnGMBXfgC
         whgQ==
X-Gm-Message-State: AB4q+uFFTH7aaZkvSuukSUEvPEY5TZBskQiLGCKTxQyCfs6vaDwmfCQ0
	L3riu/qV57+8Qb0Tl53K/Y3jjkrG+LuoUkNxK03h+i8qSUmfUjV856Hocapa9Q==
X-Gm-Gg: AZFdTZcruKjaANmhqyOFQbM1fDnmH5pRs0BKUdy7YLwqO+zAmXgJXq1bqACip2QLtnc
	3cu0D+kqlUP6d3JTm4y+Ownu25tvcx+LQN1zCzgGGKNasz9e3PwvHPZWZaHhN8Rw3iOmDQJZ0UB
	REUHnANmLvvm+jUbca+3PjZrt4SSmRgLItO92jkqgpXmFalrGH7Lc7yWFMnEO2QQDF3lkjGm+6G
	rKPY/EYRYiGd/3USet0KtTIwZ1adxhMAXwSwY+nUj14bSnVi9hrxXAnknnnMT3PwVGpJxMDz42y
	v47ykI/27C9bVs9bD0sycPfXKg9BfyCQcoSBtHrXM58/osgKaRF9qINWhZEUmzn4vh4AdLJyyiO
	Czn5gUUnzqfeE8aXtaJjeTwYqZ9GhAJxn7AdpojSFpwxiySHYRnmzVmUeAb7t1S4FtUJgqKrmIj
	xrSJZnUSuigGwU7tK2V1Jc4iF9+4qlC1TD33FUazFOci+w+fWdQ0sIk8wvfN91oHMwHWsGGTahO
	Kdu00pYJHgCrutGa3WPXvQuBOglB5wRh97xQ8dfCm2ux2rJwmPBc9+FFHCZO2/O2A/PDyNXB5ks
	6TFAuhYm+f/8tw5Lds33P2Xs6+u3VVWaozPGebH3bYiadhvUyvkCC6GfwWmV6goR+8ifHN3FRya
	9fVT/Hc5qNr5Vwq0d5W/jJL4=
X-Received: by 2002:a05:6a00:2e1c:b0:8f2:4229:353a with SMTP id d2e1a72fcca58-8f24229363emr321799b3a.2.1797624989287;
        Fri, 18 Dec 2026 12:16:29 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22b252366sm2552367b3a.19.2026.12.18.12.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:16:29 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Jian Shen <shenjian15@huawei.com>,
	Jijie Shao <shaojijie@huawei.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH net] net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max
Date: Sat, 19 Dec 2026 04:16:09 +0800
Message-ID: <20261218201612.93817-1-mmyangfl@gmail.com>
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

The chip supports at most SG_MAX_SKB_FRAGS (17) fragments in one skb.
With CONFIG_MAX_SKB_FRAGS introduced, an skb that carries more fragments
than SG_MAX_SKB_FRAGS + 1 goes straight to the driver unchecked and
writes past desc->frags[] in hix5hd2_fill_sg_desc().

Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
support, linearize the SKB.

Found by LLM. Not tested since I only have v1 hardware which does not
support v2-only SG feature.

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

