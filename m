Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439912;
	b=IJMM9/zj/d6T9AxjIx2NPktV5aWv8lugKCJBAg71dn+ctrSoPSbs+MmoId77Y/vdXHGA
	 q08G3f969IomqCcaR4LAoWPmtKRBnSLV3CQtAtAh4DW7QwL+M2FWStiU5LPHHzPyIriuj
	 kWLl9Q07obtgc68Gu7KxNQDFl9DQ+Oq3RpWJBvKLUVAroFBmx7xcEcGxFjT2AKeOV/Kwd
	 /tGZIg3H2O2dDhvtU92moeBRuv2slyyTNcHjz0FA+3tiADnC63kmQDGAVYtBeHRlUYClA
	 DumU8NwHnpnZJqiqJpR+Fj8l6kaaKIOZU5cVZS2rfkNoMPMPVn3hADFh98wp1FYz8nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
	b=JfEdlqmWZlM893DDax4cFkCqqjcEf28xboo/84B5Jv01s4Ncq3086hgjG/PG6EdIBmWQ
	 XJeQXktuDuWpGr7aT6Xzn3Fgs2DAchNPZdMbXJL044GpLnORAXGoDI+73mv/csBfkQR+T
	 KKakvlkMlyBPErVQpZ7uyOSOmnLWvYc54PD0BwpzshEp/9vw07sjFGhk15sWwdE7o4Nre
	 voHMnsZlEeSm7opoW7hT9U+jtxqbemUpv3U4VFR5Bn7pCTlunYT2za6dlk6vfkG4Do24B
	 L7S5wQABZJqDE5nUzdf/ANctvpEyHZ+W1vxC8mvAN4vYThG2TTSc7GWm8ThN102pxHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0jwOo7v;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B126606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B126606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0jwOo7v
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so1396862a12.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 08:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439911; x=1798044711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
        b=S0jwOo7v1nNO+G9ytW3bLXm5OqMdh4aiB630e/KKtotOsR443hsDV2faIXiTtl/vKo
         dBkzHqcVG37Dol6UpoWCL5wRSNJKkxaYWSvdA681w7EGgAQv17+JBkbcUY7eGnS2A5Xk
         V8n6o2zikeXly00MHI6Opzow45j47p1v1J/r1bcPuNVljSDnn+9Vh9URG8wsOzeW2bQH
         LxdlMQfMNSRNwFITq0StUzEyj/4NTGvfldm3K6QspWpTZWaods9Lo4ZHfnwE2DKddm5C
         mrqIwJAyVJVD6C35d5lQHm/3QXS2XT0ixHvhXx8+anHiQsnUKIX3FMD2PE4S9nHht+OC
         kY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439911; x=1798044711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
        b=uDeJYb0aEOVSbZDIUgWGf+HhvmIVSScEUwhPwYY/RBqdEu5zDp8kcJ1X6GF4l5NqFX
         AnEN/Rzu60JgVAg1q2enbB0ktZq7cn49POvtflHQXuZKGF1TgLjnKBqXabZNWCgbT4Ly
         /Zhqose83XAx2dAVPPjSJ3h+PRKY++gu9R4NZkjxUmL5rns4dAe2Gv81RdtiXJG8qXyS
         Z+/Xh40Ifqi5bLEgyU8VBZqzc8OeFaYblrjhhFEsupboo+nu6NUOG46LdnadLKPEjSWN
         vA/WB8m06Wa/brOcexBIwaaums310fkLbZdhw6+nfebMNKZ0sr7h1JhI8V4jUtsOHvJj
         B0OQ==
X-Forwarded-Encrypted: i=1; AL+hErHUbozrHkXMZrThEJkDfgUBQUp9Uy8n3gh1Qdgd6ahPwZwn9Wq1HncvWAI6VFCjECkMt3xp194=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiAX1nMQ5JLj1Y6fjbJ3UlpIlNS0XW2szmr+ppsmlJBJ8UNb+K
	PZjX+8oMNMT/rKjg694GBmLgxUSSM5iw6fjUmYO3HtFGQ2YoFxpalPe6Ad0p
X-Gm-Gg: AZFdTZdS9Wf6np8jepbaFoJcO2T8/WEorjkgVLKan6GYbIJw41SfPcOSD7JEBOJWDCe
	tM32XFEzqR0MOn1j4qazt+KAgyjShBeARF+fBEaf5sRB6MPBpZLYXEJPvBOmGeJ7QKiZuG4DcJM
	ERHlbJWQ+E3OyEafuxf1HDL1Wy5O6KRfiok2qVL73nARdF++NgoV7b4cIwM83MCx/9XxMcugHUV
	I/fPu9DQNAB19VhFGCJNYl5YQtd75Yuu9tKZvUCDJ8PuewYiaZZu4oxgwdz4rpyAizMlmL2tT0h
	2EFsQQo331Afe0rzXxXk/+g1bx9IXL/YL/ICpPPBow90ASAuR+RsK28SLz4G2JdP8yCcKRVLstB
	/PupjXtF975i82ag9rMWELYkSVTmN8Bxxlx3VU8KyBVApBLYFzuZWkKD990X8OyGxGHw2cGKoGe
	Y+IMyC2XY0h1WRxwPteZ+c6jOR7QIF190Can3gm6E7Mze+kRhYuaZVFuC5xrevd7YI1PisEG6m/
	8lG+7cNzP1dUSAZp6IdbUo5FMYf7Nz8i1YGmnvgKeFCnG1dkUkgX7GYK3mlPWkJaFpAQ3fh3aqH
	Dau/5M/mJLbtM0O0um+IQHzW3uDGbvImN+mYyL9PQpi+p1mB7B/mvMLEva5rWY8bxmytCbVHhbX
	pyED5GsWnJ0l3cQ==
X-Received: by 2002:a05:6a20:958f:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-428316d5a2cmr3754495637.51.1797439911050;
        Wed, 16 Dec 2026 08:51:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf90c99sm3229672a12.28.2026.12.16.08.51.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:51:50 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: xgene: release the SFP/RXLOS GPIO on remove and probe failure
Date: Thu, 17 Dec 2026 00:51:44 +0800
Message-ID: <rc-900-20261201-vc-503-c0a8c5be4dd5@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On XGMII ports with rxlos-gpios or sfp-gpios, xgene_enet_gpiod_get()
and the link work's xgene_enet_gpio_lookup() request the line with
gpiod_get(), but neither xgene_enet_remove() nor the probe error path
ever calls gpiod_put(). After an unbind, a module reload or a probe
failure past that point, the line stays requested and keeps a reference
on its gpio_device and on the GPIO provider module. The next probe can
no longer request it (-EBUSY), so the port silently loses the SFP
rx-loss check and reports the link from the MAC status register alone.
Root can trigger this with unbind/bind or a module reload, e.g. on APM
Mustang.

Put the descriptor, if one is held, before free_netdev() on the probe
error path and in xgene_enet_remove(). The link work cannot run at
either point: it is first scheduled from ndo_open and then re-arms
itself, and ndo_stop stops it with cancel_delayed_work_sync() before
unregister_netdev() returns.

Fixes: 27ecf87c8a9d ("drivers: net: xgene: Poll link status via GPIO")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_NET_XGENE=m, CONFIG_ARCH_XGENE=y, CONFIG_GPIOLIB=y (object only, no new warnings).
Not runtime-tested.
The path runs when root unbinds/rebinds or reloads xgene-enet on an XGMII port with rxlos-gpios or sfp-gpios (in-tree: apm-mustang.dts), or when probe fails after the GPIO request (device data).
Found by our LLM-integrated static analysis tool under development.

 drivers/net/ethernet/apm/xgene/xgene_enet_main.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
index 35ea9a024736..0e3be3a7d6e1 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
@@ -1674,6 +1674,12 @@ static void xgene_enet_gpiod_get(struct xgene_enet_pdata *pdata)
 		pdata->sfp_rdy = gpiod_get(dev, "sfp", GPIOD_IN);
 }
 
+static void xgene_enet_gpiod_put(struct xgene_enet_pdata *pdata)
+{
+	if (!IS_ERR_OR_NULL(pdata->sfp_rdy))
+		gpiod_put(pdata->sfp_rdy);
+}
+
 static int xgene_enet_get_resources(struct xgene_enet_pdata *pdata)
 {
 	struct platform_device *pdev;
@@ -2105,6 +2111,7 @@ static int xgene_enet_probe(struct platform_device *pdev)
 	else if (phy_interface_mode_is_rgmii(pdata->phy_mode))
 		xgene_enet_mdio_remove(pdata);
 err:
+	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);
 	return ret;
 }
@@ -2130,6 +2137,7 @@ static void xgene_enet_remove(struct platform_device *pdev)
 	unregister_netdev(ndev);
 	xgene_enet_delete_desc_rings(pdata);
 	pdata->port_ops->shutdown(pdata);
+	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
