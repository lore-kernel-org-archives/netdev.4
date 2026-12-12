Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091310;
	b=fOQmd5wowmxwAVH6VfMqLMR++Epm+1x17Ck3xwv5Ht+13/y2KMkA0y97TkFXqLDSjiei
	 6rWU9ltv34QSepCggzFwjSeZANEQQG08+bx1qQcsJo4vovB0ZyPVdjba67CF2ZkjAx7Re
	 ClKfC7c4aPU13CWB2SIqT+zbiBMWzueBS6xJriUPH4XsH0Ooe1qSKXT6SEsrcAeaI4Jay
	 Exr5VF3pkpkyag4Ybp3pZ8J5Un0mWmFnuSjk7e+4Nd9O7RYWxD4DCsDg2o/Vp3VIEavcP
	 Qa8oPoaYrDidAfl2GfR/4RLt5rjXy5YboBmx8Df+niXmdDd0mavB3g9YsPqiO0ZqgIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DYnYaXSxnoq1Br/EZA4Bf+Uwfl3eBARLVLYeLP5u2NM=;
	b=KNIrvBVTzJOkRsWWj+H61g4Homm055g+gET0TITI8GUVbqYHkdzjigi+Hfr3AufV8go+
	 zlFQ1sqeYqnArbgqcY28qlgYhQ/sCI5CL5JgHh61LLGsNwZOqV9zm6l1g6yzK8YwkT6Yt
	 r34Mb4dkGWmzw+F5JM7/TbzxPhaAhXup1kwZAcYBXEbhu5oHzcKwIoTt64siceOi0nl0i
	 0SPz9TutCKUevTNocFWao40ZYw5HpfvINm7GE4pVhv2hB5DNc4+wIm9FRE73agpXlo1Iq
	 8kcOoFh/C7L4OIUmPEhpxM8litZtLKaKOX2qR6hxrBPWvPWDJsEei7kPbDYUJzzc8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRmAVkWS;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1AB606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 16:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRmAVkWS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1295947f8f.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 08:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091309; x=1797696109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DYnYaXSxnoq1Br/EZA4Bf+Uwfl3eBARLVLYeLP5u2NM=;
        b=mRmAVkWSZk4eM5KPK5Zfyvkgzzl1C7xPtixuZyvLY0vtFPfrbd7vldRVndZYaVzgXR
         Bm8WWGLKgYGcQ6DJFxEJUO6m1tGiA96/8yw4GWrNELSfpIjq/m5Q2L8utc1sAPp419zV
         G1AY1cWnyMD54QG8Tw1eIljS6aJXG67Zpqu5DZHtQZ16EZyLHXKVCA54swwqVsugSloP
         6Bz9LR7ogJ9sWkDuyDMpGLyezItuNx/jweriZFKKwI4NzFH7o1ynZ0S4rNbOheodasrn
         mtGY2hNf0TCxUjtOtgQx57mxCGJY8DKbUri31x2d+YVgn5dptyJ/E09ezO1WrJoHiCev
         2tmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091309; x=1797696109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DYnYaXSxnoq1Br/EZA4Bf+Uwfl3eBARLVLYeLP5u2NM=;
        b=IqPmD66o8U7bv3sJt9a4DE7YJ0QE3pvBLsQ+MFRrjsG8EDCi2+5cPbR413Te0L1ufT
         xUcMvyq+jsB3SD/utpovAO6Z4/fqF1woae9tNMgg5wUHo2mqFZXii5VA08dmFGWJTC5g
         pGn5wgS210HS+orFwmEaa5it4tGM+nPFgbIQbs+OF4HYQTJa/UrBtrAloblEwIzqWQrB
         3SmA8tiarv9FVSW3J5/YeVZC2TX3MyWzIj3u7rbGtwBdSA8DaWNXaxhQuHPJGbN9NU9G
         d9MPgL8x2tmFgQGLM0pRn4SIQU3rhIVQkjz9o5IiSrC5dkCotjZWdZ/Z4vyDTi7ESkKy
         Htaw==
X-Forwarded-Encrypted: i=1; AL+hErFxVXDOJJRAwbntbXMbDghQrwUPxbYcJahzQrfdh7OMcqmoENNbHPn0K/d71AT6tJ9v0dR/zK0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFBF/i4iyJDSXs514cgV6HTxC6+XmPcEBJID2315pjkd2j8j42
	64E9Avx1gwcC1A+E1nE7ew7kCA73l5CwFOGMEUOFBlgST1oo+VYA9Jd/
X-Gm-Gg: AZFdTZeiT9uw8wCi0jKwpvkdUhkPTNzai8k5h2CaKFdMBdtzgeg8DD6S6tXwwD5WFnK
	AzKR91+r9RY0wuRbQ7mP+mAievz3XWsqie/rjGCDjdeNZzsmCqaQARqJNr2BvTTuwzMugCYmRLe
	Hxsm/9EC2LFIIaivHxiwnGHBRaZYHTaurTJi3vVCsPfpYrthLeSX6CcZcxl9kWf1uUoh2SUXdoF
	w7dtRRjTPqi46AbO7wUe5XP7rOdVu7oUORVCmYb01KaK5Bo11YxiZoViDdRcjnNesXud4FFtQ2s
	YaAov/lwA+9UkZD4UaSASu0iUHL+IufaxLqN1PO1SLHfdkQ2MRWDXPmjMjO5lm5bACnCPQWe8Zh
	iOgS4tXWFFhKEC+H3yoUkFV2CBw8Itja2rg0QqVht6lpf9+lYFq+jAUGFqBvhR5MjsbKMyAyYeQ
	1ZsYweUAZvidSU3VyKz6iY4IqO72WwpEBL/n+r1RUNzMOjV+zGYiyKtNbDcfR6Jrf0/EKfLjVY2
	it0ZnkHf/FAi0diM+cgQjA3x3l7xDyvlj8Zo74EtVwkO1dg2HtWJ5xmpdz350WGNBOYJM+A6vOP
	5KHR4su0j/wnwnrNGOQZ/FNPT+lvM9JplSHFCyotyT0ZBdpgJtpNEvcVK4mLtrRCnabPPeUzBUg
	H1/dSHpbNdr4CxbfDcInQqh0bH0SIiaJD5Q==
X-Received: by 2002:a05:6000:22c1:b0:4d1:6718:fe0 with SMTP id ffacd0b85a97d-4e5594a510bmr2367235f8f.12.1797091308412;
        Sat, 12 Dec 2026 08:01:48 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e342817050sm13427181f8f.44.2026.12.12.08.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:47 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net v3] net: phylink: make PCS phylink instance access RCU protected
Date: Sat, 12 Dec 2026 17:01:38 +0100
Message-ID: <20261212160139.1338441-1-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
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

In the context of phylink_pcs_change(), phylink instance is dereferenced
from the pcs pointer present in the phylink_pcs struct.

There is currently a fragility where this pcs pointer is never set NULL in
phylink_destroy() and would reference invalid memory after phylink instance
is freed.

In this scenario, if a PCS driver calls phylink_pcs_change(), invalid
memory can be dereferenced and phylink_link_changed() is called on freed
memory.

To address this, make the phylink pointer saved in phylink_pcs struct RCU
protected and access it under an RCU read lock. Use rcu_assign_pointer()
to update the pointer in phylink_major_config().

Disable resolve work in phylink_destroy() to prevent the PCS association
from being restored during destruction. Clear the association and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls.

To avoid introducing an RCU grace period wait for each port during
multi-port device teardown, also clear the association in phylink_stop()
and restore it in phylink_start(). This allows grace periods occurring
during netdev unregistration to satisfy the synchronization required by
phylink_destroy().

As a result, PCS link change notifications received while phylink is
stopped are ignored. This is safe as the link has already been brought
down and link resolution is triggered again in phylink_start().

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
Changes v3:
- Fix logic error (forgot to include in the final patch after testing)

Changes v2:
- Better handle RCU clear for PCS backed port

 drivers/net/phy/phylink.c | 47 ++++++++++++++++++++++++++++++++++-----
 include/linux/phylink.h   |  2 +-
 2 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6b6c521f7b35..003d152d659f 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -17,6 +17,7 @@
 #include <linux/phy_link_topology.h>
 #include <linux/phy_port.h>
 #include <linux/phylink.h>
+#include <linux/rcupdate.h>
 #include <linux/rtnetlink.h>
 #include <linux/spinlock.h>
 #include <linux/timer.h>
@@ -45,7 +46,10 @@ struct phylink {
 	struct net_device *netdev;
 	const struct phylink_mac_ops *mac_ops;
 	struct phylink_config *config;
+
 	struct phylink_pcs *pcs;
+	unsigned long pcs_rcu_state;
+
 	struct device *dev;
 	unsigned int old_link_state:1;
 
@@ -1240,6 +1244,20 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	if (!pcs)
+		return;
+
+	/* Ignore just detached PCS */
+	if (!rcu_access_pointer(pcs->phylink))
+		return;
+
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1294,11 +1312,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 	if (pcs_changed) {
 		phylink_pcs_disable(pl->pcs);
 
-		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+		phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2087,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,7 +2175,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
-	cancel_work_sync(&pl->resolve);
+	disable_work_sync(&pl->resolve);
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * Wait for readers that may have obtained this phylink through
+	 * a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	kfree(pl);
 }
 EXPORT_SYMBOL_GPL(phylink_destroy);
@@ -2621,10 +2648,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
 
+	rcu_read_lock();
+
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
@@ -2661,6 +2693,9 @@ void phylink_start(struct phylink *pl)
 
 	pl->pcs_state = PCS_STATE_STARTING;
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, pl);
+
 	/* Apply the link configuration to the MAC when starting. This allows
 	 * a fixed-link to start with the correct parameters, and also
 	 * ensures that we set the appropriate advertisement for Serdes links.
@@ -2740,6 +2775,8 @@ void phylink_stop(struct phylink *pl)
 	pl->pcs_state = PCS_STATE_DOWN;
 
 	phylink_pcs_disable(pl->pcs);
+
+	phylink_pcs_clear_phylink(pl, pl->pcs);
 }
 EXPORT_SYMBOL_GPL(phylink_stop);
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index a7b6294cc4a0..27515d0bc57e 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -494,7 +494,7 @@ struct phylink_pcs_ops;
 struct phylink_pcs {
 	DECLARE_PHY_INTERFACE_MASK(supported_interfaces);
 	const struct phylink_pcs_ops *ops;
-	struct phylink *phylink;
+	struct phylink __rcu *phylink;
 	bool poll;
 	bool rxc_always_on;
 };
-- 
2.55.0

