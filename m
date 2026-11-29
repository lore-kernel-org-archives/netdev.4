Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993602;
	b=UlXcvzwuAZoB5eiKnfdHMnbgQI1SwN8hZYSj0kE0sdEheX4e7vcqBX1J6RWk7XjN8x6/
	 P23wjjCUyX3dbwc9/uVsYco7X9d1rm2zrYpz6vXJcmXXXltBX5i2l1lgh3POwDEZt5fec
	 F9ZLNyduf1NLjL8xRKT/vMySat4fdeNNzuvvUE2OGi36HcWL4nSylcD6L7198QEInf/Bq
	 xAvXHCUqfFynotVezcrtM06FzEnGmfFis4dytqs4wwAByYyDjZf7Ws7lo0e/fvMFpIlC2
	 crl02VxDdW5jrCFZ25HAKSW9Jt9ydOyl5TF5ysqnx1vYbMQ3uZ/3wRd2fLiwlazQWJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D/GzV5ne2qnU3cj+njiqPd0PNUMG1ob+7/iLZkhFgFM=;
	b=KYOdET5UwBbEE8+Afn1kXxiCG4X0sg/Lu9kpdyzkKywTC4Eu3QT5YdAS83nJqTScbUPw
	 0C/QZlGKkIWwVrPVQ5rUJnZcsKKhYRbZd8A0FxicDaeIsphCzWzX5bJ9qkkTS7h37nyg5
	 a9q1GX318t3kYxHdTU9CFplniK55RwDqpAQ13PA7zGWMAznYypbVRCoAWQI0bB0OZ89tL
	 +utVgU0AMmka5MLX54mcfr7SAKQVmeDNCLPFSNgr1HtfUCMI56RWNVoV3BerNf74CUb+y
	 xTrdcsVLVk2NT1a/BKreQY6q+RF29564UIK2F+3tQP2Kim5Xiq/gH5ZABjUEB1rDjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuoJypqM;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD66606A68C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD66606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuoJypqM
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so103499575e9.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993600; x=1796598400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D/GzV5ne2qnU3cj+njiqPd0PNUMG1ob+7/iLZkhFgFM=;
        b=IuoJypqMIlm+22JhQV+7W/Tc60y5KfVRhkcRkoaCZHAi8iJJx7Ugv81TLB+mS9RAKL
         ee+Ih7kHW8Pc/F6WUkk8meumighpZwbTCVoJBNagnfoMR+SmUfDctPoFhmljMesa1NrO
         jkmrLYpQqPzVREuIWK5C7r+/Q558DzOqSKoiaBNU3bdc+ohKSfn+0+bvzwC2ZJhcsKXE
         I1ktuEMCnLbKJQhn68hTshn+xA3Qhuk0qdrScE6Yn6EXVUnv37DruW0KcMzvV653zPXX
         vhFEgz+YuCwf7A5dZ11onkeDBB5FIKg8kvV4FSon/jpRy9hQ3D8nqE+t3Qb+gn/ov0NW
         xOJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993600; x=1796598400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D/GzV5ne2qnU3cj+njiqPd0PNUMG1ob+7/iLZkhFgFM=;
        b=UZ9atqQxMz5J5CafzH1L1wMKblhpgm6naHGGfhUc124BPPxZoIbY5m0Bff2G+VTaQv
         /stRoRV/QV3Y5CS5cVu3hCwh1k/4JunImYj3ADgnQOXAG8Z+1bQ6VPYWCPj1CMiTTtLR
         Q480Wfc2g5JkuPMARful2+PpdOoZ+h6I9rXxGagvGgjgOCCZs777Ux9n9d5FWQxU/eSC
         /VEA4gt3mjwM17or+XP+e/oJYQkJ1fPgDpd23Om8t5UDAYXgWPDjUm6owjCScpz+xc/B
         b4499ZnmV73D7JcII2+IkvWSys/2vuBuXKOZUud2WnqCPaNtmzdmAGRwrv9uFEsfmh+W
         6H5Q==
X-Forwarded-Encrypted: i=1; AL+hErHJabpFPnGSH823zm2+xgd1/CRKa7SEG0pdhtHR7bAI+kH2X4Lp2i0U3kFEgGTnYCnSSXkT+mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZmNFnA+POrYGDP+degfCn2zjDG15rpBudGMmj5j5qk8Q/ZJ8r
	swpJ1pmivzCkqZeLsaTn2ha/RMzhPHmSUSugUX6vG2NDjL44M0YKTJ3u
X-Gm-Gg: AZFdTZd+i2C1zcKD1u/RN/SB9AMgHQMCkY9GW3Q1P2w2U8FdFClGpmcOPlQkYa6rcpW
	fnx4XA15CyRkmuoTCsrbXE3htIKuu5Tv6fPzx9uHrdM+nitab50Bk2n/y3Q+257qXXh5yG+3siT
	jyvfOqzHxsp8mqTkgj2UVzjvGQEiyeOgMmJzyWgjvDKAdd9j3td3g8mbTCkl+ExkytyjUne4f/V
	Cdmmr1aKeFkANzeO2mkdJTaPQpkX93XaflwS3F+rhlgiRYTg/UHbg/DBmFCb4drG5px+00jO83q
	WpL6krX1P4f2zlU1oPI2PL1tLSvth2eZFC9na9PrOJrqs/xfHuBGXneU4lIXzd6UcBjHLS+EI7X
	cYo8xPjmSAjhZnVfJrJH6DmH29rihsP5v2nAZHpBTyTuzMMNxZv9BMo+jy6S8yg2g6nR50NbnWD
	ZH0A7G4LBpV1PgWoidR/W4U45JKOUwBL6zgS7esxKXL2VsB/Vy70/mN2qvfgne4AdMR5pFwzxoo
	Hy7UL1zngqsIJs2nDyrhdmeDyhjnOdLQFL1l10+GlNGt6L7rFJACdIeuOnT+XI1ZM94rfNIPTae
	5wX8pXhvlGh4tretko9if9dc/MK/k8D8X5rm26l0H83FjJaCzo5GBWF4+mGp5SgCZbfpaSKc9pT
	BCJiIr4a4M4UfgOD38g==
X-Received: by 2002:a05:600c:800e:b0:4bb:7757:fe58 with SMTP id 5b1f17b1804b1-4bb8881b9d7mr652720985e9.19.1795993599700;
        Sun, 29 Nov 2026 15:06:39 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:38 -0800 (PST)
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
Subject: [PATCH net-next v23 09/15] net: phylink: support late PCS provider attach
Date: Mon, 30 Nov 2026 00:05:39 +0100
Message-ID: <20261129230558.612526-10-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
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

Add support for late PCS provider attachment to a phylink instance. Add
FWNODE_PCS_PROVIDER_ADD to handle the case where a PCS provider becomes
available after a phylink instance has been created.

The PCS notifier emits FWNODE_PCS_PROVIDER_ADD after registering a provider
and releasing the provider mutex. Call fwnode_pcs_add_provider() and its
devm variant with RTNL unlocked since the notifier can take RTNL.

On the add event, refresh the phylink PCS list through
fill_available_pcs(). Attach newly available PCS to the phylink instance
and refresh supported_interfaces and link capabilities when the list
changes. If the PCS list changes during creation, finish any pending
capability updates and SFP retries at the end of phylink_create().

Defer optical SFP insertion with -EAGAIN when none of the module's
interfaces is currently usable and at least one requires a PCS. Retry
deferred insertion when a PCS is added to the phylink instance.

If major_config_failed is set on a running instance, the next phylink
resolve retries interface configuration and reevaluates the autonegotiation
mode for the selected PCS. A follow-up resolve checks the link state with
the new configuration, allowing a link torn down by PCS removal to come
back up.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/pcs/pcs.c            |  4 +++
 drivers/net/phy/phylink.c        | 50 +++++++++++++++++++++++++++-----
 include/linux/pcs/pcs-provider.h |  4 +++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 52 insertions(+), 7 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index f04888432a42..6e7df0c792d0 100644
--- a/drivers/net/pcs/pcs.c
+++ b/drivers/net/pcs/pcs.c
@@ -71,6 +71,10 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
 
 	mutex_unlock(&fwnode_pcs_mutex);
 
+	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
+				     FWNODE_PCS_PROVIDER_ADD,
+				     pp);
+
 	pr_debug("Added pcs provider from %pfwf\n", fwnode);
 
 	return pp;
diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6dde0eae0e73..3471ba8d5ba6 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2604,6 +2604,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
 	return true;
 }
 
+static void phylink_sfp_retry_module(struct phylink *pl)
+{
+	struct sfp_bus *bus;
+
+	ASSERT_RTNL();
+
+	if (!pl->netdev)
+		return;
+
+	/* The SFP callbacks publish the attached bus under RTNL */
+	bus = pl->netdev->sfp_bus;
+	if (bus && bus == pl->sfp_bus)
+		sfp_upstream_retry_module(bus);
+}
+
 static int phylink_update_pcs(struct phylink *pl, bool rescan)
 {
 	struct phylink_config *config = pl->config;
@@ -2613,6 +2628,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2628,7 +2644,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2672,10 +2690,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	}
 
 	mutex_unlock(&pl->state_mutex);
-	if (rescan) {
+	if (resolve) {
 		if (phydev)
 			mutex_unlock(&phydev->lock);
 		mutex_unlock(&pl->phydev_mutex);
+		if (rescan && added && ret > 0)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
 	}
 
@@ -2750,13 +2770,15 @@ static int pcs_provider_notify(struct notifier_block *self,
 	bool skip;
 	int ret;
 
-	if (val != FWNODE_PCS_PROVIDER_DEL)
+	if (val != FWNODE_PCS_PROVIDER_ADD &&
+	    val != FWNODE_PCS_PROVIDER_DEL)
 		return NOTIFY_DONE;
 
 	mutex_lock(&pl->pcs_list_mutex);
 	mutex_lock(&pl->state_mutex);
 	skip = pl->pcs_state == PCS_STATE_DETACHING ||
-		 !phylink_has_provider_pcs(pl, provider);
+	       (val == FWNODE_PCS_PROVIDER_DEL &&
+		!phylink_has_provider_pcs(pl, provider));
 	mutex_unlock(&pl->state_mutex);
 
 	if (skip) {
@@ -2774,7 +2796,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2787,6 +2810,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2797,7 +2821,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING) {
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending) {
 		phylink_parse_supported_interfaces(pl);
 		phylink_update_capabilities(pl, &pl->link_config);
 	}
@@ -2807,8 +2832,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 	if (phy)
 		mutex_unlock(&phy->lock);
 	mutex_unlock(&pl->phydev_mutex);
-	if (pl->sfp_bus)
+	if (pl->sfp_bus) {
+		if (pending)
+			phylink_sfp_retry_module(pl);
 		rtnl_unlock();
+	}
 }
 
 static void phylink_detach_pcss(struct phylink *pl)
@@ -4789,6 +4817,14 @@ static int phylink_sfp_module_insert(void *upstream,
 	ASSERT_RTNL();
 
 	caps = sfp_get_module_caps(pl->sfp_bus);
+	/* A late PCS may provide the module's only usable interface */
+	if (!caps->may_have_phy &&
+	    !bitmap_intersects(caps->interfaces, pl->supported_interfaces,
+			       PHY_INTERFACE_MODE_MAX) &&
+	    bitmap_intersects(caps->interfaces, pl->config->pcs_interfaces,
+			      PHY_INTERFACE_MODE_MAX))
+		return -EAGAIN;
+
 	phy_interface_copy(pl->sfp_module_interfaces, caps->interfaces);
 	phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
 	linkmode_copy(pl->sfp_support, caps->link_modes);
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 2505c280946f..afcb7b878130 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -31,6 +31,8 @@ struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspe
  * A PCS object belongs to one provider and must remain valid until that
  * provider is removed.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
@@ -72,6 +74,8 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
  * fwnode_pcs_del_provider() before shutting down the hardware.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index e7d1fcd65357..6a5f0b6858ab 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -5,6 +5,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 
-- 
2.55.0

