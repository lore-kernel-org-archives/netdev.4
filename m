Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554901;
	b=CAwL5H5k0s4R6hMm4HVMpAd3SdjymqjLaqwh5dPT36mm1xtBLjgJPpGhFPexvEHFhC02
	 JMdcX6tgjsPpGaIpzhbOfrJ8f5GeZEAi7Bp4KeD0vNx8pKoIYcMMQdpZRCf8cMaQzL31s
	 5GOB4Zov4Mu9edREnqyjt9F/wfTkwXUP4v2cz3o0WMt5PiUSlL6Wod31+hGcqbabHLQJy
	 8UYyl47ibgRiJ69uDQV75NJubqGEapUHn0QND7jssIUV2e/0Sg3GnadiUO6fn0IN8Dm7e
	 zLJtSY7GSV4LTZKT5qm35SVhxb5rdvlVPeyA0diQcaxKmCGXXNUhbuAvO5z7LiFTpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rDtXWbjuYlNHdiFwUfNlsdQqrFKPDagTZatc7aAm2ac=;
	b=0GCNJvz1j1Gby6P6gqkPAXPb9d8xMNUGSd6GaS9vBf9/carn+ezsbqwgoB5B+lgO89XW
	 J4YAsTyXEmlxedgYLydsZKFq+RKdPBcS2klTJSviZi/62K+QWxKR0tLbZ7/pQaHYAXyvM
	 4fWDpPG8ZyCVZmtrJ9VrR0Qf44pd5I7amqf2Mk9bBCMtKojVEvJJXkaxZHpkaEY3HC/i8
	 oCQ5l/HD5NMnxDrKsesepj68oF+tFVJhgpMg7dIGjPyisDYiNlgOVeHXBMXAcb7LeB0Ld
	 QVNI+fJcgpiDJBEGj7FPa0jbuk8DdddU6x1lEPS89klyUku7bHr0LIGN99WdHMUFetA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZO8yFRm;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA26F606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 11:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA26F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZO8yFRm
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02f04a426so18814485ad.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 03:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554900; x=1797159700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDtXWbjuYlNHdiFwUfNlsdQqrFKPDagTZatc7aAm2ac=;
        b=PZO8yFRm7tddZLx7/F8jktOwC+kKcBU3jaIrew379EinAjM6kf67kp65P2eYdZIqF5
         78U6e8S1BCB7YAcfS6hBIlzBsC7AnAe1/aTDkUoDS3cD5tKX7fZ9Sc1a5mBNs96rwwFw
         db8D28HsHm7K4Hq4lSbHqBnxMAEBLFBmN802Nezd4sJsNLMYDup52dN67QoCg5slqGO8
         RyGY0PYkDnzHNvX6mGZRShQksGW0paV1Qc03SkHXEkJcqVQK6EwKxBT/8kMRyswcyRWD
         Y7S06VXlyelPG7BBWvZqi8ukn5n5fFc0hpSDm7qmIR/TlUgTAeQsHdqPwbIfifIlrBuJ
         PQ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554900; x=1797159700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDtXWbjuYlNHdiFwUfNlsdQqrFKPDagTZatc7aAm2ac=;
        b=kdovWrjAJKixCmtGzfuRhPu1+PbrI1deADDmgSOd4uhxvEDdzceYYUNMNlLbaRYECV
         w/U9J58UhSJb2XTxqjym5859kdQDfcCEAErYD3P1zQUrJ5Zth2j2ct4NT3wXZ3GPReLo
         smZyqZzfLqschkaJiSHEiT8KjRuwBF0k847i8bg5Su7bFfymtrYJgW8gMrjqI4Txo5T1
         JyLIeaQDaYd8avqEQcmtjw2bkPD5wLdyc2F/Gu3geGJ+WWbLZ/DJ0/1MWYgFhcYfs2iF
         Qn87ahffLh/jqfB5BOiW34ASa5K4QsMuMrmBzvm1zX3QaWZ5PmummjiGUOrziIY3DJq5
         a8DA==
X-Gm-Message-State: AB4q+uFMliX8n/LYPCyb79tvzPr3aRt3K8UMZidcDObR6zHuqTklKoCf
	j3snZPBL4wuxYuOzupYZnJxYI+tp6KKsHi+yrgOY9+9jKrbQrZwj9Y9shogQow==
X-Gm-Gg: AZFdTZdjhdEPtojoqLKP2MfzxsXblwotqh3/652EIZsbVOGG4/BWFa1eR09W8i9qkel
	yQFXmJTUNgUmS9K8M2EE0o4OwYcJbwKo9C7IUa7g7FfdJHgyFWoENckzvBA7FujiS1ObXITHP2n
	P3Gh2iq9/yIhW7BU4AAD8167DvYW256CX/0y9e//fuCgY4h0PxJdvdJZpSznwkdfu4B/T4zO/2b
	/6dQ1Pu92Ni1L8BJieosSbDfwqBogZy4QYcdSL4KxJO6IFc1FyqB96Z29EwlWa2ztFVPoxretKZ
	ql4x2ygwgpsbBrfDifGJLbhlIPkRcc4FPIMRHuwhHKyILsNRQxjtKtM0TP2BqeVOKCyJBFJGGgL
	FSImJLDbXxtOvOfdoapfjRnmm5ivZTDknZkHFvgAhLhXpOPWXuc96w36ud+arYyuj6ji8YdoeXA
	GKBRCYb37i/On3VZ0BKLRiWBGbq7CoaegoFgSk50T47Un62LYxE8+K8/4BuN6sdID5XZymvUgfk
	K45HTkbQ5Ashhno+GkPMpQ2CjawhUDGVHM19c/brW+m+8FPfeBc8zAo98sETwbHy1ho+3cjH2ol
	Yp8B9+7TpL0x2NT2mU0txOdIIo9LnOxa8pz1QaXx0Mcs29x4fKOla2w=
X-Received: by 2002:a17:90b:5108:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b5e0697c2amr7720224a91.49.1796554899976;
        Sun, 06 Dec 2026 03:01:39 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm12326040a91.10.2026.12.06.03.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:01:39 -0800 (PST)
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
	Zhangfei Gao <zhangfei.gao@linaro.org>,
	Dongpo Li <lidongpo@hisilicon.com>
Subject: [PATCH net v2 3/4] net: hix5hd2_gmac: release TX SG buffers if using SG
Date: Sun,  6 Dec 2026 19:00:31 +0800
Message-ID: <20261206110034.4094717-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206110034.4094717-1-mmyangfl@gmail.com>
References: <20261206110034.4094717-1-mmyangfl@gmail.com>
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

The commit in question added scatter-gather feature for TX queues, but
left the release path in hix5hd2_free_dma_desc_rings() untouched.

Fix it by mirroring hix5hd2_xmit_reclaim().

Fixes: e5222b1c3f21 ("net: hix5hd2_gmac: add tx scatter-gather feature")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 4aa5cb559d38..106356a1d264 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -816,9 +816,14 @@ static void hix5hd2_free_dma_desc_rings(struct hix5hd2_priv *priv)
 		if (skb == NULL)
 			continue;
 
-		desc = priv->tx_bq.desc + i;
-		addr = le32_to_cpu(desc->buff_addr);
-		dma_unmap_single(priv->dev, addr, skb->len, DMA_TO_DEVICE);
+		if (skb_shinfo(skb)->nr_frags) {
+			hix5hd2_clean_sg_desc(priv, skb, i);
+		} else {
+			desc = priv->tx_bq.desc + i;
+			addr = le32_to_cpu(desc->buff_addr);
+			dma_unmap_single(priv->dev, addr, skb->len,
+					 DMA_TO_DEVICE);
+		}
 		dev_kfree_skb_any(skb);
 		priv->tx_skb[i] = NULL;
 	}
-- 
2.53.0

