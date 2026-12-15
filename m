Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307510;
	b=BROFC2dmDsmRwNIuJBFvxIQlLroGXGUqHmrDoonJTQpwQKuDq8omXrEc9ob7ecs7DgUH
	 MODCRO0rQrICtY3KxGIjiU4RO7uF0J4SIZJLv7xUxjXhu8+1fh+lCNT05VXegjMe8sCRK
	 omLR77fC+iRRaO2lbzsG/SeF0oxcTcVqUzIs7S5Lhll0LJcz+PYPEt6fQDUJvXHOQY9u2
	 LmSj0p7VqOSvX69pcq84oWb8rG1opJrw8Kxvq4K7QJzn3nNZc826KyWHXauOsPwwU8q0+
	 Oyh/CyJbaT33Wn3A48smQfFY+V6w5qWPacal+mJmifue5CvkQweB+OlBQV3qFRJ/8RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
	b=UGg8iEXRkl6mnzre+IGwfr1KQNZgwyVaAMIReoGamVA0dpcqjkxbokzbaKccpK6arz5O
	 zm/SyyFdmelPosUHuUgtAd0Ok7PgBUJ6yNjaDQnRwULX2f5+Nej6DTmgh+4DEgfk5vkBf
	 45Mz97MJB2d2JGirw6u5MYtYvaLpYJgef/g++L1ig4bGtVjlw+DSexMdXuBWXWpLcNMVW
	 b0g3r/QcG5xTAxlU3eIlFT444LMSG9cCz8nZY5xdKtvFkllkQikppjPctfVfNkS2idBg2
	 D5wBo9v9z4mZnfTmUT6Zrz17kZ8E69DOsARkdYNoC6n7JDdOEFowcH+tPnFUoTb6W8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih16gXGS;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F0D60A2610
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F0D60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ih16gXGS
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a18d15c4cso383351eec.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797307509; x=1797912309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=Ih16gXGSIPm/QkAIdeOnUT7ndXGcKHvCtkmK53XYp77YEhLkwDSzt55Kk7PyDUM1EL
         DJHkTRHy58S0zsSXLydijCpUUZuaeigWP75A8fDG9xLDd5nQzBXq6E8xzTQfQ9VOMTl3
         mcvvdbHRzkEQx/1OE16UIWfrhMCMfn50T/x4Tv+QM9+VTFXJJCbp8XxPFLe6EyAxcAH2
         Hn3uruifMdbuzXHdBNbqqOtSiISBeqHa/VRDjXs8E96uqLe6zXy/5+ZioOVAqkyVOSFF
         F78UbwLL0RzmBdgvRxBFEBH/fVpD7/MZjOjz2oOTjyyfEDoswl21UdkOvA0vwUBQpmtf
         KnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307509; x=1797912309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=JsG5Nm8L3s6HrnbnpN8dfecx+17+ClWRKAVuwY8Uz/iz0HT+Ml2ejF5XuTjdd8wOa+
         WT9qCr5mGrEk4gjmfWThFqMwu0fq4sq/zkjOvYdteP4N29qiBg8A1LT8EFGIIy79F9kL
         j652RWU/Tb++ZEohKTzHtQw0dPETy6NBtxj7cpDJmuHrqr1OCHSAZ27W7pqRoL58JPA2
         hCX3fLYlncludOvv9t+wjJ0wX619GuCikAmV17aaAn4O8dgJRs2ipFkytexLUQa10TOc
         ARGiilhKRBZeJDT4L80w4kiv9L+vtefVHQZfTYUzMOlk7+hrYoPmJVVb85hbkSbJO0pI
         jLjg==
X-Gm-Message-State: AB4q+uHFjQNelBRTNo3dL314AVRiQfOmyIjHXmFentYxxEj7GQdfhXvo
	K4iAS/ZsbhMg0lq57zgoGOLUlAiaq4Zk7razzsB/V7+gvP3IN0bx+y02lKr6PA==
X-Gm-Gg: AZFdTZdfPBfKZ1+h+94HUBQVJ9hCtQn5gcgkjp9BftLGFr5u5vXt2g8SeR+0iV5rNHw
	np0X1S+06sJYghx/8LxRHDAkf6+mD8bqb7itWkgZD9v0ojIPdesbtImM93Ij4QpASusxcRemS7u
	NPi48FysLiNHx+yxmhA7XxrhWla3r037V5b2hViDNrmpXWMYnBs2cUPPL/KCxGNFX145Po7ZjH7
	M784f5ng6D9Pmx36AY0PEXK96lZoY1Ehh2WKMWJmqweV5c3XkR4RWdMrO/c3EIR6V49xtbDlwnN
	YvFo6OP4kdtwQXrOeH02as/QWK84EaaawuaSombojAAjEW4T08MuDpvFUD4z/VKUIA6fRxHhN0e
	7pcMaeskrqqcmo1B9rnySUZrK+bP2NLdWD6Yk1JAb62EaSsZk8AGNHvkPBOZH0S6927iSahNMp+
	tAVvfbwnv/R5NqOS+59C2uO2FhT1hhj4QXxtndShUTiyOOz6/6JJO6xMDwQf4aClejmKvH4dA8I
	VyuRjENXh5ox7ithOMhj4VPz0/jLJghwCf5YqdQR1N9gDgu554p2LyGAyb0b38xGRYhH6SiLd04
	jJcufvbF
X-Received: by 2002:a05:7300:6404:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38a40bb3c7bmr1137360eec.31.1797307508936;
        Mon, 14 Dec 2026 20:05:08 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm1823932eec.1.2026.12.14.20.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:07 -0800 (PST)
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
Subject: [PATCH net v7 05/10] net: au1000: serialize TX completion with packet submission
Date: Mon, 14 Dec 2026 20:04:50 -0800
Message-ID: <20261215040455.33732-6-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215040455.33732-1-f.fainelli@gmail.com>
References: <20261215040455.33732-1-f.fainelli@gmail.com>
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

TX completion runs in hard IRQ context while ndo_start_xmit updates the
same descriptors and ring state without locking. An interrupt between
netif_stop_queue() and setting tx_full can miss the wakeup and leave the
queue stopped until the watchdog runs. Use the existing IRQ-safe device
lock in both paths to serialize reclamation and queue state changes.
Keep the packet copy and padding outside this lock so uncached DMA
buffer writes do not extend the IRQ-disabled critical section.

When submission reclaims a completed descriptor at tx_head, advance
tx_tail and clear TX_T_DONE before dropping the lock so the interrupt
handler cannot reclaim it twice. The TX queue lock reserves the idle
descriptor while its buffer is filled; completion stops at a descriptor
without TX_T_DONE and never accesses its payload. Reacquire the device
lock to publish the length, DMA ownership and tx_head together. Consume
the copied skb after releasing the lock with dev_consume_skb_any(),
which also handles netpoll entry with hardware interrupts disabled.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 1935b1d4b173..60631f0dce18 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -872,7 +872,9 @@ static void au1000_tx_ack(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	struct tx_dma *ptxd;
+	unsigned long flags;
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_tail];
 
 	while (ptxd->buff_stat & TX_T_DONE) {
@@ -889,6 +891,8 @@ static void au1000_tx_ack(struct net_device *dev)
 			netif_wake_queue(dev);
 		}
 	}
+
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 /*
@@ -972,21 +976,27 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	u32 buff_stat;
 	struct db_dest *pDB;
 	int i;
+	unsigned long flags;
 
 	netif_dbg(aup, tx_queued, dev, "tx: aup %x len=%d, data=%p, head %d\n",
 				(unsigned)aup, skb->len,
 				skb->data, aup->tx_head);
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_head];
 	buff_stat = ptxd->buff_stat;
 	if (buff_stat & TX_DMA_ENABLE) {
 		/* We've wrapped around and the transmitter is still busy */
 		netif_stop_queue(dev);
 		aup->tx_full = 1;
+		spin_unlock_irqrestore(&aup->lock, flags);
 		return NETDEV_TX_BUSY;
 	} else if (buff_stat & TX_T_DONE) {
 		au1000_update_tx_stats(dev, ptxd->status);
+		ptxd->buff_stat = buff_stat & ~TX_T_DONE;
 		ptxd->len = 0;
+		wmb(); /* drain writebuffer */
+		aup->tx_tail = (aup->tx_tail + 1) & (NUM_TX_DMA - 1);
 	}
 
 	if (aup->tx_full) {
@@ -995,22 +1005,26 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
 	}
 
 	pDB = aup->tx_db_inuse[aup->tx_head];
+	/* The TX queue lock reserves this idle descriptor until submission. */
+	spin_unlock_irqrestore(&aup->lock, flags);
+
 	skb_copy_from_linear_data(skb, (void *)pDB->vaddr, skb->len);
 	if (skb->len < ETH_ZLEN) {
 		for (i = skb->len; i < ETH_ZLEN; i++)
 			((char *)pDB->vaddr)[i] = 0;
+	}
 
-		ptxd->len = ETH_ZLEN;
-	} else
-		ptxd->len = skb->len;
+	spin_lock_irqsave(&aup->lock, flags);
+	ptxd->len = max_t(unsigned int, skb->len, ETH_ZLEN);
 
 	ps->tx_packets++;
 	ps->tx_bytes += ptxd->len;
 
 	ptxd->buff_stat = lower_32_bits(pDB->dma_addr) | TX_DMA_ENABLE;
 	wmb(); /* drain writebuffer */
-	dev_kfree_skb(skb);
 	aup->tx_head = (aup->tx_head + 1) & (NUM_TX_DMA - 1);
+	spin_unlock_irqrestore(&aup->lock, flags);
+	dev_consume_skb_any(skb);
 	return NETDEV_TX_OK;
 }
 
-- 
2.53.0

