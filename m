Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906096;
	b=O8LEf+A8P9nr1EreA/MIvSTxclzDUXnPvHCX+9j/H8KxAQrzEj3jUDCTnO+3BSS2ruxU
	 cyV2/19jNNxCwVE853NwndC6S+2mVTctOy8PDBYo6XG51zQHpcSmO/J3NG5MWoS7XXmYz
	 wjuxkvMj/68FNIzJjHqUo08Td77aDD4X/0yQcXDijbcXn7e1mp6VBHu7yhCa+sCnGnTPM
	 xLk8GyJrLLwb0yQsz4Of1I8X079eLX4gDcjgxtPs8a5+qzaWmhev2p6tvJYaSkjotk8B/
	 vWIYwHqRdtnMqODL5DS3yR45uDx5YOKfwCbYJACW0vFbIXI4NAEl5H1GlQI1y1Q9GWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
	b=TgWVexsqXb/9la2QMB8nM8LY+NJ7AT9q6OcIbSXb9jjf5dXRxOzjBhOwXufUph0lgGaZ
	 viQ96y7CRF3IA/kb5PgjFFqxeHb2HTYx+3FliLYBGUbpgjQjY0SbIR5sPpjraBgMUJcYC
	 Kq+10rjGllg4rh96eZlGd7IQsrTB+MQuoZMmiqEbVDaivLmACN1hGZTlAaENkbJoRY3DS
	 BZdSddh8tgWYiIn10Hkk/SZeuhN7z7tVemoFQu/WGpC1i5fLLdY+izR0fnN1C3naUm+/h
	 QMqDfZtZ5jNvfFXS+9y61jAM5ZsOLEaStHWBNaWPhfpbu4zzoF5tPMYyEyiklvv4g3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ws2Cd/Um";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EDA606A339
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EDA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ws2Cd/Um
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso1950690f8f.3
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906095; x=1797510895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=ws2Cd/UmG2N8pzKEbWD25dmdaQoignI3PZas8VT6MrJ1QerdhbF1VkbKRNTn44ioRg
         QvVKjVr4G6jZ8gacHVy81crpcJYLKmjM8CVr85nsouHRG3HUURrVJMSDfNXFZqQ/6kXB
         h2EHqeb1uwIjpjOiVWSX9slH00vmdZTFlCnGvD6dWPobRV7AakRf+NEhLV12b72pZB/i
         9VBEXN132+9oJJZpiCtzo2KfzHTLCr6QvZjyg+XKM2/tUlPCP8s8SFUW+Kt6iT2djz7v
         fMhl6J30LgU7wq0ADWMf9KAVTF6ZItL4+qBvMx0J+mgynLwWKs9ny6N07U8fun/+uGK5
         9mVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906095; x=1797510895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=re2e11ye2ymDjmThkfYY0kwSeBCF6bxILHCUIiuZidw+Uu8hSExURxE7/EsPgmsf+/
         UDDWRxu0spAPwcZUHSDB15LeFCwQLLnfD/d4AZUI7HaWcXdfMvPO/ZD7b8V5ZkGXTsMz
         WHz11RIdSrb0o0E61zOiYoGuhHLVg7vsafLskywxaRVbaOCIpsbTVXd1ow8w0NGT1CnK
         Fbt8Zbi+jw92T/Kyqmf5a6fkR0EmnLVHu4ZwJxHPa9hEiT7Z89S9qiaVH6+X2egWA8ng
         NjECbgLRRkVTg28mPFIkTi3aEKNBJviraGtDQ8gtC5V8ruYiAhd4OCEdg5oPNy3VgvsK
         xvuQ==
X-Forwarded-Encrypted: i=1; AL+hErH+BtcZtTux8J2L0K5wAqsgAz0oTtOUdPpCZXeAlYyNKK4D0puNtvYBGf5W+WDvcrDwDi8XJdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2riI6LgAmqrs9bjK6qPeC0Uxxgp/boWe16nhDKQ/XvluuswUi
	U4ceu9yfj3VivS91kyfRHfFA4eE9RnxMjp3Fk+qv0ivqWYAAiYY0aA2I
X-Gm-Gg: AZFdTZe9o5pEhFnE6aIp/56Q6Y/Ez+gbabYiG6QbC7RHh0HtwY5XJw0n6XYeey+XX5C
	YmQDHMLrlCKNV/PmSMnnNK9X5mIGEeVj6mE/1AWDIx0yCUcILi5JzlLl+aNv41xTwnyPBI6/Nuq
	trT4UC/YBY+m6dWqoj3MgiMn6b5/Ev/JXxCElMbnEMKJL2XHfK3ns3yixn3R3VxeVde0WQpGSy4
	SgUZ9iTe4b6ZbG1yDP7rwL/aYKhqkXKMUTkTE+KuGrJgtZ0vJ/fRRwUIjaoBEJjc3PqUECkOwKN
	xwFiwkNUv/W833J5Cxz2iA83Fey9MR80+P3zN8tkwOOBxDFomyYc/8WA1ikm2c5/fzZRbBWrVQt
	ObmuPC3QeU5TQujbxioDQBMwvKSSNStBKfDILrAffxH2PJ4zoRwjQgeiFF1SBj6TQZRS3RJW5WN
	6c0KGKV04b1NcaKLHbojldm13TtvIG/OshWyqVzoELxVjHOtUvpfnI3jBY5crxkf77tjekFs+uU
	Zcy/C1eubEmue24GaaJKCa6l6XTm54I4cmMeVkURGyqUnorQKE5DCBjPgZYCH+JITJ2FGulULeN
	NHO6x46FmOY8KLWLxYXFL4dm89PCS8F8ZAe9iTXItJXMK4GKaq3MEIZWOzONZgoP8fI3Z4Kyd6v
	XQmczbGl1AFwBW8S+ct2A+REE5/+HrcX0MA==
X-Received: by 2002:a05:6000:2c04:b0:48d:ed0a:e064 with SMTP id ffacd0b85a97d-4e04b781d3amr10535069f8f.24.1796906094761;
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm5042867f8f.24.2026.12.10.04.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:54 -0800 (PST)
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
Subject: [PATCH RESEND net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Thu, 10 Dec 2026 13:34:28 +0100
Message-ID: <20261210123444.1105789-2-ansuelsmth@gmail.com>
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

Also correctly reset the phylink instance pointer on phylink_destroy() and
synchronize RCU to wait for any in-flight phylink_pcs_change() calls,
even if phylink_major_config() already cleared the association.

Conditional RCU synchronize logic is used to handle case where a PCS is
not used by tracking the RCU state for the phylink instance.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 32 +++++++++++++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 030330a5c373..479ae87d2daa 100644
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
 
@@ -1240,6 +1244,13 @@ static void phylink_pcs_neg_mode(struct phylink *pl, struct phylink_pcs *pcs,
 	pl->act_link_an_mode = mode;
 }
 
+static void phylink_pcs_clear_phylink(struct phylink *pl,
+				      struct phylink_pcs *pcs)
+{
+	rcu_assign_pointer(pcs->phylink, NULL);
+	pl->pcs_rcu_state = start_poll_synchronize_rcu();
+}
+
 static void phylink_major_config(struct phylink *pl, bool restart,
 				  const struct phylink_link_state *state)
 {
@@ -1295,10 +1306,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			phylink_pcs_clear_phylink(pl, pl->pcs);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2070,6 +2081,7 @@ struct phylink *phylink_create(struct phylink_config *config,
 	if (!pl)
 		return ERR_PTR(-ENOMEM);
 
+	pl->pcs_rcu_state = get_completed_synchronize_rcu();
 	mutex_init(&pl->phydev_mutex);
 	mutex_init(&pl->state_mutex);
 	INIT_WORK(&pl->resolve, phylink_resolve);
@@ -2157,6 +2169,15 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		phylink_pcs_clear_phylink(pl, pl->pcs);
+
+	/*
+	 * UWait for readers that may have obtained this phylink throug
+	 *  a PCS while phylink_major_config() was clearing the association.
+	 */
+	cond_synchronize_rcu(pl->pcs_rcu_state);
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2642,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
  */
 void phylink_pcs_change(struct phylink_pcs *pcs, bool up)
 {
-	struct phylink *pl = pcs->phylink;
+	struct phylink *pl;
+
+	rcu_read_lock();
 
+	pl = rcu_dereference(pcs->phylink);
 	if (pl)
 		phylink_link_changed(pl, up, "pcs");
+
+	rcu_read_unlock();
 }
 EXPORT_SYMBOL_GPL(phylink_pcs_change);
 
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

