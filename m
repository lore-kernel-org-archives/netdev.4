Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452033;
	b=rHzno+u/j7s7gXWFqLnmyJmDwLghfJAFek688M/A+McA5Mdt/AIwOPYsbOrdruzKrd3d
	 ZRLHzOpUp3S9Ve4rjviKmwWT5DZvUfrJixGGxBH7q9cbuA8f4oBCg0FOSFMEybjwo0OER
	 N/NrhGzFLnqX4/NAAA4QNEipQhQfx5RxJJfAxLGY12czUQ7/x5AaPDINGSrKRjMK2c9sG
	 UWtvYoBTXA4QGPGdEQkK7RVPJo0Jf7mm1cHYRh5LiE6Dihq9Fzt4xziBpSgzksmOqurRa
	 v68qF5Cpxa6t5ABMUbJ9JJodFZDqru7gFoAxKF0RC6AFoBMp5jlGZZ7eqfovb+cDxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QOiPcNE3vkNU6WQcAQwUxkH6BQbo0heBAjiXcJDwxcc=;
	b=HmAm7SKb45AA35S9COnqN9PSGmf8DxH5oxXOxItinXIp71VyF6uiTFOHeIv9K77rOS0O
	 soNoJOl3ur1ZtzNgwRWyfeaCTYbLtfw8AkV+noWvGtPtg3LZGNYCA/e5zf6JyvoGTg40F
	 hY+DrKNcikICwUKD9OjU7T1vtup6jDAMRxj0tUKtzS1ayWz9l5PpskS5DRxODm3Gx4QqG
	 +4Ul+PcKkDza6V44Z4AI+3wmq5fg3w+jTRypRz5aF7hZ3coXKsOpz1VTotw7LxR3b7Isk
	 GwpJkCyI6shVk6xYtWksALopSvtXF9klvpFY0pdSOQxk68vMI9yt+t/fNH16dkxolXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIY8zv10;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98578606A6A0
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98578606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIY8zv10
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1168398b3a.2
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:13:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452031; x=1798056831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QOiPcNE3vkNU6WQcAQwUxkH6BQbo0heBAjiXcJDwxcc=;
        b=EIY8zv10DYEXy/qBpFk0XTcAodqCHUGWBuYzgaj6rN82vgmQHhdodK4yEDwBYxdclK
         8pEqhnFBDzvdzpP+30RBKADVVfmYLikFbFfIPCM/G4Ba3FJYPJJvr2fcseoGyL8g3/z8
         vegbHu4UkkP8pNzzyds2m/K7G9cP33tay5jmaYepYiF1+U6DxGNowzHpyVg+Qvv2pDML
         h6FRcJP9vONnIC9iIQ3dKGdC4ItuMSbj/PUoDVdTGW1d6E2pUVAUpueekB/h4pmMuzDz
         T7b0oCZijo8wO+Axwqb4NobrRQhVaeTujE7X8u6whdNuQY4kEajLjLIxkPL2Ms4a+joH
         svuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452031; x=1798056831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QOiPcNE3vkNU6WQcAQwUxkH6BQbo0heBAjiXcJDwxcc=;
        b=ciGi/suKWvXMLl/FVfjU6uQssnlnc4JYdtfkFwcxhujlOZEMgZZ8VfP+wXAh47DsIc
         IAiet9jGCXkosGHHT7EVNWvRdLGA0xZ0BbC1rEsj6qPWRXQV1yiPkqkvZq1oYtB06XiH
         3Lyik7rVOaawg2iw7w8jWml3mDiVYuU0DSssSepPdQpbCzARQMuZr9GShjtdxvFBBhfR
         BtKv820pi399xXduOr/gh1Bbh8WGEOEU/RaF3kMRUme+mBWpGJrEJ5nW9S6d8EAgtufZ
         jbR5pa8HvqZYtpxcxtTzpnTullvqz4QqPt0e5Bw7SlXxHpHGmAzSn496L+4zmYxTQGdj
         xBcg==
X-Gm-Message-State: AB4q+uFjOWwPZYdPaSKeq/pkGQmyYWZzlZy5FVzKHfDgRsFc98CdllWu
	Guk7e5wXaARovs8MuWpp7clYw//pwLzYNYW60p5cI6ysm4C471YY1iYGcm7sgg==
X-Gm-Gg: AZFdTZcvnk5ViHcfOKtjV7zMDZ3pnJx7vXROMfRUUAbQkunCda2CBu5X9G6nvRt8AKI
	KLMLBfrJI/kHHP2kkfMUY2K04vZAyVXx/6o59C0et7nHJ5cLop4RyRcw2fQKAy/d0h3Ca28MsIY
	HsWnjYd9pkh7vgtY1C01Zc84q7J4yfm7fLuiMWWTsqjQiMxxb4CYjMvgnY/QP1DaYMk0lwVo8Et
	R940Fi/QK8Cv95QXAAyyFrET0aw9rVTcSxjUIPNanQJzKwgHWjClBKMK3ssilAM1n8gIkg33533
	LXLgO+8DzQQ5FH3zvv60XFgkj6mZU6DEIQOtpNLecMJP6sCu5saGfIpXd5Zv5NMGlgwE2qNYRay
	uDP+aafIuYgOYGv2oMceIeD/+BFKaUmo0WxcikRx1Nv1Ci4OMcW+7768LVtTjXWrPPixnu1RSSe
	A7g7OwhLnFx2ZDsKICMUUHU2MiiVexLQ0KBQSq42ZszkCR2nLa8yVREyCDo3S8e1ty1Un+7NZF6
	24IZQaWFtzBgaFis2g3mKW7uvfl5EqokvYhQ/Q2FmvY0j5Lhv0reEXUtgVbuhpRF4YuV1WTAsW7
	mmdzrsyskHUklgCE80yoGb4nOSQ3g0rGjsUpEJM8pBd4gO40fZscW0u/pzAv2CHklLwYvRJgu/N
	+Ig==
X-Received: by 2002:a05:6a00:2ea1:b0:8e3:d19b:c857 with SMTP id d2e1a72fcca58-8f08e079ebdmr3247875b3a.58.1797452030616;
        Wed, 16 Dec 2026 12:13:50 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b180dsm6058470b3a.43.2026.12.16.12.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:13:50 -0800 (PST)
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
Subject: [PATCH net v2 1/2] bng_en: Linearize TX SKB if the fragments exceed the max
Date: Thu, 17 Dec 2026 04:13:00 +0800
Message-ID: <20261216201304.3185090-2-mmyangfl@gmail.com>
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

ndo_features_check is not called for every skb that reaches
ndo_start_xmit, and skbs produced by software GSO segmentation are not
checked again. An skb with more than TX_MAX_FRAGS fragments gets its BD
count silently truncated modulo 32, so the chip consumes fewer
descriptors than the driver recorded and the completion accounting
diverges.

Mirror commit b91e82129400 ("bnxt_en: Linearize TX SKB if the fragments
exceed the max"): If skb_shinfo(skb)->nr_frags exceeds what the chip can
support, linearize the SKB and warn once to let the user know. Drop the
SG check in ndo_features_check() as xmit will take care of it.

Fixes: bd5ad9c052c8 ("bng_en: Add TX support")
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

