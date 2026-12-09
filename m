Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844430;
	b=CvPiN4+zxySDHAFNpdZobobPVVfg24uYwKCJWkRhyc9Cmv6Fll//DVpVubq215SHIS/R
	 Wz5nwzKzUWZa8xtJT3+1lzLfeXZ996mKJOUhVzrCZzZsp0/ysBNvivEaJnW9CP6N7y57y
	 6f60w3DNNA/4YXTuPuydSx3QZ3Af04AjRoYOiVDc5IS9uGUVzSfAdeTxWmx4Y4mb8QqI4
	 yP+KtPZCV5lyj57M+mvlWqsvwo8PP8zU787kGa0wsYs1wCI00sSf8/kVqZ2mWjQMKUutT
	 mO4/z+KbLAeykhzTXbjO7ehbGeSCybjCkL/sVXjHZBZDlYfSYnmTLQL7o7EK4BwGn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
	b=TZ8OV86AJqvPb2OGcVXCEMUTnIaNZFGE4N1rWFHKIf15soQXg1ZnYFOcfe5AE7n5EQhr
	 YhMc4yUnrrPLDvIVcKxjdyCxga9MYd0DNz5sEfKrEPE1pOhxamqL1IYPqoyFqJQPGj05S
	 b7TmPaDzmF4Wrwvt88U8HNRpglfovCjUwgyZg3nX1khbAbdioKyHIHEwNh6sPGmoh712Z
	 qzCfqFzhSYLXVbwJwNRHYZGgvqZTfium5/gO/izXpI1OH9Wk18Lc2fSbCrP2n0SKBtTwj
	 jAO1LGoXCnLlCPhkpusEZIBOUnn+NhdhQygiSjz0QuHje47rL7XZAyiKJnZiot8mUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW8QwvEh;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80E660A3811
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80E660A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VW8QwvEh
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1231550f8f.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844428; x=1797449228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=VW8QwvEh2FkPoOMvW+yG6Xf3+ZQjdGpWG5105tIGdrx9kDfZKtz6sCx+Z/Ci+BtNda
         4ukOn8Xj6SnGPThv0xVK/FDclWjV+Cr746umGr5uf1AzkAaX8deXTj1fkh3iTRVHJtak
         29XFhgPZpAbfXirqvE71UHXrMwF54Cll9xU/hLjHxdsF3wzVLyj7Z94EqOe0oqSIC5Y2
         a4W2rW4DpTDQyaUr2KKrAtPwApDlgoV80Se3tQwbJSC1ubgq7XkQm80T/OIIAtaNmedq
         J2qz+pvLQLmtvyZOe4H/MNFXdxIApmymtULYFQXK0ku9vVdGgZ2oI746z9LIBxpCrGCd
         7aIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844428; x=1797449228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=Z5NtF62Ogbjps8UcZ1JZLojcSnUT/rOZMinEauy9ex3jPBPzdPcFVOyJNmSQnq8WzF
         yuxAEam+mPl0UQpapL8qjQtZCgf341R4e3wjOTYMjzREyGVLv3+2+cbhRteXx1C2hvZW
         3LtA8V92bbL3GJix/q7iqozhM8tzLFs+lVmfhnikwHED2DG4WBHmHlI9c+aa82Affh58
         oF3VBXM6jij4OybhohWu6pgETFLoTlNI6tlbdriuZNzcCnrVH8N8f8UW79T4TLtUKySm
         PSBzJ55NVyvy6JbUnu0nmvkWdnKcLTDQA0j5YWu2pwjxVyrXwAiuyHcaolyZfACV+tMI
         H0ig==
X-Forwarded-Encrypted: i=1; AL+hErEHFLZZ58ZJP2p7hbUKZalqrpdFVd2jakTPVmyy6j/Oofr0hUQMLxkNJMx/wdBAbDistPBwXFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcbl4e3FQbHpyBIRon1AMWbx4UkGZxXLt1wGlSR4Ca4QIgZspI
	TTILl++TFnZzYdu3cxgM5PXaxpFvfVPqr2Iqd1mJwYpdRCm7EDvOPVwX
X-Gm-Gg: AZFdTZdrjmqFWIt3DUxNVO8+mPVa+z4Q+dpEjk78F/wHD2YH7cdW50QvTHzlL1skZEi
	g5oCIf5ApNqtay4bKfe5/DEwJIgsXGwzMT7GALlhdWB/DjXs1zMyo2OvSNcDdhzSqIlvpB16khi
	n47TYN9OKh1bBJY3ooStgkkHuxnEBPXuuMF6kU9V7GIQEv73fP52qDstgoegPVJvuSQXmscFnf4
	zLhZz1z9Qhm7KNyJpMVSzPiGaGvvnB/d6PWdEYKMyqZifiMPZpzlPHx8vBoEZKHJ4hThe92I26w
	sBZ319PcgjWoVEjsmVSWQG420zoIY4QPT4w8AkK9XW3dH5tpuxbY5ct6Ce4CHuNox/4VMglJlwT
	Pc3dIoal41svV9XPRPOu1acUe5K3MrgeXMjhePYPfi5Cp55HFebwOcuVQgLt/dLXdnI+lYtAgJE
	AMZV+J/jUHWBvL8547yKQbbm7Rh7vNk5SMTfwU37U5QfakTajpwMIHgVEpmCk+gPvLHdaQv8VQ2
	UACYSnQp3z0MtPxcbwPdT2dQ56Crcaw/zhAm9tWxRgKui4Gjq3EsrLKQF743o3bKWakVgadxNlr
	txj3dm8i+UhdQB4epPXRtVn01EWE4WLBfcM+N3ovejhSlq9vlL65ncdP4tiMqUXzPjCej3zWNe2
	h6LT9E+/2WqqfSQpgbqRQE8SZhJqhOan4nQ==
X-Received: by 2002:a05:6000:2483:b0:4d0:6857:b988 with SMTP id ffacd0b85a97d-4e04cf727d0mr6679732f8f.52.1796844427982;
        Wed, 09 Dec 2026 11:27:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:27:07 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	llvm@lists.linux.dev
Subject: [PATCH net-next v25 07/15] net: sfp: support deferred module insertion
Date: Wed,  9 Dec 2026 20:26:31 +0100
Message-ID: <20261209192644.816952-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209192644.816952-1-ansuelsmth@gmail.com>
References: <20261209192644.816952-1-ansuelsmth@gmail.com>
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
index 915156743701..e5ddd62318bf 100644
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
@@ -2823,6 +2825,10 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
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
@@ -2830,6 +2836,8 @@ static void sfp_sm_module(struct sfp *sfp, unsigned int event)
 		/* Report the module insertion to the upstream device */
 		err = sfp_module_insert(sfp->sfp_bus, &sfp->id,
 					sfp->quirk);
+		if (err == -EAGAIN)
+			break;
 		if (err < 0) {
 			sfp_sm_mod_next(sfp, SFP_MOD_ERROR, 0);
 			break;
@@ -3091,6 +3099,14 @@ static void sfp_stop(struct sfp *sfp)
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
@@ -3189,6 +3205,7 @@ static const struct sfp_socket_ops sfp_module_ops = {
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

