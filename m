Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976272;
	b=HTrRkajExytQHdTFH8K999X3HBFedwpdP2vN2+ARd/oUvGQHCuwY4FyJrDvxjne/HPsb
	 WM/tc53hf5MCSODa/hJpNnGBLUhU132cgQ+71fpvFXbd0uySaX/gQ2PgKIVUs7rqOizlw
	 ZZfbkaJYd/ObvF81o0WzJ5JW1NyZgvZ/BX26lDR8MXiQNesGH2rgcduCNL9h+nuc/NUG8
	 Q39xOdqi58u1PAIMbZO22nDhyfQp3sYklV0IzLZBZDBUsvdMVY/CGIcWbG71epV4/W2pF
	 XUybBr/XuqrNl2ROQiUNk+G3E0JLe82v+/TT5lXkvpaE98bw7Dy5QpwXjDFwK2aHZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O6RMH66yeafT+hi1TUkZaqoruLyzUvKPToQcT2u4v8E=;
	b=DgSkzGR13EE5bcYpEvJmtYj+pCBJU+0TaGXS7wLab9vVQqGPsFL403/GGj9031vplg4H
	 Ob2cc2zUxUQWYoPMa6Zwn34ZCdWcjyFcyck9ccRBVhmyVh5ur7K2vEZjTzmNp6P4C/l62
	 fg1dRZTGYOKw6xx5EIQfz6JwLFRLLXP7oF4DcbVxTLfhEx37wIccjDG0jAVL73RQNoN2e
	 l7buXBsW1PaLCea2TL72UoO6iXoTyFqAFOgq9jCzYvpZQN6yX3GuWrQ/Jy6T2g/6ITKMe
	 xcTsHlS6nBrXWsoVzHhBZT37AITaZRUNPGYG1X7NJP/tXl97zYKOiO+K4Lo/kRo+G6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bf4ukaVL;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08F7606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 08:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bf4ukaVL
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso314616a91.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 00:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796976271; x=1797581071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6RMH66yeafT+hi1TUkZaqoruLyzUvKPToQcT2u4v8E=;
        b=bf4ukaVL4PJ7KJ4yBmdQi8FUjBW86M/KvBc/nFApukke807isVxtrgRkCLFJxgKN/B
         OzUwr8Ptkzb8sUBjNeUppa6ARgXPZhARmQoLiBidTll6rDOitV+UWE9y3vs1JVhf7Pfs
         1ZvBvAv6MoZy7SJ9YK/jgq2Ow2Qaq8+wGOGC/LI2mZ/XOZXkf5fUIMw4uYUxAKhr8tzq
         Azu18rfKbh4QwAr6zSyaAu4Ba+LhX1caI7DLcq+JUcSKXtDAuROZcuvG4A2KU8d2fHEO
         ch0qEApuPsXzceyPiDfoawvn0SrinEyKc7/TSy2tVOtRj2wUxi6LpwSgOQ/IILhyTQCl
         6nCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976271; x=1797581071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O6RMH66yeafT+hi1TUkZaqoruLyzUvKPToQcT2u4v8E=;
        b=LKCUWQazdVH4hGkhBVWvq+g+UFYz8g2ZKsnKjwF6fdxpFoITDFKZg73Aietwydvk/F
         qiEkZAKam1BKBiXMwuzxE4451USIsN+jEn8mZx2Q3mnOetRLSYJcjHT5zfoAj9uMA6VC
         q+3CX38aK6dfXDhjAQmtOF+c1CU24QJbnqTMLzlAcNijgVuFuJUBoUAEnjNRLQE1vewv
         SNpPbygIdkykj/e/lgIn+N0dmByYqPISbtPuhGNZFIyu2kPj7/fxpycPaotkVOcYR0fH
         3jt93cQUkAzuBeK9XyRfI8h3vBdnRKIn8CxVHEig3bX4J8REihkjIJwRCyRpKRCYHvjg
         vmWQ==
X-Gm-Message-State: AB4q+uEMxTajqVd5VM1F9UMwjvfhENpHvAMSVFtRPghi330l9zds1MJr
	ImKD4AwkIiXUdx5wRZe8CzkEerGiYh/KTXhv+HtVBXrCcjJ0NFlgnMscDUHGJw==
X-Gm-Gg: AZFdTZdfF10x7e+NXOzvJyM5uzuj/uHctBHd8Z1mDbu3PkG547wq7i025MwUkY4jDUu
	LnzAAHJCkMJgRlIp9wzQtZGSy5sx3slY1YQ8tJPDLeqs0ZdvKVVVDSLF6eCohWtnLKIyhTu0hoV
	HLGiR7LiqZRDFSg+18YijJaNkg7KzC31e3u/UE3vzubgLxlR/HL16AVzwqSZC87q6HjaBVajMpS
	A4QQwXbTD+OPB06RCZIQCaXiP2aSqeWwkxg9381arJV4SxIqL0pzUe4t3AOSKZe3bMjiNMvWFl9
	TCBvjhGFMXVf0m471P/LJb1Fxv/N6GabI1t3wKaYqIKomEIZV7ZroLYIyk8x3emqYGiXuJqOc0R
	p3zwCz4IixlM69JEK5DnVOL0NTLNkiWfn76ugUQ168LLJJsiKORG4rIwzWRF4rYRdPLT4cQu3TQ
	jj9IYNo8kZ2kvnMLw7BqHMiQ3m7lbOJduSuLRs3V5AFWyZtO1i+pBTnXzin4BS/RIebJxxszUHr
	ajlR3FiNip+d0YFXzx02WeSNuJ+0U0Yx8BTYGMYFWZsbQ/2V5qRS4yaEmB+8JgkutJKFVjHC9D3
	GKJrnuGbN9m/B01iaM0o1vujyts7CMQavcoG7R6wYNZH7VEaMNvY/17X
X-Received: by 2002:a17:90b:270e:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b8ba8b5408mr1443290a91.63.1796976271120;
        Fri, 11 Dec 2026 00:04:31 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2456657sm1144547b3a.33.2026.12.11.00.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:04:30 -0800 (PST)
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
Subject: [PATCH net 2/2] net: hix5hd2_gmac: linearize TX SKB if the fragments exceed the max
Date: Fri, 11 Dec 2026 16:03:54 +0800
Message-ID: <20261211080403.1140438-3-mmyangfl@gmail.com>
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

The chip supports at most SG_MAX_SKB_FRAGS (17) in one skb. With
CONFIG_MAX_SKB_FRAGS introduced, an skb that carries more fragments than
SG_MAX_SKB_FRAGS + 1 goes straight to the driver unchecked and writes
past desc->frags[] in hix5hd2_fill_sg_desc().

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

