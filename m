Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906113;
	b=xA3N1vY1ePN/SJ7QyhqnLp40hHzp0l9bw3WJPX8rxS+2DvKuseYDh5Vjaar/Sn10KSrW
	 k1XFFzHSGoZKJr4tE6qcsfKe+6IAxDuJX4bJy1YUH1o1d7DTx4lY8/7StWGCRQiSCPEGK
	 JJKioVUv7geqKRdYmaw5dmTmruvRE+LbG6DA+/XmoRM3AY/94TwigIUxF7gpSvb+NVDy2
	 GEmO4MdeyB8plaKoLqhR5jyW+mEnOZ0poj7nsSHkxqtXk9WiUkogO4ytoXLVKPlqXOc8H
	 rHMqJjE2eQdweWKBTogZTAhzSDdxM9mR2RX277gzHTqHxBaOanTBcLvKzCtzRuB6H0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tLnzL8ABWMv302zuwNkiihT61jA2e1O5wloDAQS2xuY=;
	b=jiOojgkjCZhbWPm3+hSiNx6UETgSRTg8vO7cVU8xBUQaEnG/xKdrBlUYVL0oh+5BkhHl
	 UaV/7e4TkLmeFmKqitwIYVbUoz2Q/AUXAzvUYLBH3D8Fct0taZW7DdKgTqEJVjmCHnXaL
	 PcRCSTNbuRO0Okxaqngr4EJQlyuj1UiRVmNT6Tnn2Vu17pB+sLPemjbbRhs+2MGHXdlVp
	 0myjaaASLY2YBRnDe34S49qyfg8+E4kexM0fmVkHem2iVSGxAkB7hYAE/6+ikwyvYOaeA
	 Glea0X0zldXaDdKQ401mmiVLcjKJ/EwdtLpjxdzkZE/JQF7tXfHt3k1/kjrbwgiRx7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OM/nwBXn";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE78606A6BE
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE78606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OM/nwBXn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1465616f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906111; x=1797510911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tLnzL8ABWMv302zuwNkiihT61jA2e1O5wloDAQS2xuY=;
        b=OM/nwBXn5qriN9iFCMJHRmN2qxFZAsHlsYZq6KQW9UWKlYLj0Qj5zkoba8TcePNUEt
         VWCXZ4DzPurwMrLtLzPOTVK8C1oOVezv+RBTBbQrG5/mY2/uwFHhuGbRdXS/ydJvhCKu
         0JP72/ApIxk07VUnKspL/CZX1bfJoCExLm2vB+wqacPXxx4w5grRchmARx38o3G6jF7o
         G7Zx/Cwv3andQhAtx0KxONQ/dPVeUuVMWkyZw4yrFVJb35KbsPdDybY3jxpYdIMJojT6
         COpJg0buzcIS7ItT3OVlCywzMlGeIi4eCKwDpO8vi/h4WAFTr9ETBbwJzdiGzhsao16x
         ga7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906111; x=1797510911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tLnzL8ABWMv302zuwNkiihT61jA2e1O5wloDAQS2xuY=;
        b=EqVHONYCIWqVBqNly5HgEcHksmCVtPL5zhbWHqmb5gwO2ZIoHdFHl7QEOAjEp6Fr3w
         f9fTYnQ+ZDRQsQZuJnguXwe5V2UrBGXVBtiO3CzHoWHFVg6Vfcvn6JaYs5qylb4dzzfN
         ozdmBjdmO9Bg1HP0wQn03ME5fiWj8nGkfAk6dhD0mR5q2UI8l5TNV2azTWuIojYvp3Rp
         HWpaSU5NF1zPW11wFWFzeUVzp2rGazPjP4wnPRywvm9RH1rO3hXYPbG4CvwRdbpkWaEs
         x5mZ0x5TPcoWn1Pboi912scj6myyDfi+6LnSvX8weAHS6ZsUpNSsgaKl3tpxNE+7BVgE
         Cf5g==
X-Forwarded-Encrypted: i=1; AL+hErFFGjgW0/MMPGC+R+DRL8h5hc7EtLf+b2rX/shv4GIMnz2JXQbWPbRV2+YF4c61I1JX4mLnS5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGquzxhceFCqIxbSz0DSbogHI+ii33RpkVkOXyPmAefUli5+JY5
	oicBZhsZ0dOqukVaVWx9jUG8U/DKy8Iq1qlMZoLxQAKF1c8hbz6pf77M
X-Gm-Gg: AZFdTZdCXF+xsBufrk3P+iVuyzb3d317mxcUtVZ7RpAKDtzanUsuWuncbWM/D6+EXEI
	RZ1vu8ePZmZdgn6d31gaLkTpL8YIJucwr0Se/obiMZcSzqc4IxW0NTdg89M25+9sTZbyQut1x41
	z5XaOc/CtIwWaaFxiVeK6KPaTpdjdHMEu8PJ1dFRbxbPjBaDbAmqkt6VoOh3IMGM8LkvCMfU+5n
	YZJlCYVT4IbeOsp3y/h8M/9zzkS/HgrMCLSL+x5HJm0CLAM8Bj9cKzkX/vCw2vW+Mz3c47WyPcM
	FzfMKKbX8AdeiGvWhaFlMFLwdb/vtnZZEUy6v6AZWTFXCcHuMrgBL88aUNmxqDU2jUfrxMeVw7g
	nglmXMOTxF50tIJcQMuK3qwN0/w7zq8VPXW/F82PDTxl5XZVStRw9lJyIqyX8GhR0OBtipT7MyO
	oNYOkga4TiwQNb87hWsMK22SJ9hNDx2gtX7gRDwIfZc3QWyiOq3JrYSR9HGFfeEz5r2oDF3grgN
	KTd5r2G/cZGd7IIE6gfa3WjyJi6HsEQvFZiZ+B3743yykXWnEanI544Z1J+A3n2GB/VD/iqpNCD
	i/UJBj+k0kl0snLL+2WXJwx6pCFZHwjwz2pvk1/I0mfBHsmyqYu6NG7tEWxU5wXfsTRKPJ8HMad
	O7LSWIdzcc0+zfJCECyCiXLigyM9/AF5T2A==
X-Received: by 2002:a05:6000:2889:b0:48d:f996:1814 with SMTP id ffacd0b85a97d-4e04b4a34d9mr9922370f8f.57.1796906111149;
        Thu, 10 Dec 2026 04:35:11 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:10 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 09/15] net: phylink: support late PCS provider attach
Date: Thu, 10 Dec 2026 13:34:36 +0100
Message-ID: <20261210123444.1105789-10-ansuelsmth@gmail.com>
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
 drivers/net/pcs/pcs.c            |  4 ++
 drivers/net/phy/phylink.c        | 64 ++++++++++++++++++++++++++++----
 include/linux/pcs/pcs-provider.h |  4 ++
 include/linux/pcs/pcs.h          |  1 +
 4 files changed, 65 insertions(+), 8 deletions(-)

diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
index bddb08adcbac..b18ced144c22 100644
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
index 62ada8befef3..e5483d3d72b2 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2720,6 +2720,21 @@ static bool phylink_pcs_changed(struct phylink *pl)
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
@@ -2729,6 +2744,7 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 	unsigned int num_pcs, i;
 	bool removed = false;
 	bool added = false;
+	bool resolve;
 	int ret;
 
 	lockdep_assert_held(&pl->pcs_list_mutex);
@@ -2744,7 +2760,9 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
 		return ret;
 	}
 
-	if (rescan) {
+	/* An add notification can fill the PCS list before the initial update */
+	resolve = rescan || !list_empty(&pl->pcs_list);
+	if (resolve) {
 		rtnl_lock();
 		mutex_lock(&pl->phydev_mutex);
 		phydev = pl->phydev;
@@ -2788,10 +2806,12 @@ static int phylink_update_pcs(struct phylink *pl, bool rescan)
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
 
@@ -2861,13 +2881,15 @@ static int pcs_provider_notify(struct notifier_block *self,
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
@@ -2885,7 +2907,8 @@ static int pcs_provider_notify(struct notifier_block *self,
 		 * sure to remove any PCS provided by the provider that is getting
 		 * removed. Signal to user and forcefully remove them.
 		 */
-		resolve = phylink_remove_provider_pcs(pl, provider);
+		if (val == FWNODE_PCS_PROVIDER_DEL)
+			resolve = phylink_remove_provider_pcs(pl, provider);
 	}
 	mutex_unlock(&pl->pcs_list_mutex);
 
@@ -2898,6 +2921,7 @@ static int pcs_provider_notify(struct notifier_block *self,
 static void phylink_pcs_finish_init(struct phylink *pl)
 {
 	struct phy_device *phy;
+	bool pending;
 
 	/* SFP module callbacks can run once the upstream is registered */
 	if (pl->sfp_bus)
@@ -2908,7 +2932,8 @@ static void phylink_pcs_finish_init(struct phylink *pl)
 		mutex_lock(&phy->lock);
 	mutex_lock(&pl->state_mutex);
 
-	if (pl->pcs_state == PCS_STATE_INIT_PENDING)
+	pending = pl->pcs_state == PCS_STATE_INIT_PENDING;
+	if (pending)
 		phylink_update_capabilities(pl, &pl->link_config);
 	pl->pcs_state = PCS_STATE_DOWN;
 
@@ -2916,8 +2941,11 @@ static void phylink_pcs_finish_init(struct phylink *pl)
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
@@ -4963,6 +4991,7 @@ static int phylink_sfp_module_insert(void *upstream,
 {
 	const struct sfp_module_caps *caps;
 	struct phylink *pl = upstream;
+	bool defer = false;
 
 	ASSERT_RTNL();
 
@@ -4972,11 +5001,30 @@ static int phylink_sfp_module_insert(void *upstream,
 	phylink_sfp_clear_capabilities(pl);
 	/* Start each module with a fresh advertisement. */
 	linkmode_zero(pl->user_disabled_advertising);
+
+	if (!bitmap_intersects(caps->interfaces, pl->supported_interfaces,
+			       PHY_INTERFACE_MODE_MAX)) {
+		bool needs_pcs;
+
+		needs_pcs = bitmap_intersects(caps->interfaces,
+					      pl->config->pcs_interfaces,
+					      PHY_INTERFACE_MODE_MAX);
+
+		/* A late PCS may provide the module's only usable interface. */
+		if (needs_pcs)
+			defer = list_count_nodes(&pl->pcs_list) <
+				pl->config->num_possible_pcs;
+	}
+
 	/* Keep interface selection available while waiting for PHY probing. */
-	if (caps->may_have_phy)
+	if (!defer && caps->may_have_phy)
 		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
+
 	mutex_unlock(&pl->state_mutex);
 
+	if (defer)
+		return -EAGAIN;
+
 	pl->sfp_may_have_phy = caps->may_have_phy;
 	pl->sfp_port = caps->port;
 
diff --git a/include/linux/pcs/pcs-provider.h b/include/linux/pcs/pcs-provider.h
index 368c8bb1fd1a..78849209b1d1 100644
--- a/include/linux/pcs/pcs-provider.h
+++ b/include/linux/pcs/pcs-provider.h
@@ -35,6 +35,8 @@ struct phylink_pcs *fwnode_pcs_simple_xlate(struct fwnode_reference_args *pcsspe
  * A PCS object belongs to one provider and must remain valid until that
  * provider is removed.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
@@ -76,6 +78,8 @@ void fwnode_pcs_del_provider(struct fwnode_pcs_provider *pp);
  * the PCS hardware inaccessible, use fwnode_pcs_add_provider() and call
  * fwnode_pcs_del_provider() before shutting down the hardware.
  *
+ * Call without holding RTNL.
+ *
  * Returns: A pointer to the registered PCS provider on success, or
  * an ERR_PTR() encoded error code on failure.
  */
diff --git a/include/linux/pcs/pcs.h b/include/linux/pcs/pcs.h
index 67664b747842..ab327fbece07 100644
--- a/include/linux/pcs/pcs.h
+++ b/include/linux/pcs/pcs.h
@@ -6,6 +6,7 @@
 #include <linux/phylink.h>
 
 enum fwnode_pcs_notify_event {
+	FWNODE_PCS_PROVIDER_ADD,
 	FWNODE_PCS_PROVIDER_DEL,
 };
 
-- 
2.55.0

