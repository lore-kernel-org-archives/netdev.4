Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844419;
	b=WyplKxYlA57agahu4lskxBs7P8upTGNchg6fytYFHXth/czq6OAEo9JZCNi/M4rnZB3D
	 nBOhoaX9Gotw4WnJkhXYOmhERNcbTp8qfddp45Fi7KJTPiz/jE5/VWw40bE8MzZACWXxk
	 fJnCUEnnbOf8PY28l20/ARd/gBZ3qR1XsHqbsOFRlK2cbBmxmQ/3U8SHYVaIRmty203IE
	 4qJEAv9ie/lul0G2glt+OC9sKfgtmX73CYxIz55DRRgupugGdIkDp5UJI7Re1VVXwqSXp
	 0lKtjUmNBZ3gIdkKLdYI18iY7Zqhyu5tLDZGphbFsDyWuJP73PZc99CuFGgUcO4uCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
	b=Emo5EZc+Lcfy1cMnrWYisRXWI0mMGYYUrilKplRLSHFzoFYj2pPpOsfbHF2FCkHPKUo9
	 A4WKfYCr5rKR4NkqvhH1ASzSVhhwUQ1cSFTeS54yTe2z5wYgfBGbY+HrqpHWmxEP6jrbT
	 jvifLelGlYvjS67KwoxrRqg7TOKptSgj/PpqheSr5nWSHmvP4Q3PHMKgPuh7Syjq13Gnc
	 FX5UL7HLTu0hzpEMwySCTHQl1iYMo6YjLadTwzoH6V4qDqpzxsLptd7KPH4xxyBzIhCPO
	 WbLb8S7i4Ppoqk7BGHjNAINzpu69QldNIGkT78/XHAv3RhCaxtiKVJ9BwDyjnWIVNxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msJxMsIS;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C059606A689
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 19:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C059606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=msJxMsIS
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1365769f8f.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 11:26:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844417; x=1797449217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=msJxMsISVdHruxeGNzWWhsYs/8J+nlxPuHictdzKFss+VgBc98ZS6ymFENTZm/cyOJ
         9BJbROzJlXMJcLkhBEiy7vrcnCAT2AT0VKAiVsY3FuOKsMeC1bph4zPiG8/V+ZM0q4S6
         kEj5gruDpfbJlSYDzNK1R6VvIp9h/KU74T0BG8TQ8XmMxVANGVr2b7EhIy7TBnRLp/Gx
         eJnQJx3ww1FeIqADPWjGwnOMbIBsBfPc5RFNz45PoP7Oi0pOempaz4RqmoXMpwgRMkVC
         mk7PYFx8oVN2J0EuwMlrGihVYQ+oZW2ZB+8pmRKz7JJ/HkTT5n90Ibq2DZb0rWuCBQEp
         K/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844417; x=1797449217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=wI6JPkEdp1y1uRMg8Dr5l2+IFLNyHrpPphD1tkuJHAI=;
        b=uHJksRZMMsO53OjXeHCO+JS0IOYWJfQOhRL6MEZ0Jw4or9gc9LdyjZCP5AS9EPrSZG
         I9BZITxFHM4QzaCvJBIKMzmvIkNf5o79Ywxz6AtcMJY7OkXm2xBfdeFZGUk9l5iEZq9q
         I0C4Rxvmo+s36O6l/0CT5itUfgW/Vs1q+mNWIuzC9uceGlJPMqjGX7wsABE4OEOowaZF
         O8Lr0toAuUUqCDb8pvLB/tyn7NeKajJyUTMTmdzwooKaWrBZZIdLdkd/EkaozIhtgrZ0
         LI7jLiJqAF1K3nmCvHrBBo3x0vpfzkLATVgwB7PQOwB/5jRoT5ale4N/snP/Wb+agphM
         t9fg==
X-Forwarded-Encrypted: i=1; AL+hErERnBiXjc+o1M5jsnpWMiIf8+piuujokvHh8I/4sR7z8ErrtJ+330TuflkG67+n8C6MZ1Y3XjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGALqgWvF9y+0mVfbzVGc9hNDxfpnZc9LGpogBWJNgapymiyzOz
	A8vqWXVcIqK82eodANXlV8v92DazumRBNW7D8nii+Ksk0kIf91P9Ubim
X-Gm-Gg: AZFdTZfDM8C0aNWhvBJmlzIo1a/AeAb72qMEGPVrjH+dwGNNQ9dKzQzgSHaEIZZrXg4
	vrF0OBq1BtqZV+DMnUUP09fZEYgoguq3jLXT+B53Xq0xLxH4bwH4p7nQ4EYmOQ/9EFVNqAIUFfp
	u/zOKzIEJ3E4W4q5E5Iid3Fzl1toBWxbNiqD2Al1XLJhFurfhkY1unlgsFcmtpcntj0SaO2+vXJ
	FcCjU9ismuQUFz/1S2LJYay87LICL8zBDUtP9eMlw1b5dUYagedl+GN6fLRP8fxuE+HOha8HxZx
	Y/liJNUNjpCFaRwkuCpISafjd9HnVHSWn8XVNbW89ArXhxu5Ik/InC/HhP2WRNh4fR9S7s0MGwA
	2/00pgq73faJuxxIJ6E8N93nfaN5SgF9mkq9oQQrwhrQhETmIa6LHQA4YdoEOR9AgJV95tmvVdR
	0W5HVzBCfPG6USkkuTwt/Ooary0xTibqMLTG5bsNdYLJSvceZwhkuXLXG951KKX6nmcm20c/ixg
	BKzzwMO8uNW7UGLkJ//guCV7mxARgJyDUyIGgmbqDU7Mur3FBZFgUXKNrANfxJZC0q5JxR1UZ47
	5bN7Og4oBC5jBLKOSx3jYXOdfxu6DALSfU/AF4+pQ+2J8hrMc8gPrTcBC6GFcCu7snjEovUxf1j
	mSc0SF5sFKoyEMBHiuTyWyHvstC3XaAH7VM8=
X-Received: by 2002:a05:6000:3101:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4e03fc97ad4mr7661883f8f.4.1796844417469;
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e029007665sm8658055f8f.38.2026.12.09.11.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:26:57 -0800 (PST)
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
Subject: [PATCH net-next v25 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Wed,  9 Dec 2026 20:26:25 +0100
Message-ID: <20261209192644.816952-2-ansuelsmth@gmail.com>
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

