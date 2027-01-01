Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814617;
	b=HRmMxv0mEJq9xHSZADKoPUQQDzaEV7Hsa1ANXJWmp52nyGg7CGRboZo24l7NHDfXINoh
	 dA0hJ5VHe6hsWK37p+JhWLwszn3fqeMbgbSif8lBlrsQBzGvY/uRIAVs/wLwi1seap0ZK
	 HszLq0bRdA+VsOKn9R6alv+QCNuOY70AdUq6r3q3swCCTDKBI8tbES9ECocsiEBG4wnz2
	 LKvDQetB5FR13icu2uEW/O5GEsSqNRZjcSdE4QEknH+eWb9fOqwam3uvqp0z6XPWqL2wG
	 VzG5xqPF/OCFujWga3xr933IhHiIMxyHUrfDCywCuMBOl8W+qx3EVITLSR9N8vThM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=42jasjZUlRVRKTiPFHA/wE2xhenrK6Iyv2mHyMcDuAQ=;
	b=BRVgpXnEgwESFIrNjUjaSaSayFyKcR87JDL1F4LVfmAM68uinc2wRdsgLgxBPMhys4W4
	 Z/YMOijKHqmT/j5WHwgTZOiXXP9Kfd7VbMTYSsu/7VVXQFfWf1w4kb+OwDXEQozqPxy4u
	 +CasolZi2EEF9AgATTOx1oz2NZI1IhhMiRDqbUO4nFbc9pq59VkCTSw8Y3LUqdtZpIQSC
	 Pc+un60WfDSrAaB6ZoxVDqNWXMf3PIu/UufXYcWWPTtYlB42XydOZSVaOF+JTur3y7Zd/
	 QU/0x9O0qa65cZUl9A2aVe5G1G8IlM8aaNq+0DbSBa6eFzXAR9oaqq2n20k8UTDEyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zomp.com;
	spf=pass smtp.mailfrom=zomp.com;
	dkim=pass header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=OEeCOkkO;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D90606A695
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 14:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D90606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zomp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zomp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zomp.com header.i=@zomp.com header.a=rsa-sha256 header.s=google header.b=OEeCOkkO
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924848e9a9dso100978816d6.0
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 06:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zomp.com; s=google; t=1798814616; x=1799419416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42jasjZUlRVRKTiPFHA/wE2xhenrK6Iyv2mHyMcDuAQ=;
        b=OEeCOkkOoiO1J6XA9E2YQTyBLtTthkkADloMeo/0g7s5n2DfVdldxpZazZEuGl3pX7
         7WBtHeVuF4kXOnQasgtA/G78/oMixZcaf+bPMi9togalCoPCWCnx2FsxoXppZHKqHHlZ
         T3Lkzr43jfnKp5E4P7kNrjb+pXmu4ntcCQPgAeb2OsCpWxR7eFIVybSoAtyV/SJCU+i3
         SlFUQpDzUNF8nC9RB/EY+zvCYbeunub0R8rN0kPGwmJiCiPdeGB+aZ3dMXtSeZWr25Fn
         r6InAQI0RO6b8l3JGkocLV6TDgrFRjMPF2QfDvYyKUXhHGKIOO+6vZrR/CWaQyr19plS
         EpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814616; x=1799419416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=42jasjZUlRVRKTiPFHA/wE2xhenrK6Iyv2mHyMcDuAQ=;
        b=naKW6Kj+eRZoiX6MqmZIY8Wc45ehgb9U7Jtc4GjfZ2L1R73U2ehqGPcM8S26/MKezS
         CErktWLAicPoyjCZ8eAk+I5C99/BMR1t4KlgXo62RwvUSM65bDD/evYJ7S7Z+ovoNrod
         I9rHTubDDtB1tHtu4FPYZBoAtCTMUDUMDqaXEk2I/nGOjed2Fu1+RdhW1Z29jbz9Gy3c
         7WdCfbEykcUfg6R7CRzo3aUNgceX9mW55Uu2+O1m06F8MBdGif+r0oFdte1QVqDzcZHk
         z7ytOI9+pjnOuPZKFPvbizd+ZU6pEAiFIYWoV5zjx0Q6uimtzdNAANgXife1jLkT9ne/
         Mh9Q==
X-Gm-Message-State: AB4q+uFRuLkokR8ggQ8ubIA+VDHiX93xPRz7x3ilCdedexifV/frM+l1
	M9xCKtdu0ibWyNjxX7BFeTdg4Ib7sWbIbIXv/cs9GwVIQm9lE39NkRepUf1djv60PuTf7+AkXhA
	MODQUk1E=
X-Gm-Gg: AZFdTZdkUwHHYaUM9HKKQffrzLJJBkegE+PErppfwAElGrNWdg/OBA7iYwMzjkP20WO
	QtQDyUF5r4IP/brkqsXI6/P+iGroyAi63OwScUbPS1Y2UU7acgPMfJXV0fHPNYs9vALu6BkrWAU
	u9gcsYtxLbc3ap18AlIKgUcm0eO+NJ0zOBA/l4DcbX21YJp9ziqordPtbXjsJSh7ESkihVzc/t5
	nP73gf9gtpL2szWYUuv20UkbsSclkTwXJU+NTynCZdwAFeEd+NDr7OuJiurPUh5d0LtnXRU/tJ8
	9/sqUDzhyUf8KBXEqbMBmOxYjPbLxEME7WMP/cdiYDUoAMY9nkMo4//2bbYqA544prMFUbLrtYI
	FeU0mcyc5dyoyEe67z2VfF2tHGwMA7wuw3T3TMAVpfzHZ2PLoCsxsVj8GOO4J/RlL3Kb+bYkjT4
	hY8za1NYAUgKhOoykyMJU/DrbqGvyk6A36TZ92x+ZFHRqGepUpuAjSKHtAImIdPobS7MPSRAqEA
	tO89BSssJS7tB6uZZixf87bu/9l0mc9bG73r+33q+mSBwW2IYL7U2ZVtQ1ecl074WEyf4lJvMaU
	mRx2ot9KHQuqF9O+xKMtig2f5vQQBk3yZXL4PFX3OV28zV432sQITIepx+YoengGPMUKABStHLv
	wOluTXJFO/yZCjq3S6KzntOjruQ==
X-Received: by 2002:a05:6214:29ce:b0:926:95f6:32c5 with SMTP id 6a1803df08f44-92695f63604mr199890856d6.14.1798814615933;
        Fri, 01 Jan 2027 06:43:35 -0800 (PST)
Received: from zompbox.tail109f3e.ts.net ([70.49.188.60])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f49fsm333690546d6.25.2027.01.01.06.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:43:35 -0800 (PST)
From: Victor Irzak <victor.irzak@zomp.com>
To: netdev@vger.kernel.org
Cc: linux@armlinux.org.uk,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Victor Irzak <victor.irzak@zomp.com>
Subject: [RFC PATCH net-next 2/2] net: phylink: fall back to 1000base-X for SFP modules
Date: Fri,  1 Jan 2027 09:42:59 -0500
Message-ID: <20270101144259.2064618-3-victor.irzak@zomp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101144259.2064618-1-victor.irzak@zomp.com>
References: <20270101144259.2064618-1-victor.irzak@zomp.com>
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

The FS GPON-ONU-34-20BI GPON stick (Lantiq FALC ON) runs at
2500base-X. When the host is rebooted while the module stays powered,
the module no longer links at 2500base-X, until it is reseated or the
host is power cycled. After one link at 1000base-X with in-band
negotiation it links at 2500base-X again. The vendor firmware of the
host (TP-Link Archer GE800, IPQ9574) does not show the problem,
probably because it cycles the serdes through its interface modes while
the link is down.

When an optical module that supports both 2500base-X and 1000base-X has
no link at 2500base-X for 10 seconds, switch to 1000base-X with in-band
negotiation. As soon as that links, or after 5 seconds without a link,
restore the original configuration. If 2500base-X does not link within
10 seconds after a 1000base-X link, stay at 1000base-X until the module
or the link settings change. While the link is disabled, for example by
loss of signal, the fallback waits.

Tested on a TP-Link Archer GE800 with the OpenWrt 6.18 kernel, plus a
fix for its out-of-tree 2500base-X PCS support: after a warm reboot the
link now comes up at 2500base-X about 7 seconds after the fallback
starts, where it used to stay down.

This patch was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed and tested it.

Signed-off-by: Victor Irzak <victor.irzak@zomp.com>
---
 drivers/net/phy/phylink.c | 195 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 195 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 3cb11a23ca4d..2891b7e93784 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -98,12 +98,29 @@ struct phylink {
 	struct phy_port *sfp_cage_port;
 	struct phy_port *mod_port;
 
+	/* 1000base-X fallback for optical modules, see phylink_sfp_fb_work() */
+	struct delayed_work sfp_fb_work;
+	struct phylink_link_state sfp_fb_config;
+	u8 sfp_fb_state;
+
 	struct eee_config eee_cfg;
 
 	u32 wolopts_mac;
 	u8 wol_sopass[SOPASS_MAX];
 };
 
+enum {
+	PHYLINK_SFP_FB_IDLE,	/* not armed */
+	PHYLINK_SFP_FB_WAIT,	/* at 2500base-X, waiting for link */
+	PHYLINK_SFP_FB_TRY,	/* at 1000base-X */
+	PHYLINK_SFP_FB_RETURN,	/* back at 2500base-X after a 1000base-X link */
+	PHYLINK_SFP_FB_STAY,	/* 2500base-X failed again, stay at 1000base-X */
+};
+
+#define PHYLINK_SFP_FB_WAIT_MS		10000
+#define PHYLINK_SFP_FB_TRY_MS		5000
+#define PHYLINK_SFP_FB_RETURN_MS	10000
+
 #define phylink_printk(level, pl, fmt, ...) \
 	do { \
 		if ((pl)->config->type == PHYLINK_NETDEV) \
@@ -1651,6 +1668,155 @@ static void phylink_change_interface(struct phylink *pl,
 	linkmode_copy(pl->link_config.advertising, config->advertising);
 }
 
+/* Some optical modules, such as GPON ONT sticks, do not link at 2500base-X
+ * after the host has been rebooted while the module stayed powered, until
+ * they have linked at 1000base-X once. When a module that supports both
+ * interfaces has no link at 2500base-X, pass through 1000base-X and come
+ * back. If 2500base-X still does not link after a 1000base-X link, stay at
+ * 1000base-X.
+ *
+ * The fallback state is protected by pl->state_mutex.
+ */
+static void phylink_sfp_fb_schedule(struct phylink *pl, unsigned int ms)
+{
+	mod_delayed_work(system_power_efficient_wq, &pl->sfp_fb_work,
+			 msecs_to_jiffies(ms));
+}
+
+static void phylink_sfp_fb_arm(struct phylink *pl)
+{
+	if (pl->sfp_fb_state != PHYLINK_SFP_FB_IDLE || !pl->sfp_bus ||
+	    pl->phydev || pl->req_link_an_mode != MLO_AN_INBAND ||
+	    pl->link_config.interface != PHY_INTERFACE_MODE_2500BASEX ||
+	    !test_bit(PHY_INTERFACE_MODE_1000BASEX, pl->sfp_interfaces) ||
+	    test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state))
+		return;
+
+	pl->sfp_fb_state = PHYLINK_SFP_FB_WAIT;
+	phylink_sfp_fb_schedule(pl, PHYLINK_SFP_FB_WAIT_MS);
+}
+
+static void phylink_sfp_fb_disarm(struct phylink *pl)
+{
+	pl->sfp_fb_state = PHYLINK_SFP_FB_IDLE;
+	cancel_delayed_work(&pl->sfp_fb_work);
+}
+
+/* The link configuration changed: start again from the new one */
+static void phylink_sfp_fb_rearm(struct phylink *pl)
+{
+	phylink_sfp_fb_disarm(pl);
+	phylink_sfp_fb_arm(pl);
+}
+
+static void phylink_sfp_fb_link_changed(struct phylink *pl, bool up)
+{
+	switch (pl->sfp_fb_state) {
+	case PHYLINK_SFP_FB_IDLE:
+		if (!up)
+			phylink_sfp_fb_arm(pl);
+		break;
+	case PHYLINK_SFP_FB_WAIT:
+	case PHYLINK_SFP_FB_RETURN:
+		if (up)
+			phylink_sfp_fb_disarm(pl);
+		break;
+	case PHYLINK_SFP_FB_TRY:
+		if (up)
+			phylink_sfp_fb_schedule(pl, 0);
+		break;
+	}
+}
+
+static void phylink_sfp_fb_apply(struct phylink *pl,
+				 const struct phylink_link_state *config)
+{
+	struct phylink_link_state state = *config;
+
+	state.link = false;
+	pl->link_config.speed = state.speed;
+	pl->link_config.duplex = state.duplex;
+	phylink_change_interface(pl, &state);
+
+	/* Only called while phylink is not disabled */
+	queue_work(system_power_efficient_wq, &pl->resolve);
+}
+
+static void phylink_sfp_fb_try(struct phylink *pl)
+{
+	struct phylink_link_state state = pl->link_config;
+
+	/* The modules need in-band negotiation at 1000base-X */
+	pl->sfp_fb_config = pl->link_config;
+	state.interface = PHY_INTERFACE_MODE_1000BASEX;
+	state.speed = SPEED_UNKNOWN;
+	state.duplex = DUPLEX_UNKNOWN;
+	linkmode_zero(state.advertising);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_1000baseX_Full_BIT,
+			 state.advertising);
+	linkmode_set_bit(ETHTOOL_LINK_MODE_Autoneg_BIT, state.advertising);
+	phylink_sfp_fb_apply(pl, &state);
+}
+
+static void phylink_sfp_fb_work(struct work_struct *w)
+{
+	struct phylink *pl = container_of(w, struct phylink,
+					  sfp_fb_work.work);
+	bool up;
+
+	mutex_lock(&pl->state_mutex);
+
+	if (pl->sfp_fb_state == PHYLINK_SFP_FB_IDLE ||
+	    pl->sfp_fb_state == PHYLINK_SFP_FB_STAY ||
+	    test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state))
+		goto unlock;
+
+	/* No signal from the module: check again later */
+	if (pl->phylink_disable_state) {
+		phylink_sfp_fb_schedule(pl, PHYLINK_SFP_FB_WAIT_MS);
+		goto unlock;
+	}
+
+	up = phylink_link_is_up(pl);
+
+	switch (pl->sfp_fb_state) {
+	case PHYLINK_SFP_FB_WAIT:
+		if (up) {
+			pl->sfp_fb_state = PHYLINK_SFP_FB_IDLE;
+			break;
+		}
+		phylink_dbg(pl, "no link at 2500base-x, trying 1000base-x\n");
+		pl->sfp_fb_state = PHYLINK_SFP_FB_TRY;
+		phylink_sfp_fb_try(pl);
+		phylink_sfp_fb_schedule(pl, PHYLINK_SFP_FB_TRY_MS);
+		break;
+
+	case PHYLINK_SFP_FB_TRY:
+		if (up) {
+			phylink_info(pl, "linked at 1000base-x, returning to 2500base-x\n");
+			pl->sfp_fb_state = PHYLINK_SFP_FB_RETURN;
+			phylink_sfp_fb_schedule(pl, PHYLINK_SFP_FB_RETURN_MS);
+		} else {
+			pl->sfp_fb_state = PHYLINK_SFP_FB_WAIT;
+			phylink_sfp_fb_schedule(pl, PHYLINK_SFP_FB_WAIT_MS);
+		}
+		phylink_sfp_fb_apply(pl, &pl->sfp_fb_config);
+		break;
+
+	case PHYLINK_SFP_FB_RETURN:
+		if (up) {
+			pl->sfp_fb_state = PHYLINK_SFP_FB_IDLE;
+			break;
+		}
+		phylink_warn(pl, "no link at 2500base-x, staying at 1000base-x\n");
+		pl->sfp_fb_state = PHYLINK_SFP_FB_STAY;
+		phylink_sfp_fb_try(pl);
+		break;
+	}
+unlock:
+	mutex_unlock(&pl->state_mutex);
+}
+
 static void phylink_resolve(struct work_struct *w)
 {
 	struct phylink *pl = container_of(w, struct phylink, resolve);
@@ -1763,6 +1929,7 @@ static void phylink_resolve(struct work_struct *w)
 			phylink_link_down(pl);
 		else
 			phylink_link_up(pl, link_state);
+		phylink_sfp_fb_link_changed(pl, link_state.link);
 	}
 	if (!link_state.link && retrigger) {
 		pl->link_failed = false;
@@ -2090,6 +2257,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
+	INIT_DELAYED_WORK(&pl->sfp_fb_work, phylink_sfp_fb_work);
 
 	pl->config = config;
 	if (config->type == PHYLINK_NETDEV) {
@@ -2175,6 +2343,7 @@ void phylink_destroy(struct phylink *pl)
 		gpiod_put(pl->link_gpio);
 
 	cancel_work_sync(&pl->resolve);
+	cancel_delayed_work_sync(&pl->sfp_fb_work);
 	kfree(pl);
 }
 EXPORT_SYMBOL_GPL(phylink_destroy);
@@ -2692,6 +2861,10 @@ void phylink_start(struct phylink *pl)
 
 	phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_STOPPED);
 
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_fb_rearm(pl);
+	mutex_unlock(&pl->state_mutex);
+
 	if (pl->cfg_link_an_mode == MLO_AN_FIXED && pl->link_gpio) {
 		int irq = gpiod_to_irq(pl->link_gpio);
 
@@ -2754,6 +2927,19 @@ void phylink_stop(struct phylink *pl)
 	timer_delete_sync(&pl->link_poll);
 	flush_work(&pl->resolve);
 
+	mutex_lock(&pl->state_mutex);
+	/* Do not leave the temporary 1000base-X settings for the next start */
+	if (pl->sfp_fb_state == PHYLINK_SFP_FB_TRY) {
+		pl->link_config.interface = pl->sfp_fb_config.interface;
+		pl->link_config.speed = pl->sfp_fb_config.speed;
+		pl->link_config.duplex = pl->sfp_fb_config.duplex;
+		linkmode_copy(pl->link_config.advertising,
+			      pl->sfp_fb_config.advertising);
+	}
+	phylink_sfp_fb_disarm(pl);
+	mutex_unlock(&pl->state_mutex);
+	cancel_delayed_work_sync(&pl->sfp_fb_work);
+
 	pl->pcs_state = PCS_STATE_DOWN;
 
 	phylink_pcs_disable(pl->pcs);
@@ -3371,6 +3557,7 @@ int phylink_ethtool_ksettings_set(struct phylink *pl,
 		linkmode_copy(pl->link_config.advertising, config.advertising);
 		phylink_change_inband_advert(pl);
 	}
+	phylink_sfp_fb_rearm(pl);
 	mutex_unlock(&pl->state_mutex);
 
 	return 0;
@@ -4026,6 +4213,10 @@ static int phylink_sfp_config_optical(struct phylink *pl)
 
 	phylink_sfp_set_config(pl, pl->sfp_support, &config, false);
 
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_fb_rearm(pl);
+	mutex_unlock(&pl->state_mutex);
+
 	return 0;
 }
 
@@ -4054,6 +4245,10 @@ static void phylink_sfp_module_remove(void *upstream)
 {
 	struct phylink *pl = upstream;
 
+	mutex_lock(&pl->state_mutex);
+	phylink_sfp_fb_disarm(pl);
+	mutex_unlock(&pl->state_mutex);
+
 	phy_interface_zero(pl->sfp_interfaces);
 }
 
-- 
2.53.0

