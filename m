Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012355;
	b=eTnPykntaqaNxpe1fpGfSnAgp5HfDDNPEYObHWWf6KyQ8CGosZt9NVEsCRn9GO14Y2nf
	 XFIRr7idqNpiOtYsr5OZVqdtrNHR83EWwZBxLZ1nSj0b5T0BCrBopbZmEcYncBQxImkVL
	 CbUeoaZAAD8zSuznwGaV5xydmtLatFLKFykKrWOWEppq8MFKTCR4zIjcOIkCKFMimgnKn
	 iwNZ0ekjMLegub8a8FuQTtT6VUQQfm2g5YmSuPK8PHpoHU9CO/un5cIuIw3szRop1JJZ/
	 7VKRgcvix+jeUltDKajhtTuSTsKLCx2dcAYQQLFIaRG8Q8d+P9sCcp8vjvDxdvarL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Qz0ABX/mTusKur2ZzOgESyuAgmjEroRxaTknsTh3K7o=;
	b=3XbdtJSX2u1aQUMjffKf5qsYsN+RzpTAnZ5upTvUhFE5uGCD0vIIg6Kragw2lW4/+E03
	 P9EH0NUabGwOhjE1mnmo3E+KWx9Z77mgOB4QGOh1NKkz0n1QqRmskTBNIfQo94xSsZawX
	 qQHo37R45UA/Tto6k1RU3b6/TGCYBLiOHOcap7baYv+oIJT8UJBintyGGVT3qD8TpObMX
	 S/vIlvmuJD7/hjB/RP2umCwSN+8UZOclXyGyEYOgT5R/MbNXpWU5dv05OgIfVjLfYDXQg
	 1xfyu48eVUiTSP0aCVTezuh8ntphaDGv+hsBa3UgHZhGhFROOIWUOgtCHQLnk93muDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qqHzGG;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6959606A691
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 07:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6959606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qqHzGG
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e62bd929acso802177b3a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 23:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012354; x=1798617154; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qz0ABX/mTusKur2ZzOgESyuAgmjEroRxaTknsTh3K7o=;
        b=C0qqHzGGTfjLcDUTZchDfCLB9CpWZt8PN+MTy2mhhbxYBW67VKyjFXuz/8wM90BHCz
         PQ/oHAtJ55CGzpmUJDOLhx9kBUbH35WbSHnt1Y6n+ETmzdDNMkIGblSg8PQ7tEJnc0W/
         j5R2v0wAZC71LtUeY6YoCNW74wSeHJHHnUv7Hcm50I2PMrgJig+LjDuKz028V/2DWHmZ
         GG3VzjUT6su3f71YYu59P1LDNnRnXyGpasZO/DUyHMNYSTfaP+XrjPfV+vbgL3JmhSKR
         lU/nLQIMv7KbTzhMXoDrVhobRKGVK/w2S8LlHB+rhN73wWeBivb86W4oxGRedL2hqEKX
         qaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012354; x=1798617154;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qz0ABX/mTusKur2ZzOgESyuAgmjEroRxaTknsTh3K7o=;
        b=AJuO1dvXvfW+8FLDHwb46M/w1Duz3lKU99NUl8Ma8vMgZTaZ+fCxzDi6TkwymuNSey
         y+OexjoLBxQELdHlATgkyL82lrszOaRwS749pWnF0PPtidlkYZR9yYS9ws/9B1rV6pL5
         /D1E2r0im2fUeuZj/Hf5eaB6gS7nQiFsaRX9TlDXo9RubLY7EBdz8bQMDrsG837/fE75
         7RPuwwskUEOW8H/samW+jrws1v8HQZIjPDrcPLZdSzvr8EeYCQy+UDGGBvjo63ONkNqu
         MI6Z4REbchOIYtWr7rsHEiCfvyBOwcYeD8/Oor8I2TTFMjnzA440XOKWWbL3dB3V1s/C
         yA4A==
X-Forwarded-Encrypted: i=1; AL+hErGEzs9cw8GXLQSM3bP5/8YA6DIlWufxTqSJgu0zJ+LBfBVSxrA/TpeGv7uqqFVI7K/IPm9sbqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHENRRhd+INjUJtLX11Bkae8J3Dy5kIe2UiCTKxwcdiCMX0zSiI
	GNlDN5+bUMdyyv2e1yZdYEz/dHwRBeZZ1Uui+I+VL23iZJi/wyBE3Y5F
X-Gm-Gg: AZFdTZdqo2brrFufriRwRCYeFJefWsdwifJmh1yPFvi1BHwjlZqUlmPwT+CuNuhDf83
	MdLM/weadRKqm2tdQF5OBTrt0u+h5LDaHUbFQw7QtzCKil0K3tVsWkfhHP/OrMkXi8gusgaU0O2
	Iz2jP771whoH7MjdMmqBffErJtLKIMPA+5pPsJqS37GvMMMr70u2vnSH3UZCHRL69jJMMpkevGg
	dPilRKdLlWXuVwgJvNGqmNDhPfKjl4pJw0AGXUWe6t3QJLROaYgwudNQALdh109w9vKMkK4pdcD
	k+A9Xp51842g7YLtJAaDHWUHGTIaivMi7N1d7Kjv9Gbjdgz7i6/gZb9IhFfR9TUeqzgQpqTdABF
	hnzkbwKhTZeg5NfuAxUkIk+rEygzfU7CDk/e7hB86UTk9ypcI/eU56F1SP5Xe9V3A8miQF6P7B9
	qsDyQlyapuUBZBwk3B/GvN108Fi2LoRBK5kkaOvt2V5tO5wYTcrnnDxZ/bKFFBxW63LBYlmoUHZ
	yzJSpPlZhkdgffOCyo6l+KU5xq9RrV2zd2Lht76rFqSL316nXFjNpuM5pK88DpIjobkErxuprP8
	Ob9hilh3CyYrIPY7bMc6FSybON21IDuxarqKD7yt9/x3ziCUZ5rPzpop/Gsriw==
X-Received: by 2002:a05:6a00:4aca:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8f274da6862mr4035567b3a.10.1798012354093;
        Tue, 22 Dec 2026 23:52:34 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b282sm9853538b3a.11.2026.12.22.23.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:52:33 -0800 (PST)
Subject: [PATCH net] net: altera-tse: fix error unwinding in tse_open()
From: Alex Guo <alexguo1023@gmail.com>
To: Boon Khai Ng <boon.khai.ng@altera.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Vince Bridgers <vbridgers2013@gmail.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:52:27 +0000
Message-ID: <179801234770.3133253.5674040988662800985@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list

When phylink_of_phy_connect() fails, tse_open() jumps to
tx_request_irq_error, which only frees the RX interrupt. The TX
interrupt stays requested with the net_device as dev_id, and the DMA
interrupts that were just enabled stay enabled. The next open adds a
second handler on the shared TX line, and after the driver is removed
the old handler can run on a freed net_device. The RX descriptors that
were already handed to the DMA engine also still point to the RX
buffers that free_skbufs() releases.

phylink_of_phy_connect() fails for example when the PHY device is not
bound (PHY or MDIO driver unbound or failed to probe) or is already
attached to another net_device.

In addition, none of the error paths after init_dma() call
uninit_dma(), so the SGDMA descriptor memory stays DMA-mapped after a
failed open.

Add an error label for the phylink failure that disables the DMA
interrupts, frees the TX interrupt and resets the DMA engine, and call
uninit_dma() on all paths after a successful init_dma(). This matches
the teardown order of tse_shutdown().

Fixes: fef2998203e1 ("net: altera: tse: convert to phylink")
Fixes: bbd2190ce96d ("Altera TSE: Add main and header file for Altera Ethernet Driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - 4305fe232b8a ("net: sparx5: fix error handling in sparx5_port_open()"):
      ndo_open did not unwind earlier steps when phylink_of_phy_connect() failed.
    - 25c1f6111034 ("net: stmmac: stop DMA before freeing descriptors on open"):
      open error path freed buffers while DMA was still set up; fix mirrors the
      release order.
    - 6aae1bcb41c7 ("net: altera_tse: release phylink resources in tse_shutdown()"):
      same driver, incomplete teardown after the phylink conversion.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/altera/altera_tse_main.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/altera/altera_tse_main.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/altera/altera_tse_main.c b/drivers/net/ethernet/altera/altera_tse_main.c
index 9eed0be4411e..f8814286ff9c 100644
--- a/drivers/net/ethernet/altera/altera_tse_main.c
+++ b/drivers/net/ethernet/altera/altera_tse_main.c
@@ -952,7 +952,7 @@ static int tse_open(struct net_device *dev)
 	ret = phylink_of_phy_connect(priv->phylink, priv->device->of_node, 0);
 	if (ret) {
 		netdev_err(dev, "could not connect phylink (%d)\n", ret);
-		goto tx_request_irq_error;
+		goto phy_connect_error;
 	}
 	phylink_start(priv->phylink);
 
@@ -968,11 +968,19 @@ static int tse_open(struct net_device *dev)
 
 	return 0;
 
+phy_connect_error:
+	spin_lock_irqsave(&priv->rxdma_irq_lock, flags);
+	priv->dmaops->disable_rxirq(priv);
+	priv->dmaops->disable_txirq(priv);
+	spin_unlock_irqrestore(&priv->rxdma_irq_lock, flags);
+	free_irq(priv->tx_irq, dev);
+	priv->dmaops->reset_dma(priv);
 tx_request_irq_error:
 	free_irq(priv->rx_irq, dev);
 init_error:
 	free_skbufs(dev);
 alloc_skbuf_error:
+	priv->dmaops->uninit_dma(priv);
 phy_error:
 	return ret;
 }
-- 
2.43.0

