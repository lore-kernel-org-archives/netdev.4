Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732239;
	b=b4zHbPDoa3ZYYJ5heCqDq9Cx453D6m0F438x8KLfzksxn9kjh3TZA37SkVmvYs5YxpUa
	 qXVlAk/kOi4BT2pSaciW5PuUabk+CnF2EzK8TzyWjncJ7D805A92cdTJ2HFxG2WERkw5p
	 HSUVZKp/Ekzr3wnpYSDcAcSOaqnAfJ8ZBngL2aibVlpvsTmjBM02uiYkzvKLJTM873+k3
	 yGqpW+a2p3DMRvnUU2yQP7ShK5ZwnHj1d2NHocOA2yaFPepRzkNorw9PQbQvJhHNBWqja
	 9dudhUvIupRnD0sDW4wh7Pocc3HnahGW2+Nicb9jMob5pjBHrzmnCmVKffWMR0UgaZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2I8q/RwxPwLiL+lEuaeRCn8PhrO71cjBcjD+oTdM5c=;
	b=428EoKRN+WuxDnHh0YFIh2nfiwfDahp4pImkz9oi+p+BhSKyaxHE0O5P83QLL86RpPT/
	 4/I4mh0rAcSRDqh2R9I33xubTpOOy4bnrn8TX9uX/tkzX205biPq78BB/Tvl7FhS5UQrU
	 c9+5ZP/ENj+vG0USoyXC0T5RWZWe7doMFwVxXor4Ad9SVbfAl54e4CJ/06OdwUb8YaupI
	 t6RYFy5CsCBuRxRR35AXoR5SHIrEH/6CR/yhEUTxelhk6lqo4dqusGv/jWUsfoFqsj5pt
	 rdU7GCivuvDEG7oqe11S8t0bM3w0o3GBnYyBwVtdEx+tjeYMilUpIWiAGsvQyolUsFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzeTAEnq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A56606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 12:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzeTAEnq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so33442465e9.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 04:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732237; x=1797337037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2I8q/RwxPwLiL+lEuaeRCn8PhrO71cjBcjD+oTdM5c=;
        b=qzeTAEnqlLiVDWb94HNEMHluiDXxgVLSghiJStwm8i3REgQvNT9Y4NAfGegdMkRxdt
         xB63/FAQL0pIQloFA76h4gv/T9a8KPr1hpsSzDsDmRjWBawRIFP1P8fL9b7KyZjJfsFP
         +hnM5wewCDsmP3dPUWH8Yz4N7UQtIatbTruyVbiVdX4d3Yvkr4fwf/I400C8RFmNH9xh
         mUsRF4O6LsXe1U6Wxo8F1TXus2zFjyc5P1xQp0fRxV/3JsvDB1lFawsuGxlAWrXbNVLB
         26y/f25wbCirLFSzva8v9NNjYWDGXvY1OG1mOelXUT7REWVyKbC3n7GBdyrNxNK1q6XY
         rpNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732237; x=1797337037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2I8q/RwxPwLiL+lEuaeRCn8PhrO71cjBcjD+oTdM5c=;
        b=qaYJL9d97csgKrL72SyliXy1TW8ot5DVUlXnalsGbl6UVgrAVd9P9OT4Za9uzXle0G
         kc6AYG7HlqT9X5t7Lq76lJesXEFNa+2ku5JVnVG3T4Qgx5a2BZRcrWrWpbJbs1QghXxN
         PVd13GTJQnlNXu+tRoV5wCiGHr9KRGoSolakUOzjZ+7qpxH91ewd+xxFMVKV4y8wuatm
         blTynaQGSkC4OakHwwIXa9j1A8obbSEygdx42f8MrjTWhvC3wSvioyESRfCFlMmWsDKL
         0ztwr+LjjM5lSghe1Frr7PGf6ewDjJU1RmTYyJn/l9osUFnLu6ZxIPnP/z/wEVNMCGex
         Zodg==
X-Forwarded-Encrypted: i=1; AL+hErGFkog+5szO70sZeKGOpRwzy9dOlOp7Csn9NUIq+JgTRxmvMBWzAwdnWrL4FpY/RvZQ3Yb7v2Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+moDLCTWvMuq7yWhqfel2CNeY/gW9K1IuKuY8FqHT/pWnXKsXf
	WuykrAyemlDVDqX8TVufqK7l4Lm+CR1zD5ghLNs/WCbgzSoj1LHmQz67uHTRQysc
X-Gm-Gg: AZFdTZfvpAfhoJPnCKdBJtbhtdBnhVxqLfOZR2SL/xWXJ8+sSuLfuTfjPC7RAnvbbzP
	GGwx2HIY0IZpb0he+QdJUCCs1wRDx+b8mN72NExX8PaINBg4lg5gQ2KinV7huJnTKAAnbFZRhMN
	oaZIX4e127mZRa/TPRfZDxBZwaRkwuUC3YmOAV00ywZoEnaU29dR6Rsq64ogM7YRczsHOZkosBl
	NUaJzUB5I77KJZK+WKDl4OpWPLYGTJ67LF6bgdxyfzLvJtY067uyjpZFIzO0H0+OM+HxbHcyq3a
	Qxet3PRChA9XZcQniZ4HLvQHdiRaioOChAgI74t6NE+Vs3IC7g9vnIiMWXRHdLkTK8enWs102zG
	D4jKk7l/etSOW11gTYtocBdQS6+8V3dHc5dNoHPti6OfnTV2AdiHoXTx37a8AEyytchA4Mzf0HT
	TspAte+E3nSADG0JtjvAsfhbLpV2xRQBSCpvEYn81u8cqhtGj5WoaFIbO/mgtxu8wuc76TOIthK
	0wmztNid52if3kr1RBQ9ZEbOpjj8GbtqaB339PCd9xaCCkGb7uuJmW4CWYS+gh0PtCR3UJ2nbqJ
	QkVt8zDHn8VMRG3x/sDxCdGARuy3q/mLntR94XYS0bcPN6z5GUO2N9Eg81v5STH2+HQqczqWB2h
	TBIKQsqRt72XsIBqzqg==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr274907295e9.35.1796732237055;
        Tue, 08 Dec 2026 04:17:17 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm69720815e9.14.2026.12.08.04.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:17:16 -0800 (PST)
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
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net] net: phylink: prevent PCS polling from restarting during stop
Date: Tue,  8 Dec 2026 13:16:55 +0100
Message-ID: <20261208121657.154180-1-ansuelsmth@gmail.com>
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

Link replay can leave force_major_config set when another disable bit
prevents resolve from being queued.

If phylink_stop() runs before resolve consumes the force_major_config
flag, a resolve pass during stop can re-arm link_poll for a polling PCS
after the timer has been deleted. The timer can then outlive the phylink
instance.

Clear the pending force flag under state_mutex to synchronize with any
major configuration already in progress. Delete link_poll after
disabling resolve so the worker cannot re-arm it after deletion.

Fixes: 96969b132bf1 ("net: phylink: introduce helpers for replaying link callbacks")
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/phy/phylink.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index d1f1142a98a4..4e2bd0598bd5 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -2723,13 +2723,18 @@ void phylink_stop(struct phylink *pl)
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
 
 	pl->pcs_state = PCS_STATE_DOWN;
 
-- 
2.55.0

