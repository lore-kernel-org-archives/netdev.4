Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006173;
	b=yAhwUIOyvor1kUsaYArVh5uCr2sWwjR3GnVyEUFvibdGkK+4gF+mPD74G5lPOPDAvNCc
	 KUR60rcrhmyBm24Yr8MNP4yijY1o9rfAD6Qq4xbgU2ZHNMk07xKhKsE5ThB5s/S45Swt1
	 vl8CdA0W8ZibyQlg/IVieuvqIVfq8VWBusY+AXcRT+2y0nAm/wKeewscJS0Lq0abHCSkN
	 KeNV4xWy/YP88SS9TZimxkvC8U9yZe0mlh9fSZ4DqaBwzHdPOtm04qNzuOcsFFA8CpfQW
	 6Vew1413SaECie9yGkfHDckiDQzT59q8kjCsuwwOir7NCuf5E+kLdOrrv8X5eWnHd+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OKwhpEx0QOvvsBULIaLaiUEJt6AHlr01EXWMNNNbqOs=;
	b=UQ+zS6CQusMArDuw27GbaKCbbMq69A8pq0j6ZIe3GIiCyOj3/xCCT3GZjKRfxuXxCynk
	 2b23SU2bouYMnjdVGaR2hhVO3RBP0TwkeEYUHqj4fRVDTNSlxcwmBpPVPJhJTKaK/mxab
	 ff2Z8CIgXaU6BzRhU0Of7VaeZLLPRd0CLFkw/lpRCGYu2nsAe0rrFLZTmlxTV1FBc3pLu
	 oFvxSNWrLtxuiP0ERkZvb49s1Bcp/b9/6B8/04Ro+RZBYJNncRvXlET3AQmkTcuNWaF4N
	 dNhU6MhGJGRlL5YGL4piYPs5ukKVYMA+oUrYioXOdwwvEenEjULj0IouMxyKGICYYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWqrBvyA;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FA6606A333
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 06:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FA6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWqrBvyA
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f743644693so9893295ad.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 22:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006173; x=1798610973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OKwhpEx0QOvvsBULIaLaiUEJt6AHlr01EXWMNNNbqOs=;
        b=UWqrBvyATmoYj1ksmRixUBS8p88wr54YZZKi9ad0uIqn5zqLrKSyi16HFXNRY8vgzY
         7vXxIf+TwUkAu0aT3NMZgvwsXxmprfVv9sQV09ZuOytoWMWV5E8oWRkFqsalsX5tKKTk
         0HyWKqr5Piu2Kydq8T4PQf4fP3Aavy2MRqVM2/DrjPRi/j3TadV1ujP/CGQq3AcyJ9Jt
         tT6w/Y88BTjIQcN1SVWPaqnPZxA81rfwnXmf3FBsi73kWUDSgkMSWQLNRCGAoJN9nd8f
         CbpIDnyMVciSj50pF2hZVeXK866quCzYHV++il03phVjRn8jCxKjQ6E8OMzAHRxoovw0
         KC2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006173; x=1798610973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKwhpEx0QOvvsBULIaLaiUEJt6AHlr01EXWMNNNbqOs=;
        b=WtosRRv2E+W+zXizYZQj9+zrYIrBb72lIIjZELvrlqzkVfAi3ct/XLR79XoR2uMg9Z
         uR30VK9KjZNLedyH8Vt9s9vu5RcovwoupyeC60y6C8LPxUN41sRFsNpWOsh7L4mop+lg
         jbvl0HtzXePtXnlX4FPimRHSx1UaDtB5zZ2/Lryq7lDX0M2WIAcMx1LPicR47rqvEvMF
         7iXpbg5jh2RwDb8JInVwNS/gj/ddiraFzDismjbKJ0qnwPIk3RINeSG98Ha15Q4N0phi
         TuYpdEtiQrzGs9bCOla1JyQs65Q9yEZTnSGceGqquRycqKU9aauSRCJSaR0xDFF8Wi/J
         5d7w==
X-Gm-Message-State: AB4q+uHd9goWeD5E+A+FCIGhQOvBzwQXtgi+uTyW7equplig0UsQ7/MZ
	gGPzf9gQChzCYI/M2OrO5+tT+YgDutwFWjShn1Ypz1JrCVRXn3GXJ+7v
X-Gm-Gg: AZFdTZdfViBx3f1bp+eNvMpj2nECsJ5MGPh2sQoq/VlsfZ+5iP+ArQgc6hBgw+1ZPrj
	wDIyjqglHHCOxqfLOtVqr7EKO+pY9RzVNN+DznYiMzE+goHP5dcs/0WN8L4A4dtZG+TWNYB4dyw
	afVKQ8kXvH+TtKHz+Ax75NwqJtDwdnGQAZDPbRdbQa5ZWlQRtzbqUQJaYKr6EFj02uUV6Gi51r3
	5dvF2X6fU7EcpCgwiT6046enA6ZtV1a9pqQ33H6U5a4VMsL0xbBBtRKOL7OOmwoRxN5sJCwRUZn
	8IdmJaMZ+SgNXTeEOxv2A0qX+cK/4S9Zspv80PNSsTy4xC3HXv+FYmjHGBJEP7SlKdCjWRIEf8k
	BW0NZRvnEHR0oqbWxwZYpwYBRIlj1HMMp28BI4wkw7vW5sutZWKLz/bffQMzCdqY8zO2FiXsWWj
	soiacDS1oZfrsoVvBoxXuTKqsJ/soClrSpS1TGTpwfFc8wYjTUamdnMwXFF+esNC26QmR1+z6A6
	RKdxK7z6IakHWORWNHPBi3aJZHAOK6TFodBAlFq4Cx5c9Kc6naIaK93GgLSpR64SG8CBFOG2KCo
	Uvm3CoMkKAcbpbCAwdvEwqTM7aMogFmgfe9jQTQg5OFvRR++hvpVfCpbyIIOM+s=
X-Received: by 2002:a17:903:2301:b0:2f7:41d6:799c with SMTP id d9443c01a7336-2f77233b155mr38069535ad.46.1798006172789;
        Tue, 22 Dec 2026 22:09:32 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([188.241.6.34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afd35cfsm45612435ad.51.2026.12.22.22.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:09:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] wan: wanxl: free IRQ before freeing netdevs
Date: Wed, 23 Dec 2026 14:09:23 +0800
Message-ID: <20261223060923.2131214-1-0xbeac@gmail.com>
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

wanxl_pci_remove_one() unregisters and frees every port's net_device
before calling free_irq() and wanxl_reset(). Because the interrupt is
registered with IRQF_SHARED, wanxl_intr() can still fire before
free_irq() completes and dereference freed card->ports[i].dev pointers
in the port interrupt helpers.

Unregister all HDLC devices first, then release the IRQ and reset the
card, and free the net_device structures afterward. Probe error unwind
paths remain safe because card->n_ports only counts successfully
registered ports.

Found by static analysis and manual code inspection. Reproduced in an
x86_64 KASAN QEMU guest using an out-of-tree test module that binds
wanxl to a PCI device with mocked PLX and SRAM BARs and raises a
shared interrupt right before free_irq() during removal (hitting a
KASAN slab-use-after-free in wanxl_cable_intr() before this patch and
passing 10/10 iterations with 0 KASAN errors with it applied). Not
tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -488,10 +488,8 @@ static void wanxl_pci_remove_one(struct
 	struct card *card = pci_get_drvdata(pdev);
 	int i;
 
-	for (i = 0; i < card->n_ports; i++) {
+	for (i = 0; i < card->n_ports; i++)
 		unregister_hdlc_device(card->ports[i].dev);
-		free_netdev(card->ports[i].dev);
-	}
 
 	/* unregister and free all host resources */
 	if (card->irq)
@@ -500,6 +498,9 @@ static void wanxl_pci_remove_one(struct
 	if (card->plx)
 		wanxl_reset(card);
 
+	for (i = 0; i < card->n_ports; i++)
+		free_netdev(card->ports[i].dev);
+
 	for (i = 0; i < RX_QUEUE_LENGTH; i++)
 		if (card->rx_skbs[i]) {
 			dma_unmap_single(&card->pdev->dev,
