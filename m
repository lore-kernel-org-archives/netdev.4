Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993582;
	b=C6tkaOLEzGRKMxvlofHtsHoZxTIHPkkq60ggZv12/ed7PkrCn7T3uBr1wJiplO3KqfxW
	 3QKZywn9ehmf3fE5g5cfyquMZQy2IMK8yBp9fAieUkg5+NoSHGDCGWGN3izGt3M5lw7t4
	 FrFi8xVYTbE6mUBBGtiIyxBHeiVGx0eAhp7gIKEeXGeaVjl+EsfB+OXvjEv7fnxyhDKMH
	 W5ZE/XQ2EZXJZ32afV0/IaalTI2GtbbV+tC3EuvMqOH/nQQfOumWU/sex3HHH6LjbeF72
	 9iGm8eMIfw38XfY1JZKz38OSWthgAfQGNZBPlgK9B6jliUDdvOJpZEa2Ps3uiMcRctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
	b=HaiO0I+OT0wlPNjlQtJ0HvjpDDZPDQc0izKrjBk+MBw/bPYJ7/t7Rs5KblMD8ce1WjcY
	 +pYakQOkekaP5Zv7R8Bb0sRPd3YUxZ7w65GsCr4X7MVcPJqauB20leGnlX776Y0nhRBXH
	 JHuIT7Cw8IEexDqTGUlvDH01MMwYNPqbE+Ahi9zwhh8QFXoh0Uo/LFot0leyq+pkR3fr0
	 5wmKM6lvCy3g4rcG21OqjDAiy0E6Gtp+Z5NjQX0osK4kDLslsImLuMTJxMw+KBVKX33ZO
	 2wIFXoWo7NawQ+Hf6MXzoM/JtamvIalkmVhnV08REWgczZ7UzcdIC9EytfmIPc/RFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVGA9f10;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95569606A337
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95569606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVGA9f10
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5640491f8f.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795993581; x=1796598381; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=NVGA9f10AqpygOcVHD0X8nDtxyIRBCwf3DAF1mgT92fzPxgm13x4WxA8LdI+6NGENP
         GCEgJ0cPq83wjsDYOLQ4blHNLT9gN8aPqU9JaEqnk6MNlvdwq5mVfFUZkxcV2hyngfLS
         Y5k9oNxuBO8iIrHVd4OrCviEOx6MWTeXUEPSpuZ6L0khE2niWUQK+7XYOiN3gjogw7dz
         ZqGulrirhGzxBz0CQlqJxmZwkByQA6cXkrLk0XIeDaHagETSlIr1pdnnB+NVqFvsSzEM
         eT0Ys/j+GhRNg+BhXgP98vSFg4YRW9vngwoIH0TUu3XsOQOud4X+T4DWbEdgxp7iCSaZ
         HoUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795993581; x=1796598381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vCSuUob2CmrulIg2RJ/lSsNcM4UPBQNq7Qom6HmGy38=;
        b=OTcZ2dilOsEDzLBu6N2tGyzcvuVg8em+eC48NY96QPVHNGPsmmTj/KsF3GCKs0j8rM
         AhisTPaOItWlTjM6Xt6XVdDi/GJbL6c2O8jETyhLkyBp5MFjQdfJKJyvDrdXhvg9kSpm
         w+0yewYIUL2LpT3wtmqVzFJMsOn47fWbZjUH05rh5EI1qnHEhFDgkXsK/yxPIE+mSHEf
         OoL8SFZO2GwJkgwV3RdE0/e3uW/r2lNy08GwlVCEhNISafLFqLxaU59jThEmfVJ3kaMn
         AMx/QdqRZcSZ0xuEZRT5tCToedMOsky8l+PWd0iJK30dYWEWZWUEAAU6FI7XvcEuzfK3
         EYEA==
X-Forwarded-Encrypted: i=1; AL+hErGiij7LhZXi6DGrx267iIZtDM1vDdxy9iFDSj9Z7punr7aH1ZYygukLnp9hpVlWWfPUABD0BAg=@vger.kernel.org
X-Gm-Message-State: APuU4Z81OKaU3+yRI3cXk4d9ouexvKZN0qI6ihPvOhBUf2uBUvMwPLlP
	U69AqbEtOwK1kmPGat62yHV6Gwnb3znZsAZKs0jlO2RTOE2sn6sL0ATb
X-Gm-Gg: AZFdTZcvMtJ760yLB2/AjHYSgoTuiI1YpgxbLA18aAz4fPKCNrn79NndEVk9TNejQad
	tQ/h6pvtLxe+6Fj9dOsZPuj55KnFqs1KKxWJScwlmlcGykEtzLNMCoL4jj/eL58KB5xinC6vKSA
	Mi4U98J6cV5GZ0RfmFjOOb1cVOzIbmBVP44YzFHHhvwTG5jO2Kk/pDg00zTfgN/XSXwXv8IL+o3
	p/qwrYHm+FFTE+Tr1sh+q70dbEbm8jha0R/fcecvUvK/34sO3rGlBs5pbfk0mSmFG6K9AuqtWAO
	Se6Y3+K06XIiF8u++p28A4/moYcn/dwCBjZqdFelVFbibc92IyMcHxfHOP6vPv9DDFsZWbvjigp
	shjbqHRj2uYF/Ws+N91sgHgF4xrqHwquLdGlVIwwG/k76aEwaZLP46ZlRq/lgJCPod6y1NP0Hvm
	xHoEaRkJmxR519qfohesQj+l86yut/786Mox8lAWgCMZtdzzuALui0hMCMky8XkyX0oPvOG2W8x
	zu/Qut7k54pjLQGZfnK5lLkeStHVISZcUFZgi8WP4VyTbj1xY5wlG1RRtmD4+VqaNnHi9jTj/aS
	Q38SCqsE2ilxnQIhaWsagr2s9/yFb7bGE4c2tl1wH3VbetItDQli0eOaYldcSIfdYN5emuYUVrm
	P5/+J6xdypEkAoHQaNA==
X-Received: by 2002:a05:6000:2401:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4b42ce46e8amr44931257f8f.48.1795993580865;
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm58448894f8f.56.2026.11.29.15.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:06:20 -0800 (PST)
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
Subject: [PATCH net-next v23 01/15] net: phylink: make PCS phylink instance access RCU protected
Date: Mon, 30 Nov 2026 00:05:31 +0100
Message-ID: <20261129230558.612526-2-ansuelsmth@gmail.com>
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
unconditionally synchronize RCU to wait for any in-flight
phylink_pcs_change() calls, even if phylink_major_config() already cleared
the association.

Fixes: 24699cc1ff3e ("net: phylink: add support for PCS link change notifications")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 22 +++++++++++++++++++---
 include/linux/phylink.h   |  2 +-
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d1f1142a98a4..d736604b86f4 100644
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
@@ -1295,10 +1296,10 @@ static void phylink_major_config(struct phylink *pl, bool restart,
 		phylink_pcs_disable(pl->pcs);
 
 		if (pl->pcs)
-			pl->pcs->phylink = NULL;
+			rcu_assign_pointer(pl->pcs->phylink, NULL);
 
 		if (pcs)
-			pcs->phylink = pl;
+			rcu_assign_pointer(pcs->phylink, pl);
 
 		pl->pcs = pcs;
 	}
@@ -2157,6 +2158,16 @@ void phylink_destroy(struct phylink *pl)
 	if (pl->link_gpio)
 		gpiod_put(pl->link_gpio);
 
+	if (pl->pcs)
+		rcu_assign_pointer(pl->pcs->phylink, NULL);
+
+	/*
+	 * Unconditionally wait for readers that may have obtained this
+	 * phylink through a PCS while phylink_major_config() was clearing
+	 * the association.
+	 */
+	synchronize_rcu();
+
 	cancel_work_sync(&pl->resolve);
 	kfree(pl);
 }
@@ -2621,10 +2632,15 @@ EXPORT_SYMBOL_GPL(phylink_mac_change);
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

