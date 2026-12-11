Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023253;
	b=KefJ34kzCCqTwVD6XG9s6S95E98ZMc9UFoSiSMvO6MRgfxX0DCWgb6Y77XaQ52HRBdLa
	 Ai45ODPhQ9VrVqYjKykUWD/Bsd/zKlhr2xK0UXzT/h+2b6LrQCzSdvda60IM/I1FM+uEt
	 tHamuF/XgGqz7TXDIRUwWih1+5JLH4RvCvP29eWsYrEp7nP3iewixn3/ezmpC8W5/xM4Z
	 U+ol/c5yi8pSXAQL8yezEiAwjNR4bjVdxuxCOAebI081zd1YXuRHxC+qq/kZ+hsIbPKZb
	 UOT2WbvZ0sSSBMp90aPAaBwYaTrGm5E0bCnqgTklVKoXCJLzmhN7XFm/3uBzEeDwd1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jCVBMv4QG3PQw4qbPDrGcMs2XAmjH1ttsT6AJAE/XfE=;
	b=hzfH9oDnf5Ldhw39Rf7rnCHyx3eCE4gsjZQRU2UJsGbZIGoVLLn04VKpgIJadcdCQ87g
	 S/BkKfjnarI3TwXEWafDA8ETtXd+sy5jHl1CXeLHi/ztkATuEyAhQnSYo9wTOIVcBWf0+
	 3n95JeZ1AyUC7KDPU5VS9hqFMg91qUnfY2g8IeChLxc1zGPIDUEqqTI46XLGM50ra7U/A
	 Zx7K/8+PlhtX7g5CswyNk2p6wPkb2fZWxPGehMa4b15sHEZGf0JxcmK3cYcE54rVym/QP
	 SgzgEHx2ypGAwBOcSNEVGQkAapTSMto3wkD1jAMf3qgUabk2xdjTu3MF4Uvs5B7oxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMjK7yGY;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85233606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85233606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMjK7yGY
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd69954c755so1058751a12.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023253; x=1797628053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCVBMv4QG3PQw4qbPDrGcMs2XAmjH1ttsT6AJAE/XfE=;
        b=VMjK7yGYBO+yVXD0mDrevIh975odMawTMNanHaG8KO3bjwQRGsOlq9cQaUl2HDTw7G
         olKdemKZZDaM4DHNSpLd+is4BihS3C0Cn23f8AUJqzfI4YF4DR59jCnC+oovWeOCThhb
         6pAwgeMk2nUl8zvhciZUi+y6E5TRBR9j6L+FdyyKbflOgb1UIksSjFrZOzLjfOEIpYz5
         SCcKzIE/aY4lYE2RgyYIi/aTFkLvQS0ZUkdmuxuIFkkLI55GbHcCa05LlPs9eqJinoP9
         Q9KexCXrnepuuUFnozIc2WCTbDoefYxxMlRtB4YiHkE6Zru3dmK+dDL+eR7NjO95OG1D
         EFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023253; x=1797628053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCVBMv4QG3PQw4qbPDrGcMs2XAmjH1ttsT6AJAE/XfE=;
        b=FgSJEE8dQa20jWRmjbpnnlB+iR4righybF/lFq+Zi2gGv98oHZXPI7BNNoEl1QJ5LG
         72JgQQEVsmBzSfVNy6c3TKTTq4u+YtCJVzAr4xHDQvu5IVTMynngHygAxzg2ydB4rFSj
         DPA4r98Wgc0xzmRvnCmmJcGzT01hL0jzi/xE/1XsR0rLyDEFr+k3a4qWgnpwAZY9XPf9
         mO3nPjO7EXv6uN2i3SPQQFAYvOTYA0KjDOyoA2jrn8GiyIpH3Ed9pblg2qjWWU2I6/yX
         GmRZwVe+UaKuNJB9P+yUPXxfbp5G9MIvLldbQKae//dNdzI8ANUmjrfDoPOe7tEnrAhG
         tRsA==
X-Gm-Message-State: AB4q+uHWVk5bXj4IzjDSNOrOq8iE6IQQ2g+yOm5LYklAm3rVx/paY+oP
	VKjym143cwbLKJVOoItDkPyjkcsIovE0IUO4286r5vBWU9YxSDeIYgcL+R6lXQ==
X-Gm-Gg: AZFdTZejZFYmh6gs01VswgoD5JECPLNl+OSFTypk8ck0hZGNKKneBEp0QcFqMPgSjkE
	m2QOl6BicnC7dv0zNBnnj5WxrOLz5XjTUPxF1ANkjpL+q9IuQteoTyZEQXzkrHXwru3+cmoifpk
	cePTazo1ArC1UEd6I7jibTnmItWUuY72tgnpJUpNp2dwmozNrau6RY2fgzxHlpIfxywRb1Y7tih
	P5TZbGm6UOHDy0NmdZ/3MkTEepu7z5fu1yc0ZuNMwZeL4iFGep7n4qt8R44vlhSND2JeaSo2DmA
	D0PUU05h/tY3UVZW2ZEHKmLdjVJ+inIhjHzmiA/sV4iUEXF5ciNP+dD4Idh3QlYB+Amftnzm/pa
	UtxSaFpmNfjBaBtPgEbPi1fJtpUBvTWJH6A4QjS1Vl4k05+Iey8705Ypqhh943odTxRlFsgPvld
	b6FnPYPph2yUlUYQ4lwsyzD2+RDPJPhEyUGS3SIP5XZcfkw69Nc90nwOXUscTgBqWIDMjaIhA38
	Q/rZyAu6JFLomVV+uWCN1faa7VjkwoN8V8YXW5GFFXPYAR3OXPGbSOAAuP5xjItTaPJnKwwpedF
	dX52b8EVyezAWWmx8CT2bQ6+O9EBdWj8Fg8RiyFlFQauhkeXCgs0lUHN
X-Received: by 2002:a17:90b:1646:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b8ba1c6719mr3486635a91.9.1797023252617;
        Fri, 11 Dec 2026 13:07:32 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm3611964a91.0.2026.12.11.13.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:07:32 -0800 (PST)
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
Subject: [PATCH net 1/2] net: hix5hd2_gmac: unmap input TX buffers instead of returned ones
Date: Sat, 12 Dec 2026 05:07:13 +0800
Message-ID: <20261211210717.1412649-2-mmyangfl@gmail.com>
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

hix5hd2_free_dma_desc_rings() released DMA addresses from tx_rq, the
"return queue", which may be consumed and freed in an earlier round, or
leaves some buffers unconsumed from the input queue, resulting in memory
corruption or a leak.

Read the addresses from the input queue, tx_bq, instead.

Fixes: 57c5bc9ad7d7 ("net: hisilicon: add hix5hd2 mac driver")
Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 drivers/net/ethernet/hisilicon/hix5hd2_gmac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
index 12a5657653f8..46386a0954a2 100644
--- a/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
+++ b/drivers/net/ethernet/hisilicon/hix5hd2_gmac.c
@@ -816,7 +816,7 @@ static void hix5hd2_free_dma_desc_rings(struct hix5hd2_priv *priv)
 		if (skb == NULL)
 			continue;
 
-		desc = priv->tx_rq.desc + i;
+		desc = priv->tx_bq.desc + i;
 		addr = le32_to_cpu(desc->buff_addr);
 		dma_unmap_single(priv->dev, addr, skb->len, DMA_TO_DEVICE);
 		dev_kfree_skb_any(skb);
-- 
2.53.0

