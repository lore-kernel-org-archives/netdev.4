Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691904;
	b=j+K02q3K5K1abwykyMh376/FRyoIlIF4w+YXZmzc5jR+zy5M2O+692sybYNx51N2XBg8
	 gOTZFbMTmxeLxhEba+iChk0D4dI1+AQHpaCvE6R3KVgl0xVQa9oIsweuOfRMM7t2mTBHK
	 +dAwEPRdUHgIS8Uf8kmI4kIqTh2+p4MV/MoECSroE9sLDdRgq389rUsvYqIRK+1IFYogi
	 OVInbW//zFQ2MeJC4FTxHpsTbAJbEqphAZGkEif2Pv2i/Q7BMrEgYDgdhzYIfg2UnhRpK
	 pTntNTKsu4OrhbrHACJwFGVL4mD6RxaXYM4g2JYCdCQg0K+KrbfHpknMPLbX0D7m1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=3v2KL8ndifQYw+DkuClJQwiMixkfyPpz3qJF9b4gCjjCFTyjU1T8H+X3laMp3dYt2pRW
	 ERqDNPmkIMQ0RltFgTHtyU7+36YIa8SO+LvsIw/49KC2DCQctUs49rktd/u6I569fPuJG
	 LDukcb4qVBVtN14V1W5gBL0f2PEq5fuQm/w8em2qOLZtXs6gNetHKMOXY+w6wYtNuUfEL
	 Zam4K+fk+Xx68HnjmyPRWyEyoAjH6wEiZL7ClqGexaR94KncZfsl6Mg3DJc4TG4CuhJkj
	 WKfUkCG4QbOukH0SCZuXFt231Nhkk9aPb0/qnWneSTg6AV8Lhz6oQjTCNxo4M28x51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyVhHO1v;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E85060A5BD0
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E85060A5BD0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyVhHO1v
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-15ea896ddc8so5256827c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691904; x=1797296704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=SyVhHO1vCA9tSbPo7oduqsxqw+69F0j0T4MsrdL8IDm+/u2X0+D+kJr6o5TxcoO6tN
         9qEgAs/E+5Y1NWubui/WqifDkFqAxcA/kOUkSl2PevUFPP4smGVvpkoGZsBiAlReIEd7
         T8beD4ALrxwakReQ45kvq91KJK0gim6RLC/Nfb9ixQRCwyKSOdbQo+4lMqkTsItAHxcV
         Un0+cCPVl4luuWC3ylU7z62WxEYiO1Uf0emc4YUxu4uaExlOIFU9sh6PIxkjI6xgm/H+
         qPaMeRKuJZ5TVL7JE4TrUcg4njnA8CIsH1DGj4kyJEdYTvtfBT8k4siRI0AdDBFXjxXz
         gIFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691904; x=1797296704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=LxYL9aA/n2znnNxUWQuy7MY0+ClbFgEcST4/il6ywzuK76blcL64FEU6Nom0Unp1m3
         IoQYQMuVVDJsMui9ItXBvXNWg5YlHL1E+4Kg5Gx+QTEWVf64WMV5VXV9wxlQ7nb3DZD7
         GkmwPGR1/jT/kB5BqpcyRzB2hluAhnKsVk2bCGTO1KdmCbwxObmxKLhHbgeeYPRj+XLu
         KNhnWNBZNaj89k8hE8OhVOK+WS4SkC19RgG9dzvjBNI3T6hpcGAMgLkX6YKx2K1sjH3X
         B+gs6/g7PDRRb1ac8QonRqdkjU5ZHpuwxf3FXWjsg2VpNVhyzZulKHYJLX1efkimCBxF
         jNbw==
X-Gm-Message-State: APuU4Z9wcMODmacq6X/zKTqGFpbZqEVWRBgL+EEjKNG/bEkV6cGu6mGZ
	dEu7HzXzz0yNJ2TBJ/0tweQASgeogvCCM8LXdV26Nc1WHfCk66iGW0ykFguNtA==
X-Gm-Gg: AZFdTZfjHRhvqXNrj8pwemGJW6BaZc7jrcPYqwjhL9etzHYK1j5rVnEuVkxaiQh9r3T
	Xa2O6zjGaZMSlhKeMmO0WI92ZrFBwdT++Hx0f09vflc9/bpg7Fz2IHl5znndtS2irRoChTtEWuh
	urYveyoO/IgmuTPVwcSme4eWfkNl9hI0WTZbSDrPRSUzSnfBPco2yc3GAvLjqd4HPPfowM04TB8
	LyEfh46xIl2sSyDgL3OFFD+yWD5D7awO92Zbh1I5LtyxFYFo0C5O5q1hvtqze/TVvvvlEdZWI7P
	264qeOqAeGqqlHJmMqCcJgGwa+Lhvnk3SlYJXYBTqo6HEqIvMVbk+HbE4wAuKyPoZ9qxBCDrpwP
	pdZgpcC5ZGbt6tkIfZCHXQ9nFvJ1QcX3QrpfOg6qnnQKNophVVtd9MsvvxfbwuM7eC2CAZ2ahmo
	Zv3lfSVDNve4Ppfd9nUQ3mLNaZ31M95j4AGI/hxvgsLP5+dsP5EN8Wd+EMmD68TApN9gaUOwcFl
	0B8DmhTZh4D2FfOyR/tDRj77xJ37r0AqWwbRmPDvIjaldmZAKQFWMrLJ3NWRdC7vLUEnvTg+fY9
	zezMmQVh
X-Received: by 2002:a05:7022:b153:10b0:1b2:558a:d781 with SMTP id a92af1059eb24-1b5d70644a6mr11345961c88.5.1796691903398;
        Mon, 07 Dec 2026 17:05:03 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:05:02 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v6 07/10] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Mon,  7 Dec 2026 17:04:45 -0800
Message-ID: <20261208010448.2916600-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208010448.2916600-1-f.fainelli@gmail.com>
References: <20261208010448.2916600-1-f.fainelli@gmail.com>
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

The MAC DMA engine updates each receive descriptor's address as it
transfers data. Clearing the descriptor control bits during reset does
not restore the buffer's starting address.

au1000_init() only set RX_DMA_ENABLE on the address left in the
descriptor. After closing and reopening the interface, a receive could
therefore start partway through its buffer and overwrite memory beyond
the allocation.

Reload each RX descriptor from rx_db_inuse before enabling it, as the
receive completion path already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index ea2766343d51..ec28ed33bf69 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -724,7 +724,8 @@ static int au1000_init(struct net_device *dev)
 
 
 	for (i = 0; i < NUM_RX_DMA; i++)
-		aup->rx_dma_ring[i]->buff_stat |= RX_DMA_ENABLE;
+		writel(lower_32_bits(aup->rx_db_inuse[i]->dma_addr) |
+		       RX_DMA_ENABLE, &aup->rx_dma_ring[i]->buff_stat);
 
 	wmb(); /* drain writebuffer */
 
-- 
2.53.0

