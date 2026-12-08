Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691902;
	b=lYP/FHqEIaFfWjAai1GmOejulat/zNFyLY37bZR9+6x8a1mPAMvHu0UIv00rNaCSzVEM
	 OfgvzkIjMwBHXlG08yi1K6ZwOHJkbHz1K4CZeRayo39w0TG6y6npbSGIWYOwRk5HUfkOV
	 o57ohiJQaxqxO8q8pbT4i85Jq7EvEdASRTyjiU8M/+c46rkwcGDf94CZfO2obkikOx3xY
	 5U8byudEDGWtmIad9HPNx1LF6mEiuXM9NHfq+IzwPqQmIgfrgaWxBOteZIkpMgcVdsSH6
	 UamkEfMZjAGquKG9oxSxMNNUofuRqx+pO0lgM8qlxNrYTa25vsDReRpDJG184c0U4GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVkCgS6XH4sB8+ADxvTOeAHyp6UltsGHdk/8Bjbh/3M=;
	b=v8bdWl9ppaNHL++Q8/wsXdWusRdQoVpadKgj7wuWz7d6WyJ52h7AsP3wPM6mnsSHlzvD
	 swY5O3zWUXNDqMP53y0aNsr0m5dhAXiFLv+bfrYKUDbATl5edoHHTd5GJtFRWGeXf0s/h
	 cpr+2DINl7HKfZ3348zxBm1K3Z0VNrVSB5GlEaSuMlcRUHdh9FUsr1ousBLJz4BBrub0E
	 Vh/cKkttObbr/wg/sqKFvlGa4DTmPxwRi1cfJVAPC4b6guMC57TtDDZ5M2voS2cmVZnBe
	 gIKxPW7fdBIfcLMUu/rZVpdBscVP1fH3IJVMWAsRfVpwN86KqW3JqFrlqmpGUHKQk3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5XQYic;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A531260A3820
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 01:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A531260A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5XQYic
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so486898eec.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 17:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796691901; x=1797296701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVkCgS6XH4sB8+ADxvTOeAHyp6UltsGHdk/8Bjbh/3M=;
        b=tJ5XQYicPPwHiqgaZmo2C6p5cDgaoKtYX5gx/4DYGWHHqk8jHj+upP+aVK/c8TFsAd
         imrW95Cn7P6j/WkOB+3dTcqwfdHT81BSQFmsC2va+qJ7kgUHCCz2RCBIjaeMQI7k55Ra
         GKFb5DR37b4wfsm+3asqnmWzsY6RD+A2bfj51GiHDPcBN8REfuO0V4AJ7Li7fC7YJ5cj
         bSzPok6tb35us0zAnIW8ifcqUxwjKNB7ChfEWah0++AoWq8ncZHYW2chG/Hu2DP91Z9A
         iaf6TgomIRaLPtphbopwivLhhPj6vMR0a1CaxoCbRvMxD2BTzWFiMGj4r4BWzSzfcLmF
         6FfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691901; x=1797296701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVkCgS6XH4sB8+ADxvTOeAHyp6UltsGHdk/8Bjbh/3M=;
        b=yy+6PyefunAPKHE9GgcCYVSwQtVCAg+xup4AgW5E4aHJ8ZpejJcSZSRI0IShTu3JOc
         GWTYVfs1MBxNCiwNzZ+KanDiewMU91JR5jc4VZporWwmLen2/e/qPCNNiLYBlJNZurAG
         BlZ35/wVwrUD5aFc5tk8IjorgLzg7FfV8u43qun76MXADpg+3HdDnfSAXEyH9KNjpme4
         8vd2QIKkp6Q0l7G5MXnOZpnl1/gtZQFVngX+XCC3vxmJBJd/fj+fnD4s3Eln28LrJM+u
         hw2+4y6CC2l+CcMPrfvPQ1dUB6FyTpGIAlh/KITpk79/fvpnxiK1YN2kvmQntO9uMDGS
         FMnA==
X-Gm-Message-State: APuU4Z+7oIi30xbJ3kU3K/mhPlWttzBGnHuqiYdI01iV/t0Zu+SGT6l6
	rAFsrHnwAm4+XqZoBXEJkaLMZM60tA4YFgRYbaIxfQk+IrVEcjZgYxYMB00dmg==
X-Gm-Gg: AZFdTZeO2jQppq/uZvSRDSINRKdgTYIXfaQBvoVzShDZQ1Tvm9O2lsS7RzpijovEppc
	j0S7RpuANwy7DgSk1EVP1HJdYCzOFQGYBpiEbeUaEKBwJ7P0sWIwUlbbGd55BDyYKR5F5dxPab3
	kAhcKkpexAaDOw/qsveGZQ59F+QXBoRhHOk1CBLak4ZiERuCRPQikJiBzDx3S04noCWy8UC6d36
	czkyiSxbevxyVule0DOvCElQ9CmE+EH3UnBiFu9jpGly9lfhGZDUY7Hd/ZaGaSz6laPxopY9+ZO
	5BY2aWaSbaIDAeHsBk9WDKBY4iSmmOCPS41GW3dA2BFtNblhb9xbjEPBfJue/rsym3Sj2UQ+zup
	a4OwC1QGo+k7jXXd4Gt/8savE42LSpwKHxtRqi/AXTzjGg7zL3EU/TCaGWEHeJoJ9sAk2I2/Afx
	TrWNVNZfFg2N/iMmH9btr2/wuFAYN0J+JaZN0Q64J1icuopNK2P95SbEAHc2yQHuKx1WSXmUPnz
	O5Nne4xH7/A1bZ5Qg198x2uINuUSqwdJl0c1nwcO47wVXWKYB+kvcrEwLb2/daI8bMJsk9cXa9N
	AxSccVBK9evQjJB24ycCqbFMD/MdFA==
X-Received: by 2002:a05:7300:d20c:b0:369:f17d:efb with SMTP id 5a478bee46e88-389abf13985mr960038eec.10.1796691900686;
        Mon, 07 Dec 2026 17:05:00 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm47846271eec.8.2026.12.07.17.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:59 -0800 (PST)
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
Subject: [PATCH net v6 05/10] net: au1000: serialize TX completion with packet submission
Date: Mon,  7 Dec 2026 17:04:43 -0800
Message-ID: <20261208010448.2916600-6-f.fainelli@gmail.com>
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
The extracted-function harness used an earlier full-series tree. It
passed 432 ring, copy, padding, IRQ-state and completion cases under
ASan/UBSan, plus the descriptor-busy case and the oversized-frame case
for the later TX bounce-buffer patch. The earlier implementation that
held the device lock across the copy failed the unlocked-copy check.
A variant of the revised implementation without the early TX_T_DONE
clear failed the reclamation-count check.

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

