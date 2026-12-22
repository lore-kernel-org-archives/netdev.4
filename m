Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961548;
	b=z4v+j8q33ebRLWlNLdCIOHEsV0CnrIv2YVTMIviWU3htAk0JwmKkR50JIevFqXAAYBa5
	 n7owcY6a7MzR3UcQAwGH6HbdIGnrGnfG4iWP9HnjA1I2gT9Pf3SSnAV/p8eZvdKdAwCM8
	 zdxtFSW6j2UhnIdPdCgIdOGVlvPsVUghTECGDWYqLt07OsQ9xRqFjuO9Xjm0at9Hwz0Su
	 FsI8WTp7/QakzPAjWax5UHwpnP2EmvyXdgNn6mlkqWHq4Bpzw4v4mU72WUw9+eQULr4+p
	 2olve0JLFQPdx5YtzSp4gMq4rxCRw6lB7vdK0OT+8k2qByNCzfs8mxipuyu9t+h6ZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
	b=xA8N5SdESjuOsW3EQy83XmLfNklxRl5wwDtmTq969byBdv3zg2G5uzYDU76ZT/m0Qm7E
	 q7EhTXnmi9etG10Pw8NYj2c8J9aZ2G01am4z6FM8YCSPBvvO5wQuKHfiBNcP4F44dvods
	 0EJFxxD6EzODN5VozH1Uxx5ZwN+BGKGin4zEH9b/CJZ30bo6yzjUtGg/roHlcAYBxAWhh
	 9BwxGeVA52txQzPvFw7R1BUPHpdXTjbARyf8KXdV7knJC+Q938nAj1stnFCdanfxPgxwA
	 w3IZaVUTLH63OURJDxLTPmYDaqtpCUbf/hkbqBa/G4ctpm9fmOlas7GIbuV0ezhQUsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f15a3ytz;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1521F606A69A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1521F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f15a3ytz
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b6202bd026so354764c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961547; x=1798566347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=f15a3ytzJsGEHp9fn7ax/a3PyJrE+dBvRGQI4OS7UQXZH18WIoMJdfrtXAMynR8rKf
         iUnl58HaVMQSD7I6CwU0aPOOkBH+HezT7n5I0a5yZYlUcF7d/NNUe0yyJFoe+sidhwJq
         EIiNhPtH064oVucoXoTiuT0JEFpm67f3c7sS4O4Y3YLi2vn42wizmNPEXDU12N4bHniC
         HOxMun9f8BUMRmkigSQuUB0iB2hF/LLSV2az0XoAE3NNDaXhDtNkKDbmluqDdTz3bvdV
         NqPH+rbzRt4QmdgfcRlQJRYSsGPFuS7UgSkZCPT8M4LE6GIOuA0CP99uNOGwrs6ZZ+jL
         fNiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961547; x=1798566347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxyyuBRitidTxkiuxS+n+CnKKj90Hgf9c5z5IcZIvQ0=;
        b=UFUwWvOKZ6AXs8PA/gYobtxWMRWiKcdnPKRFQz4vWx9EXluir7OWam4G0CLlomVaD1
         TG5bpHEahrKruHlqpmKxm1zmB/Y8DVaROy1duB6eJ8aBULxo756vQ01u9s2qc2ROs1jR
         o8kPKf172sQX7TndW4iWi4urfiik3R1cOw+cnj6rIXOThVH9HKahwnz6tSyz+OTyg2LF
         poxpP4Cb2TdEl/PKGQr1ag7bHC4TdYTv4V3I+1iaehxgIOxLY3j5CW3dYAyRudRzZGMG
         QJmKXTIVlBsSodomGpT4Ap7QThES4vqbTU0ihECo6PZE0E2HYiQqsT9BRnocXmH6rXon
         2nlw==
X-Gm-Message-State: AB4q+uF0tHcTLKujJmvFnA2pXSi3ge9OOIrjxWMh4iqnaJ7ykjQV7ABH
	bq+Rzsogn7wgfU6LpCWpIvWipvZ3i4cAtFUNbFGLnDgORQopMTjg4Bg7XmRdhA==
X-Gm-Gg: AZFdTZfnOadDkWtPQ2dwYzmmil8EuXhrn9upxQ0PGFxfQVxfH/fdBV8dr8LMzvm+XRI
	7B8qN8pY/gRg5ghKY2f/GfFMht7w85nK4hQWFIGEpo904oQyekR+ffLdYYZZKcj3WfsjYoE8Odx
	kuEFQBc7zFhm22a2+L1rt17YXWcJWL4hLMrCqSBRByKGydY3TKk8og+8n2LYB0STINSVCWBX2Fi
	k9ITRzliNnDGom9aLOCLtS7HDJL24m/t9JFoxQXZ38kdDX58fXEDZOu2DKnNCFd5r80PM+VWFIv
	KOn+kqF8CNeb+0ywCJwRbJFWt+iKO6uCK5ScVj83uxEUFImSU4qVw343ZgKNSgX8qem+fHbErd/
	PHMkEOo8b8zBeLUHb4/x2fUF/NSsoa2acJCwDBe6WVhSkLnz24tU4t5D8A97Q+lPU4vhCxJopWb
	hUsyHmE6d0/9w034a2x7LRFgZn5eDQcHxJh0reDXuPv9DLfdlcExSZK//PzS1mkIyfgyRJAXR1Q
	PVRwAO9H9f07u9O7zEzWCS8PyhNr8srhNl2qIRvGjwyrMozUbmmK0rMQBZDRNswIe7pVL4VTdsa
	hReYHewsTO1l8ho6ZfhoT1G9kUbiKQ==
X-Received: by 2002:a05:701a:cc85:20b0:1be:6443:787c with SMTP id a92af1059eb24-1c9b581540emr2618227c88.2.1797961546760;
        Tue, 22 Dec 2026 09:45:46 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:45 -0800 (PST)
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
Subject: [PATCH net v8 05/12] net: au1000: serialize TX completion with packet submission
Date: Tue, 22 Dec 2026 09:41:26 -0800
Message-ID: <20261222174133.2885567-6-f.fainelli@gmail.com>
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

