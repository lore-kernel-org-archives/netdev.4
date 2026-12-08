Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755756;
	b=3cSUeKlneUXfdv7tzYQvv24m4x5p8Vj12vuzJbO2E8wVhDtyELa4L+gf1hCXZhLaSo/Q
	 HOI6FYhoS7bB2BgMSTJfGX3815BWNfV4VvUwOQRRF0SQM4v0AkQh7z+BGIEAy8O4U+j83
	 lvxa3/Dtw1uOPPZJ9UFeE+Hpo0yK2vVAzBw1PUPm4BKt1e49fiuAfYbBEqo6SBG29IYqq
	 TVARKIZvcw2ag+C+0OdbQmYwz93be0jp6CwedJpxWTyepdVsB1QG/LjDwANA0Hm4Go7Bb
	 vYDXWGeKQI5OfAiJoz3L3484v75qERBzPF1l0s4HWzqLPIx7xpXB9SBtgRj6hz3ueeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUNquSGWyORcZf2pcMJM8Dpw+uKMVWZvZPMiEvFCJsI=;
	b=IvuakZe46XKaZQ4B6c0qCYEo96XGK9UoUehfIAQ0ZQ9vvGkEUpr/WU+sbGCqcHJ5PUta
	 zwyZ9Q42RdWhSTDwgZrZGN7nfXpiN5BWq/9sGVlNMSaihp/PhfaoPjh4DtqK0sZZ8hxbj
	 hUpYeDvTI8slg52QK+kfDg2dumUBGG7HZ0UKYA3l241miIQ3uBi3fU+kzCJVJEXwTHHap
	 x4BdOXxzySb9Ko3kuULgEviZaDIWGhhW99x28QRFV2d6oFvt+a9x9PZedpab1EbjERJkO
	 p8RPyDdwLijx1FCPYdOFeOsfRjEdEEka+htxs/qlFhiLr6gD8Luehm2Eo2j8Ml2IqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6uaZzl2;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8FB606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 18:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8FB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6uaZzl2
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso697462b3a.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 10:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755756; x=1797360556; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUNquSGWyORcZf2pcMJM8Dpw+uKMVWZvZPMiEvFCJsI=;
        b=w6uaZzl2qLUjiAJlVA+PIQD02NmeNR+OOOcqMkd7aYpjxRXKSyTkRFT0Rs1zLBtgDE
         uC0OkRuc3uM1x7yy4tAPSPj+H8L+teuGqb3Qy9Z0RC/OONInZjGq+UyqAaiZ+e9cNCZ0
         fX4MLSRAFP7uzAtY8IUBxro17A0gKvWrD85hE70STqEhPWE0jW9gTLHd5C3Cq/mNgUG0
         +JiPitJUyT6myv2yGyHwoNhPHM1f0rC7pnZPpzHt/42r5ST72ic0bE1ZQlttc4jw6BOn
         BPMCS3cYWgPe4zwC+fKkl4HBFhIvrqWL0dNQPF9+SjUapH24XtqPV7rDPVENqwllE5HL
         gz6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755756; x=1797360556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUNquSGWyORcZf2pcMJM8Dpw+uKMVWZvZPMiEvFCJsI=;
        b=ktuwPePZzHJh3pJ1Rl91nkGR5i1jNmV9kTynOGJBmEjaDqmu/i0JlcKeRlfL3sHjaO
         tmeTgMOfEVLtExUtCtB6K03IISEK322lcLMXqQzi8g6tVaUu6r0snCkl5xM9w374Hit2
         s7az8p2HYxjhtOwJBhzJt4L82NuqYz4LFyZhbl+UgWpQSQDpTdmUBgCaLoC5i//acg8w
         pgDDqWrKojHkG8YJn/F1NEuezTgH4u5KDvrk/VJmwU8RKOI4STLG0JLWpG8bC7p/mag4
         qDN4BXb8aXlMIYkCdyu4UcXqJqJo1bENtIH5107XD0769sLJhVcRO+CDTp6cRNbhox5J
         eKBQ==
X-Forwarded-Encrypted: i=1; AL+hErFRoijyMRyhxJjrz319c82OpFKAB2kx3jF6EFa/w1SFxTHUBU7x8X3f18d2vqv3voqkv0nsnA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjVkGZXwucWf4Z5SFZskidkwfsTaJrd6w5UcTf8g01/6d/nIcd
	SsDlyTL0Grw1Drc5T5vYyNuD9ykLUR7cCmBSvQ+zmDmoMSywMKTKbic=
X-Gm-Gg: AZFdTZddjff6+tGrFjnv/3Ul8/bhZ6lBkmjfpJDdS2vuPvekVpB62UZ60fvBSfo7oEE
	9Cq2w0mSKHrm9emnstOUQH2J0rGylIPVoAXHg42m7J2fRFj3oFzxrO56TyN6c3SFZuQ5B955IEA
	SRTNzKVai6CbNBmi8NaUxIG2HNawP36FJ5nQ8SmuFrTARPUiCBOvlpHuHYZnjCL70s6Zr1X8aKW
	l5Vyu71EM1pcEz7DdyZBjc9EH4w++qDBjrFdNFLhPmbep9zOoL1LDtUZFSAgt90CCSBegqyskIj
	9fdS2CBpYnK8a6QAf4GfvG075BjZFv6RReU2WDeah6K59p29Z9cjmvN68VnFTBJkrsyWSUI3tgm
	7RB/Coab7JYXjsupRH4wWfr3RATVt1hl5H6+7aPVt9bZPnFVErypLsK8FdZanIx2wsdhzqLhpMi
	izOzZhbAL0HJc8ep6W/6TYYm66WjGRFL7BLzhVX3CI907LbtZ5QPaFGSlAMcn0KcL9LpjVlwIae
	/MI41ZaDTqUHqWrrMYLXEgjqgs7gu/lw0yEOSxr8n/o8STcReM9MYU2wQzipBq/125UEfYOIqlo
	MZBBqVKRCT4E7QGLJbTEnHoICo37Qx0RPRqdXL1uDj5B0C929Tp3V7PJTkH4lhnJdI+j
X-Received: by 2002:a17:90b:2e03:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b86f117289mr397714a91.4.1796755755663;
        Tue, 08 Dec 2026 10:49:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b86fc96b20sm414465a91.0.2026.12.08.10.49.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:49:15 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Aleksandr Mishin <amishin@t-argos.ru>,
	Russell King <linux@armlinux.org.uk>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] fsl/fman: Clean up the MAC when dpaa_eth_add_device() fails
Date: Wed,  9 Dec 2026 02:49:08 +0800
Message-ID: <20261208-fman-mac-free-v2-1-64835ff26542@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
References: <20261208-fman-mac-free-v2-0-a547990b9607@gmail.com>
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

When dpaa_eth_add_device() fails at the end of mac_probe(), the error
is returned directly, although init() has already set up the MAC.

init() unmasks the MAC exceptions and registers the MAC interrupt
handlers in the FMan interrupt table. The handlers are passed the
fman_mac, which points to the MAC registers mapped with devm_ioremap()
and to the mac_dev allocated with devm_kzalloc(). Once the probe has
failed, devres unmaps the registers and frees mac_dev, but the handlers
stay registered. If the MAC raises an exception after that, the FMan
interrupt handler calls a stale MAC handler. The handler accesses the
unmapped registers and passes the freed mac_dev to mac_exception(),
which is a use-after-free.

The error return also skips the _return_dev_arr_put and _return_dev_put
labels, so the references held on the FMan device and on both FMan port
devices are never dropped. The fman_mac is leaked too, together with
the lynx PCS instances of an mEMAC and the TBI mdio_device reference of
a dTSEC.

Add a free op to struct mac_device, set it to memac_free(),
dtsec_free() or tgec_free(), and call it on this path before the device
references are dropped. These functions unregister the interrupt
handlers and release the PCS instances, the mdio_device reference and
the memory.

dpaa_eth_add_device() fails on an allocation failure or when
platform_device_add() fails. Before commit 5d93cfcf7360 ("net: dpaa:
Convert to phylink"), mac_probe() returned 0 in that case, so mac_dev
and the register mapping stayed alive. The device references were
added by commit 1dec67e0d9fb ("fsl/fman: Fix refcount handling of
fman-related devices").

Fixes: 5d93cfcf7360 ("net: dpaa: Convert to phylink")
Fixes: 1dec67e0d9fb ("fsl/fman: Fix refcount handling of fman-related devices")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
 drivers/net/ethernet/freescale/fman/fman_dtsec.c | 1 +
 drivers/net/ethernet/freescale/fman/fman_memac.c | 1 +
 drivers/net/ethernet/freescale/fman/fman_tgec.c  | 1 +
 drivers/net/ethernet/freescale/fman/mac.c        | 3 +++
 drivers/net/ethernet/freescale/fman/mac.h        | 1 +
 5 files changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/freescale/fman/fman_dtsec.c b/drivers/net/ethernet/freescale/fman/fman_dtsec.c
index b8d70c0ecb6c..87fbaf93bbcb 100644
--- a/drivers/net/ethernet/freescale/fman/fman_dtsec.c
+++ b/drivers/net/ethernet/freescale/fman/fman_dtsec.c
@@ -1424,6 +1424,7 @@ int dtsec_initialization(struct mac_device *mac_dev,
 	mac_dev->set_tstamp		= dtsec_set_tstamp;
 	mac_dev->enable			= dtsec_enable;
 	mac_dev->disable		= dtsec_disable;
+	mac_dev->free			= dtsec_free;
 
 	mac_dev->fman_mac = dtsec_config(mac_dev, params);
 	if (!mac_dev->fman_mac) {
diff --git a/drivers/net/ethernet/freescale/fman/fman_memac.c b/drivers/net/ethernet/freescale/fman/fman_memac.c
index e2d8c58deef0..7ccc6cfa4bae 100644
--- a/drivers/net/ethernet/freescale/fman/fman_memac.c
+++ b/drivers/net/ethernet/freescale/fman/fman_memac.c
@@ -1175,6 +1175,7 @@ int memac_initialization(struct mac_device *mac_dev,
 	mac_dev->set_tstamp		= memac_set_tstamp;
 	mac_dev->enable			= memac_enable;
 	mac_dev->disable		= memac_disable;
+	mac_dev->free			= memac_free;
 	mac_dev->get_pause_stats	= memac_get_pause_stats;
 	mac_dev->get_rmon_stats		= memac_get_rmon_stats;
 	mac_dev->get_eth_ctrl_stats	= memac_get_eth_ctrl_stats;
diff --git a/drivers/net/ethernet/freescale/fman/fman_tgec.c b/drivers/net/ethernet/freescale/fman/fman_tgec.c
index 23db0bc6656c..fa654b9f709c 100644
--- a/drivers/net/ethernet/freescale/fman/fman_tgec.c
+++ b/drivers/net/ethernet/freescale/fman/fman_tgec.c
@@ -773,6 +773,7 @@ int tgec_initialization(struct mac_device *mac_dev,
 	mac_dev->set_tstamp		= tgec_set_tstamp;
 	mac_dev->enable			= tgec_enable;
 	mac_dev->disable		= tgec_disable;
+	mac_dev->free			= tgec_free;
 
 	mac_dev->fman_mac = tgec_config(mac_dev, params);
 	if (!mac_dev->fman_mac) {
diff --git a/drivers/net/ethernet/freescale/fman/mac.c b/drivers/net/ethernet/freescale/fman/mac.c
index 29c2fa2be837..6421e1bb554f 100644
--- a/drivers/net/ethernet/freescale/fman/mac.c
+++ b/drivers/net/ethernet/freescale/fman/mac.c
@@ -307,10 +307,13 @@ static int mac_probe(struct platform_device *_of_dev)
 		dev_err(dev, "failed to add Ethernet platform device for MAC %d\n",
 			priv->cell_index);
 		priv->eth_dev = NULL;
+		goto _return_mac_free;
 	}
 
 	return err;
 
+_return_mac_free:
+	mac_dev->free(mac_dev->fman_mac);
 _return_dev_arr_put:
 	/* mac_dev is kzalloc'ed */
 	for (i = 0; i < PORT_NUM; i++)
diff --git a/drivers/net/ethernet/freescale/fman/mac.h b/drivers/net/ethernet/freescale/fman/mac.h
index 63c2c5b4f99e..bd2b2af09e4a 100644
--- a/drivers/net/ethernet/freescale/fman/mac.h
+++ b/drivers/net/ethernet/freescale/fman/mac.h
@@ -41,6 +41,7 @@ struct mac_device {
 	const struct phylink_mac_ops *phylink_ops;
 	int (*enable)(struct fman_mac *mac_dev);
 	void (*disable)(struct fman_mac *mac_dev);
+	int (*free)(struct fman_mac *mac_dev);
 	int (*set_promisc)(struct fman_mac *mac_dev, bool enable);
 	int (*change_addr)(struct fman_mac *mac_dev, const enet_addr_t *enet_addr);
 	int (*set_allmulti)(struct fman_mac *mac_dev, bool enable);
-- 
2.50.1 (Apple Git-155)

