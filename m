Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622947;
	b=MMdXvgJ7v0p60EnYjMIvW+BnCD62+aV/u1SKTXli/tbs2/2U6t24E3S2c57JkRMG7V22
	 IAy/P3pGLX7TzQKvzsKVE9ZYUN7qKsjsyPKCAqDuMYueQEPZG/vkbampEkNdaLOPHngSp
	 d2VMk/B5rPjTI2oqFm6r7Fwq3sNEuWr6x8qfc0HcPGBi5u7X7Lzn1z2fSXLNL2NO/Xhxd
	 E2ojihLZEb8AQjtKyOCJsWJVH5C2/79nP8BZT5RpGun7DZoY4eCxQ+NhEdlxPdY1wD9o9
	 y/yMMuoKhE+pOvngllqSwJjaQoXkNc/i+OZw8H06iSHR84sD3e8LLzGTvpG6ojEDtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SzvdW/2L33UdAASI21Gz9F2fL/i7lxY6r/YstrK6MY8=;
	b=CPbIZSciR/WJxnYjWs9xHL7Vha7eQ+PlrqhdFHRYrTfM0SjhKzAU9lPQLqLhcKUssDl4
	 dsrrt3ws+3U7yHqugFNumNRTwBUNUbOs+jEeP3stvDiwXycEssAXuPTScZGluYfKHifkO
	 0W8TfQyuaC2Gnl4bdCTjj4FEXjkH3MdT5relVPXOH5hzDyWQ7hutMsvgfCUdaBmbanHLV
	 bbOjHtgJfSYFRZhpHWnt/1Q2ryTczvIC6geZnd6qXwGn1BUa90i3XY94gpFUT/5YMT65Q
	 dGxH5zwez7JcG5MS+eSzPEuoKlSwhy8wvdUxoGTdgnZl37CUzzvtYvDYP6OUdIpduUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGZiNgV8;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32830606A335
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32830606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGZiNgV8
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so3245334a91.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 01:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622946; x=1799227746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SzvdW/2L33UdAASI21Gz9F2fL/i7lxY6r/YstrK6MY8=;
        b=zGZiNgV8QyM28a1jLpywkItTbc4bQ0bm4UHMq5tm80iu8CHpeIwKYhhHu4kD5O3YBU
         FA2T56qd6I3XN8MhQRsMR4X5L5lbZVUZ77YV/mphj8qPRsJV9z/7Yjao0TqSblLK+gHV
         wAVF/6h8Tik+S2DpBvrSXP1wClahGJyvuR2umSSOqDuuLTzT/Ze7loHJJI34sLLTrlrN
         q+2uULwFzxk7BOntmaW8o+Ipl6UQVP1LZRkAat+ikKoOT9iJmiksSXJ9aSAWzBKmLrtu
         67ZMJxi05i/7skI1AX3ZVy9TtiILIDi/Mygl+xUdsdrvGwUrIQGAI8lrL7csNz1J4H0g
         J1WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622946; x=1799227746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SzvdW/2L33UdAASI21Gz9F2fL/i7lxY6r/YstrK6MY8=;
        b=dHmi+JFn12Ii5pmrhPBNOK6ib9QS2LZAcWLkwC7RAOX6rzYSz6O+l1dGakUCGj3IsU
         qYgWQ80z0vPARiscw+Ah/huGMiQrEXwJUymDLiFm/ciLJFM7O+2Fox+4uZBd/fe4dKNP
         QG49BP+lhdfJ85uHlC5PmcWqTMbTl4oso1SNc4s/KQQn3yTgmAkSviPZVXJW7DbuQb8A
         cf5/Q7PerdWMW/xLr1qmfu6NWWlxlvGMSJwCGqUPzw0VhQ9jHWQQu4Cl8OFEIQkCL/72
         tCFDZnGrkYWBO48k5yia7jQqYN69Estx34hYCehoP0I89d++KY3eriD4KzLrfmhwlE/9
         qRJg==
X-Gm-Message-State: AB4q+uGIKuA/i/HsC+cQPCE7jM39wKvGtA/Um3AZ9v/bs52TTmz0Y9sJ
	iOrtZLLxUmFCFNAAR8FS3Kk3CwvaZMWNJpD9Sb1k3TKN3vsDa04ZKliG
X-Gm-Gg: AZFdTZehB9tTj6MNJdzjnDxqLjvkaRLJFxfmalgHLrYxiw3359/1a5/nmMvT82fQm6i
	T21XHL2IQDsygrWbH7kUtrMRZUIqJiWExgzNRra08IYUASsf2KFTI+Tte/UoLNjmBoGr/1FX+/h
	OC5EqfRa9n4O1DMhNE/r5lCkHyALRAPVBCsR3PqdBhcE+CCMabDdjFbedPE3L6SX5XiZk3UZMe1
	HidomRSGcC8Y1ibJ/x4B5u3tkZuTwWlw+MBdWyk7iARjsD8Ym8dqanEcgt9rDoDEX6pKM4hsNry
	LV0TRptplB9tZ50ewsO7qXpQTw51vzvCbxqBfUg9/WZQnAuzwU2JwgUWJKc207awpfIPtJeFNvf
	ihNdPvrueFTtU29iDuTtR3LDFCagmhSdcZINZ+nl47qxAErGL1adcSEZxC4ek+yj76EWoR24l+X
	w8oDriyUKi+CqzkSD6MiTsLfQ0pN7ey/MLsfcWNGvLnYzit6RrMJcm6BIoc/BXvgFD3u5HSEwUC
	6wmcpAsydFPLKCQ3lLRtUdAHkd8HATkSOPrbZi6vwrP2j2agKaR08bVXcokd+gGWpbe49xrXm5/
	vtjU8hkGO+2gN3MrK1SNHywgwovYUU456m4k
X-Received: by 2002:a17:90b:17c2:b0:3bb:818d:35e8 with SMTP id 98e67ed59e1d1-3bbbb7c763bmr19191605a91.35.1798622946329;
        Wed, 30 Dec 2026 01:29:06 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:06 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 2/3] wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
Date: Wed, 30 Dec 2026 17:28:51 +0800
Message-ID: <20261230092852.1505970-3-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230092852.1505970-1-0xbeac@gmail.com>
References: <20261230092852.1505970-1-0xbeac@gmail.com>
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

wanxl_rx_intr() validates the port index from an RX descriptor with
"(desc->stat & PACKET_PORT_MASK) > card->n_ports", even though valid
port indices are 0 through card->n_ports - 1. Moreover, desc->stat is
declared volatile in DMA-coherent memory shared with the card and is
loaded separately for the bounds check and for indexing card->ports[],
allowing a double fetch to bypass the check.

When the port index equals card->n_ports, or changes between the two
loads, wanxl_rx_intr() indexes past the end of card->ports[] on 1-port
and 2-port cards, or dereferences a just-freed port->dev during probe
error unwind after a failed port registration. Because desc->stat is
written by the card and the bundled firmware only posts descriptors for
opened ports, hitting an out-of-range port index requires faulty or
malicious hardware or firmware.

Read desc->stat once via READ_ONCE() into a local variable and reject
port indices >= card->n_ports. To avoid dropping valid packets if
userspace opens a newly registered port before card->n_ports is updated,
hold rtnl_lock() across register_netdevice() and publish the new
card->n_ports with smp_store_release(), paired with smp_load_acquire()
in the interrupt handler.

Found by the Sashiko reviews of v1 and v2 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
out-of-bounds RX port index path was verified by code inspection only.
Not tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index a1c6d2b..20c05a4 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -24,6 +24,7 @@
 #include <linux/interrupt.h>
 #include <linux/ioport.h>
 #include <linux/netdevice.h>
+#include <linux/rtnetlink.h>
 #include <linux/hdlc.h>
 #include <linux/pci.h>
 #include <linux/dma-mapping.h>
@@ -190,16 +191,19 @@ static inline void wanxl_tx_intr(struct port *port)
 static inline void wanxl_rx_intr(struct card *card)
 {
 	desc_t *desc;
+	u32 stat;
 
 	while (desc = &card->status->rx_descs[card->rx_in],
-	       desc->stat != PACKET_EMPTY) {
-		if ((desc->stat & PACKET_PORT_MASK) > card->n_ports) {
+	       (stat = READ_ONCE(desc->stat)) != PACKET_EMPTY) {
+		int port_idx = stat & PACKET_PORT_MASK;
+
+		/* Pairs with smp_store_release() in wanxl_pci_init_one() */
+		if (port_idx >= smp_load_acquire(&card->n_ports)) {
 			pr_crit("%s: received packet for nonexistent port\n",
 				pci_name(card->pdev));
 		} else {
 			struct sk_buff *skb = card->rx_skbs[card->rx_in];
-			struct port *port = &card->ports[desc->stat &
-						    PACKET_PORT_MASK];
+			struct port *port = &card->ports[port_idx];
 			struct net_device *dev = port->dev;
 
 			if (!skb) {
@@ -245,10 +249,14 @@ static irqreturn_t wanxl_intr(int irq, void *dev_id)
 	int handled = 0;
 
 	while ((stat = readl(card->plx + PLX_DOORBELL_FROM_CARD)) != 0) {
+		int n_ports;
+
 		handled = 1;
 		writel(stat, card->plx + PLX_DOORBELL_FROM_CARD);
 
-		for (i = 0; i < card->n_ports; i++) {
+		/* Pairs with smp_store_release() in wanxl_pci_init_one() */
+		n_ports = smp_load_acquire(&card->n_ports);
+		for (i = 0; i < n_ports; i++) {
 			if (stat & (1 << (DOORBELL_FROM_CARD_TX_0 + i)))
 				wanxl_tx_intr(&card->ports[i]);
 			if (stat & (1 << (DOORBELL_FROM_CARD_CABLE_0 + i)))
@@ -767,14 +775,18 @@ static int wanxl_pci_init_one(struct pci_dev *pdev,
 		port->card = card;
 		port->node = i;
 		get_status(port)->clocking = CLOCK_EXT;
-		if (register_hdlc_device(dev)) {
+		rtnl_lock();
+		if (register_netdevice(dev)) {
+			rtnl_unlock();
 			pr_err("%s: unable to register hdlc device\n",
 			       pci_name(pdev));
 			free_netdev(dev);
 			wanxl_pci_remove_one(pdev);
 			return -ENOBUFS;
 		}
-		card->n_ports++;
+		/* Pairs with smp_load_acquire() in wanxl_intr()/wanxl_rx_intr() */
+		smp_store_release(&card->n_ports, i + 1);
+		rtnl_unlock();
 	}
 
 	pr_info("%s: port", pci_name(pdev));
-- 
2.53.0

