Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750545;
	b=H9P1CxmJ+Q1iBMPXFFO2sv1Qsq2kLltEoVKhsKIVtDviSV8YzM7Ml63ihX8D5I46DxMI
	 pqtQAwekX4Yif9lK9rUR+CBwHRNBDOa+Kys4o8paYQp0C9nbyTF/cUka4LqOqvStIACuR
	 HspZ2e2pVTEeiVVbupuxzUMel+3MYkM0MrUycAhb7qDinuCjrWycHlovMEFCobqFC2fwa
	 a2/2raaM8Vl5OueITnU9wmZs9YnjCaH2uyfQf8dAcQiNpX8HQm/sQpODzD9cS7GA93q93
	 D72gMElaLfi/RYcp05RDxa56NxVMofGpDrxZinzUEn9cOI3og9XGGSrN+f3AyB1vy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
	b=stlU5dMBw2UVsD71Osil8tg6XTzfO0ha1GIilZHeUGFTSKmwRON195CE3Wud5lpnaAv/
	 x0razRyCkX9kF49DXfDR20JpewROxBybgnd+jcx8nLMF0BYu0yTVUPE4uZvmG0d2uVoC7
	 jt0WQRVOq4NjQBMuWe2yr/BMF8pOd62SB0TUDxPR/ab5s1JJ2DclI8Sp9N/L59xMcK52L
	 umEWAZRuF+YN8dj6KSiO7ieMk6HwBoSJbuX1a4DrroBSUHIS6+6lxsNQMLcgi6nizluQO
	 Upk3GZJxLN3OTvIpjGsiwubQRU1z86ErFUWUhSpluZXzYmGYmexn1X9yZ4OhEdRApkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynYJG975;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE250606A6B5
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 20:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE250606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ynYJG975
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adbe81e8dso9929183eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798750544; x=1799355344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
        b=ynYJG975nMCAEMlSiKydUZydQwxP59aZfGGKhzmnPLaIqtJmo2dOeFjbQBxypkFLYT
         66H4uLoWETihk6JIzTkm2i7bDC+Ggbkqp2olTrs4UCYuB23HWd8vLMko2bdcWHR7bi5H
         1vJ7IE4NrjuVLVuO6lSZWXwHgeLFCTRzC3IcyRLMdhgdI5qGQGJmwOMW5L9MlXSy57Xy
         kGIfQ4fj5br6dN+3mzXFMZo0/fv5X8SxXrsX27VBePGos4KWlpaP+MUmnUHkpGdxt2VJ
         ameeuEDgYFi/tntOpQUq1Ri3zfTfP0CqqRODCWq2BGlF3wycH3/yb85UXkDCkm5yUwJW
         6ItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798750544; x=1799355344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+prtcTQKV/thWVvZv17RE1GeIg9GZWlFEGv1UsdIqBE=;
        b=Ob4mnzVE6gcNO7tZCGWopEc5F+MY+mFtbej0Wbeswnz5ama5CAu996YFZfBTd/v6D9
         0Lsh+PjByu6ogIEgSYm8JETYoO3H4U+IhYY1Zj2JqAQ4vwfYYuJOSTh6g8Qlek3p4f5E
         vO8s5deHq2EKoF5fF0qjKVFMNn/tebuCjwtWFD4MFrIsEKNPik9O0JlTy/PAonJYmQb8
         3E39axRvdlVhQiQ0h4wzpjDlZeaxlnjRYKQLqihlgZvprnhmPPLUbde78/J2m/CZ/jxD
         Hj1uiEnxbTzRUN+RssAECiLbq8dUWUpzV8G+VBrybybKw9YbmthD3Aj0CjpeqlBq501B
         hY8Q==
X-Gm-Message-State: AB4q+uH3MA+5e5UnBuyk+Z6R9lTO3dWYXSQnRTzLLVvpT5g4R/t2kQRa
	wW6BuaubjJ8qpU3MZ5NnOTCipP66nK6zLcjtnXGaqLXNqXzywhmALrJqgo2ooQ==
X-Gm-Gg: AZFdTZfNd0FcyxaYOodZjpf4MjvO/f0R4F1iT373gT6cpsWCDQIkK8zX1YkIrdDQRaq
	vmWHGHLTwohFmYYo0zq2mgvBqSbWfuh06/rLW/+XUga7g79ZnFEIWigawoPYyP60D3peWXVISeP
	AKxIGItUXNWP6itykiQQdn54Ij7B63VTSFXSRbcQlfoi873Hd7Cd4PHeeiaAetXT9kcETjPpWh7
	i3qLZAmrsy2aGvKD5/MkAWinuvPgcQIPmt4sE1X/1kLttcbBWQCwKpnX1Z72LbW9JFz8ioSLIuq
	52GPkWXgRbcpoLTWjE1Y6bO3XSF4mPGOrCeNlQKF3TYmdiGWXIZbiwUJLA9+EUnqOiKbV/wBqaW
	MVzYDcZkDAO8SHTLySX4HyxlmkQhrDWT0Ww1JDTeMwYogWBsdrIl4n3mrX+dN04TjUkk0PzufPo
	EIsw15MJuw5l/sAkBafU5i7va9ByAwP6eQ3t9Wzx0oGunnR0tYVISO1X8DqvfhXS4TybQvfKOu+
	xp4y5mfg/PFePxiI0OwEWHPd8sqXOcf94LjqZTjWMsOjZuEZcuFa1Ne6pomMCe1/w8wuEXERN6Z
	0NGqmy/83AgfTZ/mbuU8xPcd0/RxSkY=
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr42317298eec.0.1798750543843;
        Thu, 31 Dec 2026 12:55:43 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86673377eec.11.2026.12.31.12.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:55:42 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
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
	linux-mips@vger.kernel.org (open list:MIPS),
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v9 06/15] net: au1000: serialize TX completion with packet submission
Date: Thu, 31 Dec 2026 12:55:10 -0800
Message-ID: <20261231205519.1376908-7-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231205519.1376908-1-f.fainelli@gmail.com>
References: <20261231205519.1376908-1-f.fainelli@gmail.com>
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

Sashiko AI review flagged packet copying under the device lock in an
earlier implementation. OpenAI Codex assisted with the lock scope and
validation.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index 85aea837c5ce..286be05220f2 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -876,7 +876,9 @@ static void au1000_tx_ack(struct net_device *dev)
 {
 	struct au1000_private *aup = netdev_priv(dev);
 	struct tx_dma *ptxd;
+	unsigned long flags;
 
+	spin_lock_irqsave(&aup->lock, flags);
 	ptxd = aup->tx_dma_ring[aup->tx_tail];
 
 	while (ptxd->buff_stat & TX_T_DONE) {
@@ -893,6 +895,8 @@ static void au1000_tx_ack(struct net_device *dev)
 			netif_wake_queue(dev);
 		}
 	}
+
+	spin_unlock_irqrestore(&aup->lock, flags);
 }
 
 /*
@@ -963,21 +967,27 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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
@@ -986,22 +996,26 @@ static netdev_tx_t au1000_tx(struct sk_buff *skb, struct net_device *dev)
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

