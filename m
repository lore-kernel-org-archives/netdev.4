Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491342;
	b=JiZhT6ADZYc0u1Hqpdd1TB99nVx4mD26q3jFJBj1QpjYFp1LCn3Q9fmMRG+xrSjJYhMj
	 F+T/7RJa2HwTmz7wtscVRFzsDoumr5LHJm/NggUrWkXDGIGEqpPITy5z5jWiJtKJkNsKd
	 zPN6qgCHsCeFA0kn5XFgr2OTGQRED8h+5jIIUJSaCplz+U1laA9H+ynROlIx7jk7ZbNdy
	 0NZWuw8O1FI28T+pF98ysMc3cvfd+rl6N+g10rib0B+NN1Hkd67hOweh+Qgr0+h9+PfCn
	 gX3KSHOaYBQj5kyFRL1kblJteh8twj4vZwDTWJA7s9xwYQWlq/dK1LeCcJV493BQz7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
	b=DErm0xGO5HT3J4SJCbD6erOsw2i62sm51fGL1vLY/DYx3p9248/a+hFwH9kUl6cmeCd+
	 znUDXlbM9n344m+9hFp99UxgqljjLqFsNrZSLFgJPf4FBTdtqRNArTxm1pVF0AhnuRYyS
	 hDK+I8zlF8MwVGxSUAGXcHV3nIQmL+HgptQB6zIp71cqI70Bg8ChkuxYzzeoUwNfWkGZ/
	 fA++ympP/Itg+4b+gmKeTlaoCsxoIfq+28e10PMd+FNF1UqZW/fryzgM6Ow5MO8mPBBz9
	 OxFWwORjuV4X/rkJwyPNCVtMLwEDIpqX2r9i/Xg/YcPamqPHD6QhnDlw7eTz30QxsHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4uRb+43;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B662606A32F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B662606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4uRb+43
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1259686a91.3
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491342; x=1797096142; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=a4uRb+43b/fIPSpCUsoXyWNpFXBIrcXNVlTADhU5D8pFLJCDgUZJR/IdQ8WYL2DU/o
         cfDx8Xel9ZD8+2RQJuQPlGhotKX37KRK7JBa5Tr8mqwnUq7qYv/tClf4EdvAbv06IFax
         llBjm/ttx4yP0ESUZkapQ2XGiTjWG6xq1TKGPifawQ7k52WL19cIvmybrHL+paiKkjaw
         ympKypcJ4RqI8xzdlpPIMCEgFZkbewG+CIM8C0W/aQnt5FdPd/vnxJpRImds5g2tSyIr
         2dd5DfsjDBRbbMtzByVcFnH2ZSxXYY5NLtrsW5sbFvVj9EbNft5xZMdZwL1zvs0T7NcY
         wSjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491342; x=1797096142;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nzL1bR4mvr1PX/KH4uQDg+/LklnlZh40Fvc0cW8Lhlo=;
        b=wIzJnutQImUc2Z3ACUx+WeSek9FqMf3KRqFZ/RbXp0Ni8z1HN4d30lJUTrucxvK3IG
         x9mixLaIxqtSQbY2GbrXKxwskTTZxXU7sxM2u/cUKab0I3Heu19ykHd1agJ/AYhMcQVf
         7RDXjx59KPV7+s7fPHiKchcLeFGoCO6okSTrhnT0vK76++k30ryNeIjMfL9ovk5ckwgi
         tbq4NapYiPE/yPj9nS0PSIMbMwVhNOG8kgnBaA3WmWRNPmddSedYlCzICKq5l8ZcQTnG
         /kxNys9AUpI/k1A6z4EJBHmH4j8gzE3FzsQQ88fDYo0OOO2UgWXTl7PO51YoDYjr9LT0
         2kIA==
X-Gm-Message-State: AB4q+uEgd83xCjndX0eBA7+n5YM7Cw/zz7XMBqvdMkmLqMeEyemWGgis
	d2zejB4q+Z7WE+brXwQAjePuFi164b+LWahRDNIBEH05aW9FykB8P3GS
X-Gm-Gg: AZFdTZdGofhHw5YecZDqtY/5ItKNcoNrh0MmstWqmIEMszFJquJDym7eCQKotMgQgTr
	dzum95j7VRgfvAdhPG4p0Wp40jkBTCHVzDLsIIR0lYF0hhCWDGVaa2pwGwtriJjsc1FDfiOANy+
	JraAAr6nNz/4MxME4FBK2vY/RxyF1GdnaKkQLv9Yo1nLem9QZIhSwP394i66TOMelJzwlZBfdR+
	YdEvWljQi3EE3um45rUwpQDZPQcRnTB9XgmIpniboi3VkXK+j0U4I62QFX9UNc365DcSX8vh+qR
	UlBwAC/xjN63d3DWA0puiJFDp0euXbTsGkRxlt8aBR8gx6hoNHZnqwlHoF+UkdeQfmrNWsG1ci/
	P/dG2XMgDI4dReiobKoPdFYe3c1CihGdSQdPACGa+UIPbPBbJQmlfbDR3vCOtB5WuOqgnd8KiRp
	0zHUmutLQlymkFg3BlWnR8DG9LZGl67JKCtIDG2lemuG85L5xq8CHh2j25eVZE9GCi+FgUCvAft
	hcdekxEBgGl69FSlyis4OqdDWDh7+0i8XPNFkv7Cy5E4bSSlJ48hUk8Y5O4fsoFNaRb/ussjt00
	hhLOUF2jq0MM3RbWKvsr/tiP3HruC6FIgp1SYEaT0V2je/4VhvxdQGwZBqN5C8JtGK6B8sg0Jo5
	VImdzl5B7f1r/ca3nyom100VLludZBXKYzUG3Bie6rhVV
X-Received: by 2002:a17:90b:1809:b0:3b0:9317:5842 with SMTP id 98e67ed59e1d1-3b5e06978aemr5711420a91.48.1796491341794;
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:21 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 01/13] net: ethernet: mtk_eth_soc: reset PDMA TX completion index on ring setup
Date: Sun,  6 Dec 2026 01:21:40 +0800
Message-ID: <20261205172152.3142989-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

mtk_poll_tx_pdma() resumes from ring->cpu_idx, and that field is only
ever written by the poll function itself. mtk_tx_alloc() resets the
hardware CPU and DMA indices of a new PDMA ring, but leaves the software
cursor at the value it had when the previous ring was torn down.

Start the software cursor at descriptor zero together with the hardware
indices.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Link: https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 21abeccfe0..e4b703a79d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2749,6 +2749,7 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 		if (mtk_is_netsys_v2_or_greater(eth))
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
+		ring->cpu_idx = 0;
 		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
 		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
 		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-- 
2.53.0

