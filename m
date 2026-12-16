Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458745;
	b=rg4GRDa4CBcTFrFsXEEWlLo5PtPjqvk7Tk1Qd+4AplaOk3xO3fjVGzXt5ph3eKZcdz8/
	 hUga4+wcbSRF3WGt9i27L0vn81HOQvVFpfe2S3qpEC09NUNrb3oK9LQ6B6SVXr+tCo9XV
	 cOrvm5KNczHvjuuOANwtGVl0gut5/Pnh40pZmZysIM34zsSJtdGM0ViTmP2SCESJ1Iz9Y
	 IrJw1xCcd55sLidJRhevlCYRdvvEM4gcHRlA+vtN4zAMkNj/Q1X84CAf79lZ77vyFfASg
	 SDiTwlE86UBAp0y5f+NL3VHaNO67SAiICbUotNHNOIse9PcCziq5liOIPSWs5+ySf5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
	b=nZPLFSYchNffTdhNQdj6dHdQwceqXMHOdYHMw5M/pI2Y0Y9kDlH+h2RYUKnvk7OcXam7
	 1Q8ZuPBCBuPnoBu0cvfxRrRAEtFpsW2rvQIVFJxfsGCrPOwgdE8r+X6TDh621oJ7cvKsv
	 rf0dPd8owQ201xYcuukdw/T3OxeFuZJdlfSh/wT+QCr6iQPpr0OsJ5khRnOVzGWT4U/CS
	 2jCCFvehFlUJG6r8Dm6sVJBiMsgxyb7rQ4PZsrP8ZE646bAfCzyMpDeBwoXrJ8j7TXRVT
	 xfMclaCNQPgRnRbHwHC7r9MlnTw15oabJhqPPRQMPGpGuMeFYaRsnXAMF4IyWETYLaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMqH0w3w;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 093C6606A68A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 093C6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMqH0w3w
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55995a9ca3so19062066b.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458743; x=1798063543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
        b=PMqH0w3wMFw3oEywmODfWG1iWUqkl2kSxNx43ccb6yiFXsIEdHxQUhPiA46QSXe/W6
         ljvREPWx3ZRHHQijxL/p4ce7z1wV7ayEi2VOs+GetjmUjpKn80VVFFzw3WyrXtEpyXC9
         7pEIbtgrRmfkjZhOQKJSog+gLy5Xa0q3sbP6S/a8v6tvegPIjymiUcXVoEVGdiUZL0xl
         usK44cErH5xEs0ez+2cFp1xxtuUVBmWVbL7x/ezSUzTa/aIM/mLYCLSdXLHPVfJG8caD
         TzrqJODewiRXeuHHREpSPjJv16alk4GU7GUj7KVlv53Q8BfsKQmH9lD8TC7oX+/i20cO
         tGkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458743; x=1798063543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tVntm44O7ScqBuTx/KdKp1/PDvRTaRwb9oUdRN48ZwI=;
        b=tTidTdHniRO2lS2IycpOM5jA9oOUBiZY+oBxpWoIaud99MoNSHy4cYpDVbuJdg3srV
         /7TzDAmH9BJceUQW7Y8zQvSwnjlwbEncKT+dDBizQtZGzDvZEEpAu55NKDl+yaNDUueo
         z9gXrIrOH3kCmgtznMYC++nvyB9nVNU1foYt0N8aS+dLElynmO7UNYFLk6ldZFrmQzJo
         yro4j/YlKsa5V5+L0uK0coMidoY37HapRVRAbuBKzOLk4WCDun3s7eyy6xuGOSMu8QmF
         Wg3s0l0pw1mhqBPZmAzHnhNZczFAuzWXngfivMHjg+qzBwSd0jpcMAgNXmi3pESzavnj
         eBrw==
X-Gm-Message-State: AB4q+uFgNzPHGdVVefFA+ZTLjb6O68MCCjQCYaUqXxCUs/MtQgdzH8BD
	uuSxHvl9KS7OKP51/5y6HHuYw6q8ehAEAxbtowXM3cUeI7kL822+HhkdmoshAm3B
X-Gm-Gg: AZFdTZe2oNPMOphxwHrFrp4/sPh1BS7TR3GOezQWAOsbCiBp0RfiMsgrhf8lws/DZqf
	YNtdBIsEQwr2GD24Q30GhSBc6sMiiJU9sdVVQIkt46h5fCVDgdRN41uE3n6c90l6yN0oeOMQSRH
	+3UwypKqSk7n/XQIF/vVQUQfszNhNb3Th8n8a9H5hIqCCZ8VDSw272brEMTBmQeLIU/bgFlzXH+
	6Kk6wx8HWQ95IIqIy8fNty94gfJOdo5Tgxo623VWYNYeKIZMdkSGZq8krirsWsyV8BN+11abm2I
	Q37WCiGCzs9UFNNMpTOmvBcq6ytrugqpekWVxZ/MBLoZZRgEU5phu01XwkTVWRLsr8tZpYngTDk
	hQCZfynadnwkFqrzS9hJFe6PbO8OC+JSQKwwsJ5YrQI9c+UPswt3jyIz04vc8thLkbbZEKm78wF
	Ex+fV3rGy2eFrilXcR4cNGnqs9MXS44/efZX+NA7IzwX8vI8BBzk6v4ZWzM2YJq8q+LdsWhWbGM
	VXhdtglbudkle8avrDAEyfGlHBvME4QOH7Jgc/TbzZhQTHPMZhvi/sI1t0ApEOt/QrgmnxxyvH6
	56/h4vTw9spappxm63Jxe8w8aJafEfPKLnNXcmKRGWPo3r20eXo7fTtOdpIm+k3yLGPyqg==
X-Received: by 2002:a17:907:c21:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56751e2d8cmr255929166b.28.1797458743396;
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecef67sm116984766b.50.2026.12.16.14.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed, 16 Dec 2026 23:05:34 +0100
Message-ID: <20261216220536.320251-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

The reset GPIO is only known on BCM47xx, from NVRAM. Read it from
"reset-gpios" on all other platforms.

Use logical values for reset, so DT can give the polarity. The
BCM47xx GPIO is marked active low to keep its behaviour. Use the
cansleep variant, the GPIO can be on an expander. Errors from the DT
lookup are returned now, so -EPROBE_DEFER works. On BCM47xx only
-EPROBE_DEFER is returned, like before; other request errors and a
missing GPIO mean no reset GPIO, so these boards still probe.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 19 +++++++++----------
 drivers/net/dsa/b53/b53_priv.h   | 15 +++++++++++----
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..4ba1b0dab1d1 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,16 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (!gpio)
 		return;
 
-	/* Reset sequence: RESET low(50ms)->high(20ms)
-	 */
-	gpiod_set_value(gpio, 0);
-	mdelay(50);
+	/* Reset sequence: assert (50ms) -> deassert (20ms) */
+	gpiod_set_value_cansleep(gpio, 1);
+	msleep(50);
 
-	gpiod_set_value(gpio, 1);
-	mdelay(20);
+	gpiod_set_value_cansleep(gpio, 0);
+	msleep(20);
 
 	dev->current_page = 0xff;
 }
@@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
 		return -ENOMEM;
 
 	dev->reset_gpio = b53_switch_get_reset_gpio(dev);
-
-	if (PTR_ERR(dev->reset_gpio) == -EPROBE_DEFER)
-		return -EPROBE_DEFER;
+	if (IS_ERR(dev->reset_gpio))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
+				     "failed to get reset GPIO\n");
 
 	return 0;
 }
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..c329411dbb28 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -488,19 +489,25 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	}
 
 	if (!gpio_is_valid(gpio))
-		return ERR_PTR(-EINVAL);
+		return NULL;
 
 	ret = devm_gpio_request_one(dev->dev, gpio,
 				    GPIOF_OUT_INIT_HIGH, "robo_reset");
-	if (ret)
+	/* like before, only a deferral is fatal, else go on without reset */
+	if (ret == -EPROBE_DEFER)
 		return ERR_PTR(ret);
+	if (ret)
+		return NULL;
+
+	desc = gpio_to_desc(gpio);
+	gpiod_toggle_active_low(desc);
 
-	return gpio_to_desc(gpio);
+	return desc;
 }
 #else
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
-	return ERR_PTR(-ENODEV);
+	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);
 }
 #endif
 
-- 
2.56.1

