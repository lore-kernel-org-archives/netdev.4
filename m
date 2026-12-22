Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961555;
	b=wgXrLKIGZCSLdLOg8/3EMnpmddvNGxBME51wGn4I/QL4asdZkiKRE3gaG+5x0F+l1dNF
	 nrPG9PIk2l2MwhIIOGJcE+M+o5Qp6PITTEhKuWGVELgI6UYrDxR57QjnulR5fuHdAuToR
	 x/yj171H2btyiB0/UvpP+6lw6Asd1ozh7fMAPPJAlP0Rmethx6DKVzBapaxKEKJiZHDUv
	 b1jUMLm+5gaOGLkGhRAIK82W13xi2+3ZC9uYtiEJ/pmrnr/DSOljPGs3fSgPSwzwgTcg0
	 1XD/rZ5sZHIOxs+ISBUciht13o17yuN5CNm+EvkvG7f6y3X7VadZYyX7dOqRpg+v4CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
	b=yy5XsibgAsMyqZK8Qo42+TCmJECaU8+UKjc2KuXgRVU2RmKuYKQnSzzQU3WRgqhg7UG1
	 CLDlt2MvSb4oVwbxjgoCr3cnygk7i4fG1Oj9gvsXJjfv8Xc26G14vx3wLbwB7qBCC1dy3
	 qMoi7nfj+vfjbFy7gmfOBcwHUqIT55HZn2Mii6aobbf9yj8jxuiGA6O80+27Je6m7UtjC
	 S1/5roKVHZLuBOPxL3rDm94ue0D5KG3s50C1kh9VGK3CfJ7UFKG0oa1v9HsP2hvuiF7Pg
	 2XL2I0TRIVaPwMrHW+InQTdzrHUvAf102KrGzra9GwV+vEdP9fLlxHvayHRkUgU6L5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSayQHGa;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C7A606A33A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C7A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSayQHGa
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2016504eec.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961554; x=1798566354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=PSayQHGauRZm51g4CFkOSlvWxqIgFjBtDAKb1zzLTJET8mKXh+h6yWZv5R2JzLSEmj
         mrBV8USCBkuqbDE6Z0Baapyox9cENKijRwbMpVFHLXt39shW2W/x6jYWuQDgulvK6QKT
         TqWPxcfrZe66NxVLz7ThrhKVqU0wTudw3IYY/aPSYOyUtDv4zHcTQ+T3brcq5krxBxrl
         Rd/l+9VBNforkUBjLm/iv8CPqSls1noimzVxA3zTcMJxLNA/3aXB1j5siW0BLurRyS8c
         QWbz0DwV62mIuAksStKeVpThZdzrentwJp/9vsryLOHQ1ZzlU/Y43o9eP8Df3/CQMg2J
         BFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961554; x=1798566354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qdNTgt7KQTj/TWKhZreny/vicXfrJvEiBFr6js6VpDQ=;
        b=0+mmd9WsCyagCOc0seAlHEKk62CRSuDrjsrvQPu7OUaF+IPH6HVYADdXi7YLm1f3W3
         gY/XvXfFDP2qsEuvbtLgljJ63MUa7fts3HAe5W21oKks6X8dYbGv8eDO2E1n+FhS8UxB
         q5OlblzLc9yeIy+Kt+IIvhAgHq2KHkPgc7nieVTGesOeSS6PFsgtpNLec8aQ/INoCflF
         aPhDM7jMi2PiEtEkA5JmNKGhOrNAuLsmRSS/S4peqvfs+gOS/te4MOECIgV10Ui1f2w2
         3Acn3nObjrEpliw25M+WVlZuoULhDzXa8x9hXSfBSq5y9m+vzFEfzBHbf7ruTv1b6vxp
         B5RA==
X-Gm-Message-State: AB4q+uGVsDU/vG5tNYQS2cN3L+o/vmZ1AxTgYB/6W9/aO5sKwx4DnPdl
	XRSrCJRgGcqwAKMwxLANi8S06vkZiJQZ9cPA06O/DPptrmzq7HlhER3yY67fkQ==
X-Gm-Gg: AZFdTZeYu1uHFbh+MSQrXKU+6cwmfr3qIgZFYxOFtCXgvUTsuwexfGmUh4q6tIcSDuI
	kkYtsK2qEDkyUXfTSF/fYoBXsOTHJzG32tKHvDyPuvNWcHQFfKQ3XeaPulPH1XzDvXqmwdo3rPW
	VX1aTdojWrdCrqgXGirL1ReIM/u3B102XTBO18mGJgvR3GLxggbcceRk2TLP5QVU2Appiv3DTJz
	97AjzsRuw2oc+UUYpgXrOCg4ZmVTU/y0P0cL6FJ0n0823T5/j9T9Cz0+fB/0MAun9FERUKa12dl
	f1ZMeRXJm3QHb+/zgXzZB0ixwodHYwH6cGfOliiO1C0XQBMqFJ1rCNg5wC4EtC76APxiCfuBjvl
	GeArSJee0YYY9k4RAWU0eM7r+Wuzmk7nv0Zsxf7xzNbjKQ0KuiBXwNGoQTi7yYvzU62SgTGddJj
	zjdZVZRJGdPgo9HGMHG6ZP60HlMUkepZ6HWBJMWBuv0DjXF9V6MkdXHrHZ2HcRVv9P0sPSgsnNV
	HDK9MFLBmGlSyPtmX7yniBkDBXIPYziI+BJ2UnPvOOF81/i6peHiN2TGGxIYMv99FoxIUbXHw/+
	8elOQQkXm/wfH7w7svewXCUVg061Tg==
X-Received: by 2002:a05:7300:8c15:b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-38b278b26b2mr3927212eec.15.1797961553727;
        Tue, 22 Dec 2026 09:45:53 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:52 -0800 (PST)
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
Subject: [PATCH net v8 07/12] net: au1000: restore RX buffer addresses when restarting the MAC
Date: Tue, 22 Dec 2026 09:41:28 -0800
Message-ID: <20261222174133.2885567-8-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

