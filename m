Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099181;
	b=NVKothNPr2UXUCe3mP2xkLcYe/stCF2RLB8Pws39DDLQQwcGrtM0+II6o/4rfzu4tgaQ
	 uc0Y9gj6dyKMsGYgJRotkW4sGb/wW61BwTd8P/nWVZrD2BIWFyPV4JQxzvsNK2a/5STd4
	 hk25AFGko1mSECzFczI7LmhiyADSwTN0gt3pDQI2XWJ3UogDZrN4o5JXOz2wxno/+N8Pm
	 agouE885lFi8JhZLHKW2G3p37NiVrSiAIvAdDWvd1sYw6bjNP9bAX1T6B7AAMlkWWvlwH
	 vvtNx/lc0l5vGR2AIZPig49o/XIm9yX0OmYQbqlnIy3C+ivJHtwSRQgINR57jD8tfeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ND2ao/LZIbcSwLzFJ67k2lUVWV81h2ZORt/ZhRiTerI=;
	b=v1cp+O45bHVmDGMiHQsCtoqEeMgq9qAK8ZW7tR8WGFfMls52DeStUA8kV2SLDD55k6hK
	 LcXF2ym17EKT7ZGxmuOobxj9NpYpbYAEv0tYVNJLVy4lTm5vwh6NB1Y+gQ2BH0xpVjKsB
	 A1WL7msCB8hb7sKUOGqYf4VT3p02p5W/mehEsHYNPgxFEOzEs08ALJ7ASBU3JZRGZRXh6
	 hqcMMyPhiIcHRTzbc3nXBhi3VCet448zlbBLaEb3O1joUWCwiVIDE0tLNEAEJIssnrHTW
	 Lp2NPXkoeL3r5kKEDlvfH0qdL5fZSuVxwA3ggRNHr0BqsiA2Wu/bfgy2fDTK55cX+Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m51AFd/x";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AA9606A32E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AA9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m51AFd/x
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso15596745e9.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 10:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099179; x=1797703979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ND2ao/LZIbcSwLzFJ67k2lUVWV81h2ZORt/ZhRiTerI=;
        b=m51AFd/xSIPJJjH9A3RPFasw6WPUWnOw7L0IC/RfK+Io0pb7kdgGVIg5rzX4Pf3tA6
         GDYtFr+3RildRWERNCINqZL2Rm/H5DDXTatrmxykPH7yM1/JGRcoK2xIaV2Iadbt3pPt
         a+8vndq/uHOEHDIxfW95hCbCgLYiN7CEEsKy/oGtkPWPixny0eos4RE97LswbeWq/VWF
         4JRCvKqHSkthWThvY1beGlHIydPM8LXrRq8TD+TaAVPkZJWKDJuZVCB63re8T7FzO3sh
         4NgvesBxoZL6+/i4Sc380lH6iNS9xnuy8d8NGrsYu63v6pdlWK/bYjWI+j84YiB1RP6y
         g+ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099179; x=1797703979;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ND2ao/LZIbcSwLzFJ67k2lUVWV81h2ZORt/ZhRiTerI=;
        b=Zan9rGvhLjeGtJY0i+Z/x6dNHfyjgtg1TmbAgIu0nXJ1SDiEJha213203OoeseXHFe
         x74LimUv+CgagspnYiKS5wndgd7eSDVhTKhdBEF5ws/VEIwiFk85ylIBX6KjUwBPoNAp
         GCc2Wrf75xdemA55SeLWelj2Yy59ydKEwWYmVx4veQJEiqGxwBvqJhRnJgJDxaO45Lh9
         pFGBCGY9DGX8DoGwFXVJkjxPaWzqoy0DHw3qPL/AXh4QuhU7JJmu4wulKqg1IpUP0mTC
         aROHiViorFQO4tUrWeTbhIXU0WuqTC5a4QfQ8Xn6jFxqQhv8ta8ZZVlq29yNeW2/yJAX
         hm3A==
X-Forwarded-Encrypted: i=1; AL+hErE+0ifHDL2nK7qcdVkaXusnmG+rMMBHgNbxi+XLm11Krk9HX8upTytPbC4t+R90cogfzImDRMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LoagRhzJC5VWZ4ZA6tImwOapEoP9JCKBaeTG0EBp4pTttZpPk
	0aQWTg8hI+o/rLNh4UxDSPma9WxeOtsResTauXVfONZJs9WBZsXIOhPA
X-Gm-Gg: AZFdTZdTQav484P0vR++VBSl50HfT1NmjLdlR2gWHKErD54Mm5fU/ltltUNgFUT9yLn
	hdWs2w0J0OKe4434Le57y7evHcFELX2gZcF7yY2Q75HxnP4/ovMa5MpFqNoefoSwwhgWhavA0u+
	QWjwUm8k/dTOXZ8nF7qdpO4ZTywdWKla8vllUcWCl/qyfk05pXAMT61KayfnMzeQzxeTNjZPoSX
	bjTsD5dOlOrLDjC+HuyT+kQbxkLbeTFT6BCu8B66ss52hn9cPsTI6tclF5bM0ZOlosvb1e5oDeN
	zADb9G8QCxYpPfKumGDg33lSwi8YhasRX0ETgsVB1ctp10Qhxu3b7Aa30gS4KwTR9qCV9usQxfF
	/k8QFNx7Vu+VQhq41KsRwIbZqVpLGNgqd0lUeApx+W+iUyO535yTaknartXOPi0nRcRlSNaFyL0
	u8VwIzGY/O+uscgmwbgUDcOdj6YaZzZ2iq/RLNeFt6VwYFqtVmoevsTrAZ39jKOuTCwlqZ+Q/UH
	nzA/ziKPiggLlpiHPze2wq3n29BAYy2SQPk2zJeNpsVtWYjI988kpXC7aF0nRHFnVZPncNjflXk
	IE+ti5rbrK+Nk8oG8hR3x6aIyGCMH2/nbMzH+IiqqzyC4akK4gufchJsK8EEu6PGj4kv7es962X
	biNIu9xlK+972POi+w3AriHZKrQcly3OM6/ginRjhPtQ4bj+zp6ND3dg=
X-Received: by 2002:a05:600d:82c7:b0:4bc:8888:bef1 with SMTP id 5b1f17b1804b1-4bc88d50af8mr651445e9.17.1797099179148;
        Sat, 12 Dec 2026 10:12:59 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e341e7a178sm13921394f8f.22.2026.12.12.10.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:58 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
	netdev@vger.kernel.org
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: [PATCH net 1/2] net: phylink: prevent PCS polling from restarting during stop
Date: Sat, 12 Dec 2026 19:12:38 +0100
Message-ID: <20261212181250.1371335-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212181250.1371335-1-ansuelsmth@gmail.com>
References: <20261212181250.1371335-1-ansuelsmth@gmail.com>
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

Link replay can leave force_major_config set when another disable bit
prevents resolve from being queued.

If phylink_stop() runs before resolve consumes the force_major_config
flag, a resolve pass during stop can re-arm link_poll for a polling PCS
after the timer has been deleted. The timer can then outlive the phylink
instance.

Clear the pending force flag under state_mutex to synchronize with any
major configuration already in progress. Delete link_poll after
disabling resolve so the worker cannot re-arm it after deletion and
flush resolve again to complete any work queued by a timer callback racing
with resolve disablement.

Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e885da1c2831..de47facca843 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2703,13 +2703,19 @@ void phylink_stop(struct phylink *pl)
 		sfp_upstream_stop(pl->sfp_bus);
 	if (pl->phydev)
 		phy_stop(pl->phydev);
-	timer_delete_sync(&pl->link_poll);
 	if (pl->link_irq) {
 		free_irq(pl->link_irq, pl);
 		pl->link_irq = 0;
 	}
 
+	/* Synchronize with any major config already in progress */
+	mutex_lock(&pl->state_mutex);
+	pl->force_major_config = false;
+	mutex_unlock(&pl->state_mutex);
+
 	phylink_run_resolve_and_disable(pl, PHYLINK_DISABLE_STOPPED);
+	timer_delete_sync(&pl->link_poll);
+	flush_work(&pl->resolve);
 
 	pl->pcs_state = PCS_STATE_DOWN;
 
-- 
2.55.0

