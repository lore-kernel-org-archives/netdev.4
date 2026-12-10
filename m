Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911493;
	b=1/8gQ4IB4TbsZQc4Pl8/Zw45jMMga3pPmLtDsS/3gzAEt+9WNQDg4VTHuC1tHevbcqra
	 8WFXFsM7C0+xxSqQSyBEOMKMj97X1sJl7qWZHMhtOeKRvS1ZDgFiIfUU+ie5VUDWRglxA
	 JeSYCwSbW8M6h3vcJh+wWCezicK+DSuD/oHVElmKHpI9wzCzPAY8BoJpqS5+3XXY+gnsm
	 W5VA1x/Aw5A/fyAPS878gHwd5EjBoor9Iqwklxqqx3e3Ur6l0Yg1bBBZW2bsHJoGj3Fux
	 xqI0YlWfMSMHfI0kbF5rAwKFDH110NhBC1scotaMzX2uFaUxmQ/16pQ1wYAoZ1ox9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VogvSXHF/XAn9VTJaiBRZYkMttd2cFqElN3JT4WjvWk=;
	b=HXOAEpadYoZtXSs419u7eedkD/cKirMGj3V6JANNPu5bVc9g5Wu00U5NKdcI6M7+Z6cY
	 MpPiT+EccW7biipjAfZILTozgrPMBiH/OfoACIxruL0TZMwNd9KLFJxJ2ecUBtFxSFI92
	 69Am0W8OBIKCPsFyBk5ztHEI3FP/hbxA0zwnm5Uwr47mfwXOzQN1Scy1dW8llufVr1aPO
	 Z1DdiKK1bpx/S4XMFlTVbIkinTApuEvDU7vX/d3K+HAVvUGPHoyeykwV/5brgLfJR8z3/
	 ZjaBEaSjwYRH6Wu6BBOn1OkNAI51NpVYvbU75UpYwAfBYNmaL+oe2y1CvN1yvqxc5+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UggO5Ilc;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769BF60A3818
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 769BF60A3818
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UggO5Ilc
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso3949135e9.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911492; x=1797516292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VogvSXHF/XAn9VTJaiBRZYkMttd2cFqElN3JT4WjvWk=;
        b=UggO5IlcGnmiJrqpcpLdTOS2cQbL2SNBfkj/MYYYr4XhvHlp0crt/vhzAbqpIVvXXI
         OF3jFztQluFAJiq5fF56VbA3Ni12IO+O7AlbD7BbpaDizCSV877mQhwoEc9HpxiM/nsu
         UPMLDe2dSTq1EgYXo05d4e1UeFl0Hfi1sMle8TV9tWE5aQsHruBBRhlpz1GaLPx67Gpw
         V+H4ilv7JfDcMLONtS6rC/O158KXVmsZ82mwP5uhISNS0dxkDl/PgFA5Vks95BrNYSOT
         Sd+yHcya57sL7xhfoCP7My4nwst2+cVEuzfhAdbXo9c1mo0JKXjIusZQj5KQo3bBDbl1
         GEHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911492; x=1797516292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VogvSXHF/XAn9VTJaiBRZYkMttd2cFqElN3JT4WjvWk=;
        b=lJ5Qh5QTFOw5R/oB2+S9ndPkFaA/J0WEWEscx5/UxTebYW+Z26cJpeGNJPAE9CCbt6
         /aSjIsG9VcAy4NSkPVw2Szz8rhS9ECsDA8gQDbSHHJbYu4QNg2V/Q4C7AXFnG3/o46aw
         Wd4fcALHU06oU2D+Da7YVb4nbtYlkYrhQ0oVvgZttPUYOWt68eZcMSuRvB8MqdOQ6PjG
         hrZT1UB2OvBjn5WPrR897NirGHCgF2Li7VMxv9Wu/7JBSRdX4d/vq5XI6RDzC+XAFl9Y
         huBB/Y9tW76O34KGgq2pyOIufJQyQtGNPFBWnNMigMrCB5yTQFmxHOSF2WGcVPfolb7U
         Pj/A==
X-Gm-Message-State: APuU4Z/uJjX6lj+ziEFudOwypt76wfRjJ119k3lUo71I0JJlC/LpcWIM
	Uw7aBJjgn2YXLh5hz1Gd65JvypYXLH+x4Fan1mZZGNZLW/PlWl062EEu
X-Gm-Gg: AZFdTZdbFagVkKhG3to9RANMZ/yOWFJY8IMqsrFwk36VXC19dpHlvbQyYvGHn9u8wfV
	rzjstcNSNwvu0tchpnvLfk27WIET7MdoaqTPi4H1LjgTTt2XOCCDezLjlIgr/DFwZvKS+vJxHgh
	bKouBmaUB4gQ5sv6J4/Dw/0sCK7Bn5P3O4co3f1zN/gX/aLzbcxuA+oF697o78i+MvV3qpgo6hs
	S75JeyEY9gX1x7wKEmHSzun192yT5wqrJ+pR7rAbe3PjOK6nIT3Pdchg9mZHuJRvAOm6jML+lfe
	0XASTxNZ170rDPlbcnq19X263SglZVbAZcXKihfM3OYAFmJCL7TG6aQ+NWVhH03tZY/UR0ogkGg
	gJU7ZVdvEUYgRSU20VsjttdazFkSCOFlAdJAeOQW34s7psj4wGKRTwVcinzPwBUxb0Yfxz2oIMf
	pjAckAF5nmgfW2LxP5Pbvni9txOXH7FU0aorwBfrsXxexDt/ReWAmXtpaMR5m16l2MHP0Reuv1t
	IS3IjZnJTmS4MW+DKei+sYeAm1bqQbdJXo1Ea8lXLPy6sjzD8v+ZRflR5d/GPnhsZnVS9ASKmIC
	wvTodJwZqV3EkB5GMkcSQvBk5XeTgeMEoGG8n44iJhi2XpLa7aPXsRqNXjPmc2FBd77ZGyBvUZH
	IbWQID/MZwyF+LsN5v2US8KSmmbJlzASX+g==
X-Received: by 2002:a05:600c:4f0e:b0:4bb:d8fc:22f7 with SMTP id 5b1f17b1804b1-4bc0eccb793mr147575505e9.4.1796911491752;
        Thu, 10 Dec 2026 06:04:51 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:04:51 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:24 +0100
Subject: [PATCH net-next v26 07/15] net: sfp: support deferred module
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
Message-Id: <20261210-phylink-generic-pcs-v26-7-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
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
 h=from:subject:message-id; bh=P8Dsks4jwstkF3QlpSmTsfvnoZkvCmRdLksZE3iaIb8=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFwCwrkwwsbg15MUkAXEUERF0zCSWs8aCgo6
 PmNeHbN0s6JATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcAAKCRCsAB0Jrb/q
 13rjB/4kwfKAR1zC9jMNTwk8+o7mg+6xvvcd3aK+uszT4Mz49KGn2Is/Eq65iyMpx3A01GwtfYr
 gMwQznjV/UZpE86ftLmGqpFtOBKtgr6LL9jgQ6unGiV5CxyY3R2RMrep1EI81OKKtgf8agvMfW7
 FzZ3TU3cgcE+r7HF3krsxol9k1K2CFHohBQbRy7BsAVvnyBtWjLNWke4aje/2Q4e+i6kty7zbZm
 Fq6nxEQqR7cJMU776+pphC7ljwdQIoHDAL3FOqeV76KAWzYgU9qAfggt/NIrKP+tjH9Y+5Wo496
 xiVm3e7qtxcAk8DH3QQkjVaOrQtNDq81tFSp6STd/Df2a60O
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

