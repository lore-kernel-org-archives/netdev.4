Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023256;
	b=XmCI9t8n/FM9VD2Jv05I9JKOACf6iSMd8xYyLxkr6NdtsNJHw/ykH9WBuw7e9WZrPuR+
	 xz+hSP6hUJgM5YxPa2UeDS1FkAZSVa7L9jdyG1QiVUd/T5bpzBXo1MFjHNG096ju6tPo2
	 gDd1ptPd6B8AuUI2QNvauRCBIoVvQAQplhWfBtbohMakCY8qedUIiAL1VR6uUabyq1Cjq
	 50DlC0OGVDcz7nfGKzxRPLBK3LAMeEa8TaW2Zsy+hVIhxsndegq++DDiF+DTcSfm9Aaxo
	 mXMQz7hxy1Ls8PH/4LrNZcLmzrZfr2+/GU9B8ReoxLGuu+XMD3qFxESUruPmr2CubGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DKiPz5fn3U1Uf/WlYRTpfEfa/a+f8i4w19w8s93I3aM=;
	b=GAoNMEOlMuNsh5iKVixF4TjKbJ2zH5knCU5swIo1o7PoRpIwWa6sm7n5HcKoD8pW9O+I
	 R6WHSi85WOToJmfZLjUHBPDBh47w2Tv0cbZYmGkBSGHoICiOek1GNCSFlpj1C6EIJlCI1
	 U3eOlh8RgbemSCSGtg8yQjkLZ2XmrrME91FUmpGH9Jc6ik3KOxwIu5G2GlaEPQYz4xEWa
	 2BBb3mlUoCXU87vuLJjT/BU7+KxKka7xyPuMtbmeKxJh0DXqmoHuTrROEHsWoNmQehwyt
	 o2dy7FRj/GdsxKV6bJd66jRUcvGGYo5PHLRhrM17LSTOb6m1zzDly70t+ooSPYVPqVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp3yIJDT;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBC6606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kp3yIJDT
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so984454b3a.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023256; x=1797628056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKiPz5fn3U1Uf/WlYRTpfEfa/a+f8i4w19w8s93I3aM=;
        b=kp3yIJDTnftsTOt2lp9YWNwo0f+6UFq6m9llGUyUIMm1WXgnpEr7TmwCo6HxTF3+cx
         zAWDtpW1AUXypPlIVMVacVGzNVpa+j1XWfC4z6dsvjMqITPUJwjkVKFJsdnhi6LGvqFd
         /PY58GZvXzEqMYDAMqu82TCgpo0mYCRMQQpAt8vISeoUyoD4dmcL6/XNkSVFILjn5l9N
         c5/u6xuR3qGXJTI2WVsjbnmPeZru+Vl6PVgKeYBl0fgGULuzFdTORoWOO8pSksvFgP+k
         IjTacq0fJrnAoRzsUpwgvzQHuSjv5uVMPXvftp40QpbpNvR4Lj1dkGWLIlB/jyiUB5Vg
         Vbyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023256; x=1797628056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKiPz5fn3U1Uf/WlYRTpfEfa/a+f8i4w19w8s93I3aM=;
        b=Tn2rUoZl8LRSCjS2H7IshEclDGPwCLO5EFzrUfC2+7vpSB3JaQ0cm1AMlFRTOZujFJ
         7ykOzV2Doa7SMMCnXkGlgLQeq449BB+SgQEfCL2g0rHwXdRZYPqE+ZegVemNynywTmZP
         drpNAUNXz0oDO8aRREvhsYNA51JRFkBgtoaAauCUKf9WsQWrd5gKXPUJg8fOT3wxLQhx
         uOxywlPvXM6LTHITI16TqzjSavjXAAmKoyWb3CT2eHv68LKGTQTq0MOVgYC8CPFH40YE
         WKf0qOO4M3M4HEDbsauDpqQ7SPqWqpCZqHSxsHRz8zL/YObWCi07fI44Xr5WSIbCnozQ
         wJZg==
X-Gm-Message-State: AB4q+uFZ7PHyJFwbAoyU2PLH4pv164FPJQ0YIdRU1S10L7ypex9jpAeW
	O18L9TwIaUT9k+A/bfcgrt7m2s1xxoeFTpbpHa7ixtNdPQ080BppBFQhix9aSA==
X-Gm-Gg: AZFdTZcJtrfhZWFV2t6hfG7IBGFNivTWAlr+4alTS8FILhu8ULE+jmrOvXX8BjOCpCf
	eJHTQfzIljaYnSXy0XNIAmtqOSHt8EFsyi49Qq8hCcAyyigxsHtwsGfBCWAoaOJmweLorvWVU39
	n/gocwwaafXSSWf9DYytbYkXlfnxUPwrh7HHbD33IJHi0QjVeNfx58hiPHOvpYbyKIMqwk3Qsed
	lG42GlG5g81c12Nn0Xx+RY5xisbc8rJXmgR8EGmKSOjbYQukKlxcISOSxqakfHUP1IIriSEkiXw
	XTxs4scNiJweMQoC6kKWnbrlNjQK/2ddpXnG6APHK4yaebH3iby+IGjDyjBIe0KSJ6WqMkPyPRn
	tT3n9EKvET+vSi0Iz8QQ8/SxTPqdd9RAVEjwzZJ87pKppVctnI/ETUDp5jHiOXfdaXmFM1DFyju
	KoRT0IglcMcKP3CW1IurYX8eL8jw+DiWD6MitQ+Q3LRqqa6iqBWKQaj5b5JRkQZBrxEwXyr1VMt
	ybYz6rz85VlOsaIiVSPAxovPY8Cal3tC8y/GeWFNVQYsJU4jJmfr021/un3RZCL0H0/pZOHoPFZ
	gpanVaxtnXLt6C/eqEYGga5WE3nIpJM/E1qxoxNQKa7Wflp1qok6QM7V
X-Received: by 2002:a17:90b:564f:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b8ba810a26mr3446781a91.49.1797023255627;
        Fri, 11 Dec 2026 13:07:35 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm3611964a91.0.2026.12.11.13.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:07:35 -0800 (PST)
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
Subject: [PATCH net 2/2] net: hix5hd2_gmac: release TX SG buffers when using SG
Date: Sat, 12 Dec 2026 05:07:14 +0800
Message-ID: <20261211210717.1412649-3-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211210717.1412649-1-mmyangfl@gmail.com>
References: <20261211210717.1412649-1-mmyangfl@gmail.com>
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

TX scatter-gather feature was added before, but left the release path in
hix5hd2_free_dma_desc_rings() untouched, causing SG buffers being
released in a wrong way.

Fix it by mirroring hix5hd2_xmit_reclaim().

Fixes: e5222b1c3f21 ("net: hix5hd2_gmac: add tx scatter-gather feature")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 46386a0954a2..0d4701d1e173 100644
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

