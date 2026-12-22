Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956332;
	b=En9Pd9XuoZVT8jElE45x3e2gSOYS2yik3R/oU2pOe/B+16Nebrs7qyRNp7v3WY8sEPuj
	 c6pJpwY62Btsw0pwmTTcgmUNso/mmZYk515W6rINlY568t22LYym+XlAanhooNMQ91aZr
	 kaJXpZfNgmxQ9m3y9yPQJ0mxItxleRz/B7hKraO28uN58ba5xk+7T86r6rZ8pG8GnKOVl
	 F/4KT+YY1CDv+/kAoaViX+RxVljtRLIXSU1wzlaaOzCnlD6kixlbVYklEWfoxrV7EBAFM
	 bfUK6rZpNCyuqtgCZZawquC4DBXdTu0+Ko3UIS/Yu9Ou/ET3rMN6RvgEd/maC+zYylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
	b=uOFmH7bQ5gwETQu0RuVMa5RIM+ZEVlAPaE+w8N80IcpUpj+W4eOc7MdZHew+YJqQohkU
	 HZ3N+57Qu42M0vS320m2StDqXeARannzosiUQnEZQJ0+g6KPhe4GfS5rci66QBQEfQTl3
	 R8KOS+tHe46gE86f49Fndcbmr/UTX363agqtbUR3UzrZ2Os2o3E0jpETANBdXv0EJ99ow
	 Ktw+bVN5dusPadGL9P5wYzY+ed3GBrtPLWsFbFscgaVb+sDrtR/K4BBxbbmglYexy70G/
	 okGIQXQQon5WpjWeLfTS3qUOCdU1Q9pLMmj+1pKq4LaXSyBBR5bTjKld0azIif1kLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oalv+zWb;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4BE606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 16:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4BE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oalv+zWb
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efb90d8790so624157f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956330; x=1798561130; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
        b=Oalv+zWbNudgYUoz1Qr5lRXWp5uJgENUArdrAqHoMBUAgXxhQ2X1HgUDCxLmkHuwMD
         N+9PmPt9URA1VM31FMvFtyNxSn0bI1YkLEtIfcjzbEjcrnQRMxHnF0uKLgmuQ7XmbqYh
         6xqb+M4JUOFM9lnlJaBdHzTuZoEvq5CICNBCZuNEq0fHk6AzdNrg3cJ+1jEofmICO4DZ
         DR8e0uXcTCaKdnGN+Jnoxut3LJir2jStjMbYOM92ZBKzl1vtl3Ij044CWDo7yTCiDh7f
         xyL8wH/cwcsVa754jgns7AGiccLkRVVYNHai1KCqgnDBf2yDx6tzbhU/TIzF4Hs9GuvJ
         OplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956330; x=1798561130;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9vHUQWouopqqZxORgubTX8nCsn0ubLPm8o1MiKi3Ek=;
        b=qQrXiBjjnmkm7OhUCubaI23OuwFzx9AIC6DKQ2PgcMzWS7XzykLf1RYDFeGFoP0thD
         LQ1Ip/FSSTquxw+iaAt2GDNAZTvwWrAQkUp0ADOJ6QChn4fRiVCz3yx7/oqFm6BRRmNe
         QOK28PHZFVxD9DAPHpPXU09Upg3AD8udQgNvonpAtv+egVTcXenJOJdswC7VlXsdb1E9
         LwILSA6HSEzBagGbjbdiwklUmdzMYdv0R+TNY5W9FErB8c3u/s4lPKYfqdkKsZDrGWMS
         1rZ4yANaU3bKV91mD5zAFRRFCej3BRu/XMBXIM8/jgtBkziXHU/RVyE5AGhkyTyjegOF
         9v+A==
X-Gm-Message-State: AB4q+uGoXnq48PEbUQ35LwEFu5k0wBEGgwYBVFKgvbelO4NkkHSd1zzU
	CM+hDsfl76LARe0pU3sY2ssl1WBCWNN0Yw56CbUgBdd9vIh5GVh3XigV
X-Gm-Gg: AZFdTZcQwCPIKQIoq9EMppIgCEX1oGGB/6NeXSo+oYatESeTnAXLVTeG5+NKbYwHQhr
	ZcE8L0QAZbFtNvAbV/jz7FsMm94J0Y4JSpLWmztl9LCn9tA5AQDh/KqVE2cc0xoEFcPJ1WDIIZg
	1Y3wAxvQ0MlN7KIbNVfmPHeeCnfluoxDkNJFbSgM2PVudX6UiNO6XHOWjgGuPV3eAV5YAEzvGgp
	bUMm6JRHuOev74yYEWbu3hc9IwytQSJI3zrcI1B6hHsN0FGLFxtfLggjX0x1/A+QJJgFbwcAEZ/
	tGm4TEmRONb2NX2KS4zLybG6knyrMmNUHVTtxX7pj1NU6q/3SPGeQ9/5wBLyzpJZOY3kSIWc2Mc
	ET972MhMI+OI34/kIkgEgqqOLhGkeD+DCHE/BUxCFl0Yp9pVfM1uDSUIoFkhgCJTzKIwm174h7Z
	hBDZM6Te1T8VjvrO45u4lnHcHR7ViMszN6Oqx6VSXn1+czUGGvEC1EGDSvhBlbgAeRaYPceX6lk
	e+/Kl1qEVINRSGXJ3U71clPkWi4K7gLAH90w8avzdVD0uTx6S3qN7W4QTPI/14lQlDN9TC6CXBB
	YdpPa1J2jbhxlPcgeZayqAYmUCNtB6pY+ykP4c4VM7NMtEtkXA8Du7IEC9zwkrKrn7i33NQUwh6
	mDT8BMh4yRi4+TGrheiI0EZyi
X-Received: by 2002:a05:6000:1889:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4f0066a8a8amr4776356f8f.11.1797956330445;
        Tue, 22 Dec 2026 08:18:50 -0800 (PST)
Received: from Ansuel-XPS24.localdomain ([109.52.225.136])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eedde09e1asm20807395f8f.5.2026.12.22.08.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:18:50 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Tue, 22 Dec 2026 17:18:03 +0100
Subject: [PATCH net-next v27 07/15] net: sfp: support deferred module
 insertion
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-phylink-generic-pcs-v27-7-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
In-Reply-To: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6105; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=IpRI5xtKm6z8dPfIUrucczUi0e8d4S4CS00V3PrOkPk=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrKqLBQis1Maam5v1+7E1B/0Rhxe/c4xUZ8paD8
 yiWUpRK+GeJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCayqiwQAKCRCsAB0Jrb/q
 16BTB/4tuu8yuWbjDYTRxr4JpiR4DfQvh3i/NTSaTvB2WJ9PUsvxIwF3kMV55w68SxPWgyv0TP2
 LrHG8qVADBIv47LrYMoETf1Xsadphfbw1kNU7a3UJAr9CiTI3KriB/ow+D5j4mf8XDLDGk+8D0d
 FSBHZQ2ES1yJEFjqqu7gBOCNS5K2bnOJKX++PnwyAwJ3o+9+ZHzBmN82J/Oldpykmkoj6AJd6bd
 GC8sRGS+FD3BvUHDuy4roS0+64JQxq4FR5MVr7Wn6PqXSAknTH+nxTj6Mu8rZ5bqDK3pPJRRb7s
 S2DvWoqfnCzJn74HI5fh3CZ23fUq+AJpqhzjIy9tcjTnm3co
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Add support for deferring SFP module insertion when the upstream
device needs a dependency that is not yet available. If module_insert()
returns -EAGAIN, keep the module in SFP_MOD_WAITDEV with its transmitter
disabled. Other insertion errors still move the module to SFP_MOD_ERROR.

Add sfp_upstream_retry_module() to let the upstream retry insertion
once the dependency becomes available. A successful retry continues
through the normal module power and link startup sequence.

This is needed by phylink when an optical SFP is inserted before the
PCS provider for its host interface registers.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/sfp-bus.c | 16 ++++++++++++++++
 drivers/net/phy/sfp.c     | 17 +++++++++++++++++
 drivers/net/phy/sfp.h     |  1 +
 include/linux/sfp.h       | 10 ++++++++--
 4 files changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/sfp-bus.c b/drivers/net/phy/sfp-bus.c
index 8679d27bf1ba..66ac02f91bc0 100644
--- a/drivers/net/phy/sfp-bus.c
+++ b/drivers/net/phy/sfp-bus.c
@@ -563,6 +563,22 @@ void sfp_upstream_stop(struct sfp_bus *bus)
 }
 EXPORT_SYMBOL_GPL(sfp_upstream_stop);
 
+/**
+ * sfp_upstream_retry_module() - Retry deferred module insertion
+ * @bus: a pointer to the &struct sfp_bus for the module
+ *
+ * Ask the socket to retry insertion of a module whose upstream
+ * module_insert() callback returned -EAGAIN. Call with RTNL held.
+ */
+void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+	ASSERT_RTNL();
+
+	if (bus->registered && bus->socket_ops->retry_module)
+		bus->socket_ops->retry_module(bus->sfp);
+}
+EXPORT_SYMBOL_GPL(sfp_upstream_retry_module);
+
 static void sfp_upstream_clear(struct sfp_bus *bus)
 {
 	bus->upstream_ops = NULL;
diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index b667cf4db1b3..1a5504ba86e9 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -43,6 +43,7 @@ enum {
 	SFP_E_DEV_DETACH,
 	SFP_E_DEV_DOWN,
 	SFP_E_DEV_UP,
+	SFP_E_UPSTREAM_RETRY,
 	SFP_E_TX_FAULT,
 	SFP_E_TX_CLEAR,
 	SFP_E_LOS_HIGH,
@@ -111,6 +112,7 @@ static const char * const event_strings[] = {
 	[SFP_E_DEV_DETACH] = "dev_detach",
 	[SFP_E_DEV_DOWN] = "dev_down",
 	[SFP_E_DEV_UP] = "dev_up",
+	[SFP_E_UPSTREAM_RETRY] = "upstream_retry",
 	[SFP_E_TX_FAULT] = "tx_fault",
 	[SFP_E_TX_CLEAR] = "tx_clear",
 	[SFP_E_LOS_HIGH] = "los_high",
@@ -2841,6 +2843,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		sfp_sm_mod_next(sfp, SFP_MOD_WAITDEV, 0);
 		fallthrough;
 	case SFP_MOD_WAITDEV:
+		if (event != SFP_E_TIMEOUT && event != SFP_E_DEV_ATTACH &&
+		    event != SFP_E_UPSTREAM_RETRY)
+			break;
+
 		/* Ensure that the device is attached before proceeding */
 		if (sfp->sm_dev_state < SFP_DEV_DOWN)
 			break;
@@ -2848,6 +2854,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3109,6 +3117,14 @@ static void sfp_stop(struct sfp *sfp)
 	sfp_sm_event(sfp, SFP_E_DEV_DOWN);
 }
 
+static void sfp_retry_module(struct sfp *sfp)
+{
+	mutex_lock(&sfp->sm_mutex);
+	if (sfp->sm_mod_state == SFP_MOD_WAITDEV)
+		__sfp_sm_event(sfp, SFP_E_UPSTREAM_RETRY);
+	mutex_unlock(&sfp->sm_mutex);
+}
+
 static void sfp_set_signal_rate(struct sfp *sfp, unsigned int rate_kbd)
 {
 	unsigned int set;
@@ -3207,6 +3223,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
 	.detach = sfp_detach,
 	.start = sfp_start,
 	.stop = sfp_stop,
+	.retry_module = sfp_retry_module,
 	.set_signal_rate = sfp_set_signal_rate,
 	.module_info = sfp_module_info,
 	.module_eeprom = sfp_module_eeprom,
diff --git a/drivers/net/phy/sfp.h b/drivers/net/phy/sfp.h
index 19fe29d844a1..de0b89f6fbca 100644
--- a/drivers/net/phy/sfp.h
+++ b/drivers/net/phy/sfp.h
@@ -20,6 +20,7 @@ struct sfp_socket_ops {
 	void (*detach)(struct sfp *sfp);
 	void (*start)(struct sfp *sfp);
 	void (*stop)(struct sfp *sfp);
+	void (*retry_module)(struct sfp *sfp);
 	void (*set_signal_rate)(struct sfp *sfp, unsigned int rate_kbd);
 	int (*module_info)(struct sfp *sfp, struct ethtool_modinfo *modinfo);
 	int (*module_eeprom)(struct sfp *sfp, struct ethtool_eeprom *ee,
diff --git a/include/linux/sfp.h b/include/linux/sfp.h
index 5c71945a5e4d..7fd4ebf1c74f 100644
--- a/include/linux/sfp.h
+++ b/include/linux/sfp.h
@@ -550,8 +550,9 @@ struct sfp_module_caps {
  * @detach: called when the sfp socket driver is unbound from the upstream
  *   (mandatory).
  * @module_insert: called after a module has been detected to determine
- *   whether the module is supported for the upstream device.
- * @module_remove: called after the module has been removed.
+ *   whether the module is supported for the upstream device. Return
+ *   -EAGAIN to defer insertion until sfp_upstream_retry_module() is called.
+ * @module_remove: called after a successfully inserted module is removed.
  * @module_start: called after the PHY probe step
  * @module_stop: called before the PHY is removed
  * @link_down: called when the link is non-operational for whatever
@@ -588,6 +589,7 @@ int sfp_get_module_eeprom_by_page(struct sfp_bus *bus,
 				  struct netlink_ext_ack *extack);
 void sfp_upstream_start(struct sfp_bus *bus);
 void sfp_upstream_stop(struct sfp_bus *bus);
+void sfp_upstream_retry_module(struct sfp_bus *bus);
 void sfp_upstream_set_signal_rate(struct sfp_bus *bus, unsigned int rate_kbd);
 void sfp_bus_put(struct sfp_bus *bus);
 struct sfp_bus *sfp_bus_find_fwnode(const struct fwnode_handle *fwnode);
@@ -635,6 +637,10 @@ static inline void sfp_upstream_stop(struct sfp_bus *bus)
 {
 }
 
+static inline void sfp_upstream_retry_module(struct sfp_bus *bus)
+{
+}
+
 static inline void sfp_upstream_set_signal_rate(struct sfp_bus *bus,
 						unsigned int rate_kbd)
 {

-- 
2.55.0

