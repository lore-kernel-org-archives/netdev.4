Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906109;
	b=M4VLtj0uVMajq0fBdWy4Yx8T/bC2CTzGwhBp3Ukgh633pCGFSXt/5HMZWln0QKTFrxHV
	 hSO/upLeDNv4YswmMhcZImNaKvr3GT6vpZOyrYeu1H5YGf4pihz3neKD7vOzSdn2+SEBt
	 jS4wm24R8RXUdVKvQ6K8Py1cDfq7wea9Yi1dWJrCSFTE3NEExnZa/eVQGsQVtZMLczcfJ
	 1C39DzWQOH/cB1EFii+pslmN0wzVP8fchGm9nkK1/ZhGn3XoP20ckBz77eZByMKPYgQIQ
	 zdlGmXedbZ6ECTbmq8DLkCho/fN57Pl56bQY5O+KBy9slMFMyY7GTetWF+w4kP5LVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
	b=EEfMgDetZNIf9CH6RaPxjk4NhvAAxm9O275/ztap783EfczItFPj9bIgNeR69L9xGhgC
	 ICTYmPCPQoK9IdghiDQLLwFO7LpDeY6eXVF/bd/X+gvZbcyPJJjQczbZnPEHpbQNY9U1X
	 v88UrDx+ZjaeQOQ41ipk3MY7AQl1cqCxTabkXqwTTtY35PUNHSeKxA1IUmYQaC0Mx7/Fj
	 nWqFlsyU0U80KJByE/DLlYcNvceKupGt0MFll6A6U6tywlq+oiBTgYFV5Y6wfHk0AZQQu
	 75CUoB4YFpfi5VilVC7s0b7oC8IFo/QCJ4hfkRhxaBOIM96c1B0A0GN673LgUUW5zzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnP4f1P;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DE7606A69B
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DE7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJnP4f1P
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1177895f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906107; x=1797510907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=uJnP4f1PyFi2Izi766KU4em484Qz8Ls+/p4UjRBAcVqNqUa7WeUN0TrGNWqSTU/GFA
         szE4eoxwNdzu7onLbL6fl9adDXoKrtvKNZulWkOmglxplLW9VxeNCajhZf4zO4L4Vf9S
         iE0Fi9+ufXtQ5KnSW4FQP68XICz0gWNiEh7GaCJ071VpFrSQml3HkFRDcE8pN1yOi0ET
         yTu/fuKXoJbPX/tkbnaIkWD68uWowgOdkYX5q3vX5/IjfZ/r8HNioM8nd/+Ij+dOPpog
         dlpEt2pOI5lVM6HwVDKlVRbjqgsOU8RJrOKAz/+1dmKXzdg1jry9CejRu4MM0ekieLO0
         DpiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906107; x=1797510907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xZwQbKiYPINFt10McNO5HjjRcEvxZdy05a8WHc+F73Q=;
        b=IQjF8/5pyd0gbhfnQ+w7ydHHQGp1iU1ld4kyVwwqqPsHUDyOXvL1ilBiDkqem8rLKL
         U+qJtZy7odLzONtMpVzKEHO5FRAbR640hM+5SJGU4k6cFuQes4bTcAqrBVjV/BXODlYC
         Rrnm/rEMpE0+t0ssiL2kpwxgrby/tL2185Rb6cR9Vjc92c6d7bGLwtitw7s0paDLkRUT
         +va4PIz214GJtiGSGDA50oMF+04n2QdI86VrpH6GKD6wwCwOp7m89qP5SGGvqirUi+BX
         AT6JjeTBeKsMoXFzLGKs3BSD9dRfnHAdIwbUltdXJt0Db44MJP2/RLm+/LJwUgaTtwWG
         JfZA==
X-Forwarded-Encrypted: i=1; AL+hErE+HidvHEXBJPrni97LIcudoMSKIfzx7pgqIy3fGqcqx0EiAiBj9450d2FAfH3uzepqnLsS44w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bntU1TbPR3lHoyY4g+PzWLkQih5DMy4Jc22V7IOs9IwZz0Nns
	oaZHVEe1ufQiqxmg6sKG3Aq3X0dB4xyhq1HyY5k+iVeAc9gTZ16eQ/z9
X-Gm-Gg: AZFdTZeGsCCWYybHLNw3xby9BWWtGYv7CHu1QVRzwxfKXV09OqfXbXZ3HRLvaf1rZnY
	izZGELT2tpj+yUn4Z1H4Lkbi77kPae8JgZnk1wZTV9b7dB2j21FTKu5lEM52jx59HoVnrIUaLnw
	/tZNLrZa62i3kvgjgpsXsncQ67nlDGSxIiCOSkZZmkIzb7xKZPF0mu+8DaV1k+155F9eioB5L1Z
	iBBhY5I9T3Gsh6KidzYQ6LH0EGn2ztjRb8HKwk/jGBYd2nyNQXAS+SlbzJmHS7Zm+w9bpyDKpCE
	7L064c7EHpOJpi67rkSQCqhKmiOwtAP9sbhsMHuTzXIef/mSPfEKwMtkAczoxENwblrt0vAropP
	fJvQiZgEJFi6wPz0bwKacMc5d38Z12ObNyq/rQvQyeX5/WmDk+a0cDO3G0QkX0lgVGLmA5jiS56
	FZEyhIQkYSzkfm0RLFdKAIvnuXAlV26bd7ACW4bBZbGRtkFQTK2XHqIGUovBtXsIkhsm2hNCTfq
	i74MNLZhoPAPYAZCpEVDDKBGLV8HjVOM/hOAmwEfU000vUdlexX0xC1OCwMhpaY0R7MvK93/Rip
	srAhsHjhbms98ozkwJ0giHqgU2pjZSHsLAW4JuWl+oAig/RdnMIupejZP5s/ASQ9g3HJQAFI+Wz
	9ER2muk4T/2GzJ6FODysLVYMXYT6cvSPkqQ==
X-Received: by 2002:a05:600c:8581:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bc0ed11516mr93604375e9.16.1796906107269;
        Thu, 10 Dec 2026 04:35:07 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:06 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 07/15] net: sfp: support deferred module insertion
Date: Thu, 10 Dec 2026 13:34:34 +0100
Message-ID: <20261210123444.1105789-8-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210123444.1105789-1-ansuelsmth@gmail.com>
References: <20261210123444.1105789-1-ansuelsmth@gmail.com>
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

