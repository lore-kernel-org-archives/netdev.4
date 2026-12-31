Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702700;
	b=uATucfOA34DlkUZL2xdRfw0wbKXdexSeJaikdYwekPMwi7ex0EpBDadKAAB/FPOeggBi
	 xent4x6xTHaGLzyEJhyTT1S3EVxMV74rZGyENPnB+l/MngyiSAFNSu/MXda/tk4q7JdzE
	 AcpxwWLRsGKspxWaee35VqgpyBwhRsLIb770BhfQ3QRn3hY1N1vnOf7aaQoalG+k27rDF
	 2z6JO7GxkLkpPBTthXMaOdKeV1+3lUK1kI/15NxzcDIQ2hzNFhFNwYjUcYWNPWaDn12PW
	 oVE10BFObQhiBxRvgJpX6oPcwBfNQ6mf+qi/kL2zX0DlQMY/pOy+YYq/Rt5VRNoRk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YKYzj1Xv1iPW0o1ZLbb3ofE+cg3XN/eeVRqsqdNF53w=;
	b=WbRc44cnTHNOnjj8HNofuYkVYGA1LDExb8g1ofngWaTQYHPUKdQWOD1UewEgtACfPNGP
	 qgPtzqfM5HXCHjqR3nYpebAVihf6f0szQW38gGi3KzNqqcniyHeaFe0xdOWcXqcu5uBcx
	 zOudyrK3JB9chpDAP89TB7g7YrTFMxdzSTIb7mit511Uoe66ccqTMMGhzQG0NBCoZaPhl
	 AuIM2WfjNtP1ay0FIZzGxnaunO3Rx5RRDRmot5PL9i1FkGbXXVkDPmfXu5xuRq6ubHa1x
	 mtbPP9O5Bmfz+plGTHtqqn57BRIDNXIrWSIltnqxHL7qfDIuEciEbTVc8Fy5ONEOX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ye4zaH/U";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406D2606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye4zaH/U
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so6618766a12.3
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798702698; x=1799307498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YKYzj1Xv1iPW0o1ZLbb3ofE+cg3XN/eeVRqsqdNF53w=;
        b=Ye4zaH/UuGxeEZfbFk2T3ruNwzTrJnKoTnn0aGpYCkE1lQUzpDHf4OtsN/FM7kO3dh
         Yk6Btne3SC3eqZAg5N6VjJdIhWzgfexqFMEL67Nm+i/qrg8IqFH6GLLzqMWrXp3MijEU
         8ZfEVI2kW9caYv4jtUHfsHYzNiveHrrvxydO2tJhoVSRe2sByXHmmOMGzgcPFedz+Rfv
         R0gV4sG3K22YUq25oEOM7NXUEyZ3J2cA9zqwI1DEy/jVfHZa9yWIjPY0Q3DA9oNzhvHe
         K/ugvoN+lPBSljQjnF7UAGuFeqA9ef3cRKy16AkXyZor6iPfW+UFCfKmzb0leDd0dVEs
         KtfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702698; x=1799307498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YKYzj1Xv1iPW0o1ZLbb3ofE+cg3XN/eeVRqsqdNF53w=;
        b=Z3r8GjVS6xSXaMCfi6AadoqEl5Szdtxc2jgH7arWGeBEwfZDyBGyGdB3hr5Ea5pIlf
         0X1VuxcELB89Qod5x8jaSMsDeKuhIOiTxsPEgG8DMmivwyMlS5+4R1kJPJ4BPAx97YoF
         hqptvD3ca1BjDQpZ5pEOnc9DWEGdvzDmodQds5541lOwmwnZmYlQWyFWI04B1DKU1S6O
         moT//tibN0ibZ001hYDA3b3kJHPTcJibKQEKKG52TavsJHX+pYA/NgN9DOM7/axdbsV3
         hoDUi1673a6T/Tr9zpwn/VuVnN12j+uABdx767iQF/hv+LTwiXqAyLbdIgw4rpH0fH+q
         H2zA==
X-Gm-Message-State: AB4q+uF/+EQQVjegdfMVj2w0h3g3lX2DgATz9x9qTc+GVUhv6eqBwz7r
	ysenMEJGYxu1esFAC1SoOskkFxS4kG3cTxU4RhUsDrPwv4n8XKnU56e0
X-Gm-Gg: AZFdTZd9SRyx+3/Lrz5vGdfUDJCeGBVwPM9W7J7Ooj7+soz+mKrA8Tt/VJcTKmuDUsa
	jvUsOu2/5du8kTc967oc6GARAV068s6g1HrejhkJ0d4VvdV5Dv1MpxEImW+m3OQku0dn/yx+Vul
	nfaFuuoSncrt7tH0imjw6Hx7NKaexR+zzqdX8c5ufH+QLqSBdBEpUtTc9dV57bKROop4NLfg1Cy
	i7P+oScxFl3rtiH0YgG7sNk7kE1OgzH5s7/1H9WTdlgB5aNKwIzvAxjLP1Vbdd333GyX5IftHJF
	D98JG1WUXK2TQvmWTwStIETpvy5kSPO/ZT/j4d9i+ClrF1pAqrKDDBH1jBDoetp7ZZQsptHYuRC
	FNXO6Qfnd3A3yQoYJ3EQAcFCMym2ujoEJewFPF7PvK4A7f66/2MP4OrpEQ5O9byqTgtlD8d5l9n
	8RsOTS3qOnKiSxLV1Kdfpmabh0hMQRetO7mWwz9k2B4HlECk+AN7HfDESGjcxyiNEe3RkbYpXz8
	nxy2IEKSTZmdftOWwW4q2kvkq5A31GpD/Ejv+h0LKQ1f0sBkq88Q42IsM7DQKpc9FTziHUrqb6u
	/NmMG/S+IaKtBkh5pJc4IqcjlI8iAE5SmXA=
X-Received: by 2002:a05:6a20:a124:b0:430:23ae:8c7c with SMTP id adf61e73a8af0-430ddd08479mr25032938637.50.1798702698467;
        Wed, 30 Dec 2026 23:38:18 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce46f97995csm10348595a12.20.2026.12.30.23.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:38:18 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>
Cc: netdev@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3] net: macmace: free IRQs and DMA rings in mace_close()
Date: Thu, 31 Dec 2026 15:38:10 +0800
Message-ID: <20261231073810.2236865-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
and dma_free_coherent() for both rings.

Removing a device that was never opened frees unrequested IRQs and NULL
DMA buffers. If mace_open() fails to allocate mp->rx_ring, its error path
frees mp->tx_ring and both IRQs without clearing mp->tx_ring, so
mac_mace_device_remove() later double-frees them. Re-opening after close
also fails request_irq() with -EBUSY.

Move the free_irq() and dma_free_coherent() calls back into mace_close().
In mace_open(), move the DMA ring allocations and mace_dma_off() ahead of
request_irq() with reverse-order error unwinding so an early interrupt
cannot see unallocated rings. In mace_close(), move mace_dma_off() after
free_irq() so mace_dma_intr() cannot re-enable RX DMA before the rings
are freed. Also pair netif_start_queue() in mace_open() with
netif_stop_queue() in mace_close() so the TX queue does not stay stopped
across reopen if closed while a frame was in flight.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
v3:
  - Drop the redundant mace_dma_off() in mace_close() and instead move the
    single mace_dma_off() call after free_irq() (Finn Thain).
  - Drop clearing mp->*_ring and mp->*_ring_phys on teardown since nothing
    checks or reads them while closed (Finn Thain).
v2: https://lore.kernel.org/netdev/20261230071235.1412991-1-0xbeac@gmail.com/
  - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
    to recipients.
  - Move ring allocations and existing mace_dma_off() ahead of
    request_irq() in mace_open(), with reverse-order error unwinding.
  - Call netif_start_queue() in mace_open() and netif_stop_queue() in
    mace_close().
v1: https://lore.kernel.org/netdev/20261229045003.2619124-1-0xbeac@gmail.com/

 drivers/net/ethernet/apple/macmace.c | 74 +++++++++++++++-------------
 1 file changed, 40 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506..c27ffb7 100644
--- a/drivers/net/ethernet/apple/macmace.c
+++ b/drivers/net/ethernet/apple/macmace.c
@@ -369,36 +369,38 @@ static int mace_open(struct net_device *dev)
 {
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
-
-	/* reset the chip */
-	mace_reset(dev);
-
-	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
-		printk(KERN_ERR "%s: can't get irq %d\n", dev->name, dev->irq);
-		return -EAGAIN;
-	}
-	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
-		printk(KERN_ERR "%s: can't get irq %d\n", dev->name, mp->dma_intr);
-		free_irq(dev->irq, dev);
-		return -EAGAIN;
-	}
+	int err;
 
 	/* Allocate the DMA ring buffers */
-
 	mp->tx_ring = dma_alloc_coherent(mp->device,
 					 N_TX_RING * MACE_BUFF_SIZE,
 					 &mp->tx_ring_phys, GFP_KERNEL);
-	if (mp->tx_ring == NULL)
-		goto out1;
+	if (!mp->tx_ring)
+		return -ENOMEM;
 
 	mp->rx_ring = dma_alloc_coherent(mp->device,
 					 N_RX_RING * MACE_BUFF_SIZE,
 					 &mp->rx_ring_phys, GFP_KERNEL);
-	if (mp->rx_ring == NULL)
-		goto out2;
+	if (!mp->rx_ring) {
+		err = -ENOMEM;
+		goto err_free_tx;
+	}
 
+	/* reset the chip */
+	mace_reset(dev);
 	mace_dma_off(dev);
 
+	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
+		netdev_err(dev, "can't get irq %d\n", dev->irq);
+		err = -EAGAIN;
+		goto err_free_rx;
+	}
+	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
+		netdev_err(dev, "can't get irq %d\n", mp->dma_intr);
+		err = -EAGAIN;
+		goto err_free_irq;
+	}
+
 	/* Not sure what these do */
 
 	psc_write_word(PSC_ENETWR_CTL, 0x9000);
@@ -413,15 +415,18 @@ static int mace_open(struct net_device *dev)
 	mb->maccc = ENXMT | ENRCV;
 	/* enable all interrupts except receive interrupts */
 	mb->imr = RCVINT;
+	netif_start_queue(dev);
 	return 0;
 
-out2:
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-out1:
+err_free_irq:
 	free_irq(dev->irq, dev);
-	free_irq(mp->dma_intr, dev);
-	return -ENOMEM;
+err_free_rx:
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+err_free_tx:
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	return err;
 }
 
 /*
@@ -433,10 +438,21 @@ static int mace_close(struct net_device *dev)
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
 
+	netif_stop_queue(dev);
+
 	mb->maccc = 0;		/* disable rx and tx	 */
 	mb->imr = 0xFF;		/* disable all irqs	 */
+
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+
 	return 0;
 }
 
@@ -742,18 +758,8 @@ MODULE_ALIAS("platform:macmace");
 static void mac_mace_device_remove(struct platform_device *pdev)
 {
 	struct net_device *dev = platform_get_drvdata(pdev);
-	struct mace_data *mp = netdev_priv(dev);
 
 	unregister_netdev(dev);
-
-	free_irq(dev->irq, dev);
-	free_irq(IRQ_MAC_MACE_DMA, dev);
-
-	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
-	                  mp->rx_ring, mp->rx_ring_phys);
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-
 	free_netdev(dev);
 }
 
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

