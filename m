Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003844;
	b=VCaEqzukcmMU49/YyfUV3ojY/BoGAGxkaWgZLQH1AUdGq6PyO+HGf5oD5oQs00WpFSks
	 +/KBQfowT27i8QhHpm3WGnLxRX/d468hyT/5IF63qlYBqun0jZhj8Ubyfk0/U/QVSml74
	 xJBCQEw7sn5cBuARfkukGluZu6/m2Y6z7evulQFeslAorQ95CsQadYcOlOn3J8auTlnje
	 kyDGBVVBzkBqiO8mcB9wdPluPmxL8GmUXn9bH6UsmbYz5pIApCJexl4txx3oqn8ZwViTK
	 RH2iq+Dqb3G3VD6KJ7lU3b0543bbLrQUZkthr0f4JdcMAeUwjRnwg24sVWa6cZSSdHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LfhdfqXYSeFlCs+oZqf4SChXSdPS3P8UAeWbXBpGs3k=;
	b=wtjZP3DF/hUxbjFZXxUSKJO8UQH0Ep2OnNdSQUnHAjpAVllr0ycBgFcr+hcVVOlXSXRw
	 mKSM1Rkb1dN3rmxbzavHo6JpKGBwyDcE4o85PeWgX5UnOOgD09FguM7ObW1hu/nyZCsLB
	 zF2PtTu8gVoZEMBf2/YNrR62bZ4+XMMx4Z17oiucT+eDqhpI9pdWC799s35shsc5ogsib
	 qX25L2roBrJBPcfs3vpTcuXuySLmkcNwO8B5HQfsBRJksbYt55xeDWTIPd6l9+7vkiLPq
	 IkAGpiVshisChLd4Yk2AtfclfvGTy0cCEN10B1KrOCVyeej7KM18mE9fXTdPMlcf1Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vzgl68Wm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59E7606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 15:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vzgl68Wm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa5103so633899f8f.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 07:44:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003842; x=1797608642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LfhdfqXYSeFlCs+oZqf4SChXSdPS3P8UAeWbXBpGs3k=;
        b=Vzgl68WmCoYTULGTP7U1rL9yQaGEvJYvos7VAPXb1VTkFbzb+i+kXY9e8Z9QF1vX1h
         yF6vdPj10OGB2jLQfo9cT3N6MsXI2jlnb/XY6cWa65l0bX32rCBdtMtSOCpf9UKofmUV
         g2eorHmiT18e9wenZCeF5yvRSsv4I9Mzh1VUCIwRwbl+oq8h+2KL1OU5VKX154/5+Gyq
         cAXCrO7EIJlu1QoirJFCnCfKriq0wTMjqdyFNLYogjS3ctEwwa7YroEBKgKs/yZ3kvqd
         09DWa8uEaH8k9Q0DIKsdoFLIkxu4Rhz3F+G+q2aAyb63/nZW4SDyrQ2FrxDXqhAkjNi/
         IauA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003842; x=1797608642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfhdfqXYSeFlCs+oZqf4SChXSdPS3P8UAeWbXBpGs3k=;
        b=BuTnhbEIYmg6BQiDi+qB+CGVAdgMfAFRWXxQicW9tE14UocmLa4ta2T+rlZBu8k8R2
         3VQqFxfES+/3LIdMdzLp90ZNxd2XagA5/M4LmucsQ4blVPEPewMYTeCF3CV2VVZ5yF61
         CGH1eJ6j17GRnH47ufX3iXK/u4ALQjuJW0D5gMGTNtO4xEdIOwd+EdUscAZNV2P+1StW
         LMN05Swri6txr/pyFMuoIffBaLfZEnoh4RoYpAnruqXyImiLGIK+OUIuqnouGvuSzx7p
         ASKgcJkKKAG1DMttOyJqQvEWH7XWIq1XQnHa+OssRKd9bfuJY5aFTkLANvpBQjsON9cd
         BEzA==
X-Forwarded-Encrypted: i=1; AL+hErGzYyk/Qrm+Fw34dkmZcjGJ82j1bs4pHWD3npOsPlRiO7llPrOj9ooLP27oU2Lkz/3ENBq+Pj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNmJZj3/iaXJZnD9NX9l8BkCwLf0B7/O3y4mlpRwie+1eyb8ej
	w9o0YK0dO/ZWz21OAglKEgX02HO14vtoMxIwNyNWAt9T4ymvyyCBVNApi5lSd2ct
X-Gm-Gg: AZFdTZcw6YcMz/vfJcLluqCn9QVKpmTS/PlOKRTkbUK7mp9zlFHyvO/bckV6QMJ8vnm
	6TWlk8zapgve86qL9mNpYmpel1Og3ZD2HFGq375o0usezTW71diOZqCS/I5Vo9Xa0DYQ8lCkpSD
	mM+02UvP3vTyoWi2pDNLmfGDtO5LtdPCU/FYQNehkLmKlwzctZRDC9KfYgS/KLrV2RwTPH8dsma
	vNdExummfGlpLgsegfoMjoNshv0J2GKQ9nGsgwiAxtSQveYM+upMa0gLjf9e9GT76+3R34THFTz
	MkLNmOq87RE0cOF/U+aXhLdW5b59SlRWIcDcUDMyANN3Usla7HXtDE1G1N8U58WPyp2FrH4yH9U
	NE6UD0DDZJAJhw+u8QiR5bpQGHtPNxAaTjg8qjp4R67i1PZcpVolnUKgm+D0/lzpyiLeQJLOevn
	CXiuTJ2sajNfZsnrNx/UXGpcYRTKjhmjw7IoGxOxi3s0ZVtM+KlfjKWt54J1CyjtKr+OaD9MySZ
	diujBHdCF3cL2lsg6u0fuUM7vLlGvIZ8q1fSe3A96RWIzygMzTs0d6FT3FIgGHmRnsBfeQ9AGMy
	ZB7goIvkLnWtxL+rWTvrgrj8XHBb18x5Dr/7xHr3G+/X6JAVz25s+MWmRkvwqpBL6pNfKJ+ShgT
	YgY609UkKfM7zkYBcVvwxnnx9PcjMgZ0OQ8dUMoXJBY3al2nmwwv5iA0=
X-Received: by 2002:a05:6000:228a:b0:4e3:4f09:7bf8 with SMTP id ffacd0b85a97d-4e34f18bed0mr5078466f8f.55.1797003841851;
        Fri, 11 Dec 2026 07:44:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm6032814f8f.52.2026.12.11.07.44.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:44:01 -0800 (PST)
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
Subject: [PATCH net v2] net: phylink: make PCS phylink instance access RCU protected
Date: Fri, 11 Dec 2026 16:43:39 +0100
Message-ID: <20261211154346.31572-1-ansuelsmth@gmail.com>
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
Changes v2:
- Better handle RCU clear for PCS backed port

 drivers/net/phy/phylink.c | 47 ++++++++++++++++++++++++++++++++++-----
 include/linux/phylink.h   |  2 +-
 2 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 6b6c521f7b35..0b7ade1584df 100644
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
+	if (rcu_access_pointer(pcs->phylink))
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

