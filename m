Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519813;
	b=JlFWbLC5elUC+6AZCteoQjnT0Bw2Z8hNaO58i+ZtxmtXylitbDCNv8WY13r5d+/dbdL8
	 56Z/WlksTLTtEsWNa2PYKL1B2rfDKOlFHO7FsfIF2ybC4OD3wz/pCu/YGqgdFGeL2f09j
	 qpIovPXB9XHP1psCZXFHMeCjo1wSKUmukfBqLWrIjsATDAPAyBx9W2mnUQxPUOksAkX/K
	 4gdNs16YADDI91809+GufP0qYWH4EQ6ibOnpOsHf4lCYrGq9duzILg8tfFHcoLHS0isBK
	 INfMMrOkZOUhvhnGKR1GEc7r5hyihZ7KSSbTihUYzk65X1uKdEvW8Nf6MzlSvksw2NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
	b=CxkOwfZe5O6Ayobomagx44/VScUO+baB+3Ee/IKJoYLTGgNGWMaCExmpkQRqiIIcapJP
	 pBKcGAeP7CmXyM2RcsNMxgUe85npoZvly5IxiIccgVHBuP7dgrlQWM4l4yEm3/QGG8XVq
	 2upiaTmwfAdJXqXpUqcyo4qWzqO//9M7nKlpySBxuUdRvUfQMx62MimA2k7pxvm4H14Rn
	 rNH5nE2r0UGOwFWbiPyAglawMqlsCdRqEYNKdJvyyzkjCeKEB/a4U6Gs+l9ohou5cKBha
	 0yPf9Bk/uaa81OYpMDC1UuNebr/GCov/bL5Tc1D7MwkDP8NWgLrqrE3kadbqW0fShCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utl4KTsG;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD689606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD689606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utl4KTsG
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2201496b3a.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519812; x=1799124612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
        b=utl4KTsGU892TOKXgc9I1R8z2UlTz/SQtFRcAxMNwhVVN2nfqiShqCUUf2tmDS7vjI
         j1JVHvFP81TFCLitu0bMhffPIeQNNHCARF1yUTI7y97LOpkxKXr6g/9cMYBfy7VjGwlj
         ziV9de1SUbn62xjaZXdnYAKqNT8xxrLSgocqg6hSjBH05UptMfhW+pRJv7qqDt007FWf
         fIY9Cb/tSoiDrK9fAdrdjDBtM++Hd+DpaBkurKUfM/nOSYyCAQpZ30aTgCTawSASfB7j
         zVxfmEDGzekkYEjxatORXhUjjimCEqUs+z+eaisAo/MlLmrkocCs3chbXSK93Ov3/6f5
         cj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519812; x=1799124612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
        b=vEp+7mAsFKLHRipkTwOKRiPaR6YqTepnwiW5T8fTIximNm61tkMQF2F2MTMEYBDAIc
         b224lV1gS4qDQ+Jmzzx/7vY9LLX4W7LY0hOsH8/W+vuDMLMG54No8Jske3gNpfnmDlZm
         LmJCuGXrq0Bp+/b1LmtOkgHCVmMTh44Mfj9NOyTh6fxhBbqt/kmTNjhE32OFDBMDuA2L
         oSNk6FWftV27k0ldGOA4oBbOjCSUWJu1HrIhmvjLH6Q+SEhQMdTX07RY4eGdTd7zRH3y
         JgxH8wa27adZ3arG8CJWiZSFHsWMTzbhYrYfAE804prPX0C9mJ/+qRaCDBPPJlYAVZJ9
         qTBg==
X-Gm-Message-State: AB4q+uGzNFLWhC4MgOrnRlv4y1948yiNeWf8kRsGcSgHEOKaL0BARZVU
	PqccowVr0GbPPxJjaEwqzWuRlwY13sv19Z6gJ8jHKnPThiyBDA7kMtQ9krI1EQ==
X-Gm-Gg: AZFdTZfLrKwImiOfG2csUdJvPGpgb6PSor7YZSf006VT+dBzQiXa0Fr9SwpV0ilJCrW
	OqjAXD3zpJVfnUc7FNKKgqtOR9UOK975d7/k7SViIqXfEhojeLcf0WEWwzpYwUD1QsD8NVfrJKr
	A9zrJn6NbxX77WJNsJXqkiIA+rKN0wXiAUdw6WqD5UY37gQPPvnBWmX23t3KWjbImp5pPKfkY0j
	x0pfZgYNXEPht4RgswAqiOPAAJuYBDfHzooEk6fXwelugNm+9KkFIWIsJE3YOWF4C5pjMdrNP8V
	jvUK2DvUMV7CRpbHMAVDFSOpYH7yefGyooOcQAvPuJEuif8z39TsShFfSDIOZN7C7o310mrlkYg
	DvcMcRlyia14aqin2sIB+9+NceGvQOhln5rUlJDN0enr+cNdGyjuCC9am6pUfrZl5L2pj4oDS1E
	1rVvJ+niBRQ2u0RwUiiftdt55BCnbu3W8rwCREn65I9POeYZxEWlk/rAM/9bH8IcvqwI6ygXMqj
	apAqiVaMNaPy/FJ5RghAiQ+Wg67pq9bxsC50/OdwkuFdKJCPfdY/2HnpamAujZS80pof8tx647+
	128Pu8iggrJ9Zbkxqoy0sQ+6fU5eR1WemhQjL3uoojXo7NVUTBOfMYDSQ+SQmVnYLGkxHMYKsg=
	=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr16589722a91.63.1798519811943;
        Mon, 28 Dec 2026 20:50:11 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm19497886a91.7.2026.12.28.20.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:50:11 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: macmace: free IRQs and DMA rings in mace_close()
Date: Tue, 29 Dec 2026 12:50:03 +0800
Message-ID: <20261229045003.2619124-1-0xbeac@gmail.com>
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

Move the free_irq() and dma_free_coherent() calls back into mace_close()
and clear the ring pointers after freeing.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/ethernet/apple/macmace.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506e6..fa44c8ac8 100644
--- a/drivers/net/ethernet/apple/macmace.c
+++ b/drivers/net/ethernet/apple/macmace.c
@@ -417,7 +417,8 @@ static int mace_open(struct net_device *dev)
 
 out2:
 	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->tx_ring = NULL;
 out1:
 	free_irq(dev->irq, dev);
 	free_irq(mp->dma_intr, dev);
@@ -437,6 +438,16 @@ static int mace_close(struct net_device *dev)
 	mb->imr = 0xFF;		/* disable all irqs	 */
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->rx_ring = NULL;
+	mp->tx_ring = NULL;
+
 	return 0;
 }
 
@@ -742,18 +753,8 @@ MODULE_ALIAS("platform:macmace");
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
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

