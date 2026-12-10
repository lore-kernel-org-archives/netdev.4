Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911503;
	b=wOL9xNzRzh9o3coYiveh8ts/NZCwYEch1Ls2qc8ldepqMjFvakwOMggV9+Mnvqk2F9eS
	 kZ3FE9L2G5ogen+//ZX304b5nlEl+afpFfPFyfKa6hsj55A2W9yZ3j+BAJAz/CdOS3ykZ
	 8BeophfHVT9w5skWcXvdCzv1kYwStZ9c4lmWgaQq/ncOyQ+4WSEaTGzETLd0fL2r6d8h5
	 Iv+74c/Se+OFyBao0jUOQu0CWhG0NR+2ESpAAApU/mLM7OPTGs3x4n27CaU1nR8s6VeXi
	 +wotvN/TaMvWYbMn5a4hrAYNFRKewh67WBsPe6p+FMS7/+J48mralk0HjK+/1aYzm9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
	b=c3YT2ZyZ0IWww7Ykq8m1IYgupirw5i8tfl3bhde9RQCwQjzJ/lx+eSzJLm2CMrUd8ZlA
	 y3yKoTR68/WOmGR1iljpPMLMaequh2zRuGptfv+SQqLI1pHwzyfOI1ZOByyYLAsVQJLb7
	 PfCzc9w9xvfav+MYsVKFdl1UQUfpGlieK5gcQimt9qMcvBd6RsPuGEgiLOymUMq30C3iG
	 kbZp1djLVQPWoIy1mQ+ou7W6xfGuLoyFcyPk0extdthmsQCEOxIFVpXpZrEojOIShKByw
	 3wxJ/h7gUHkz9MDziNfwjx8NKohDRzNpviJ+Nv9HuYh3xI1TZZ/KmZ4NbWOiBsE1hXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3BD606C295
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B3BD606C295
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HvRO0+sh
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so4281785e9.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 06:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911501; x=1797516301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=HvRO0+shoOw3V/9Zx7i5TJnC6ZQ917B9M9jEcJLD6H6IDI0iyL6HQ9KYNujvR39S0m
         XbtXrJREeaEc1eR7pYLMMCdk09OKYYd0L9QEiFEWPsEbyxa16qvCq3cik3MKjYyrHMI5
         na9JuEI7Ei13uRAcLorefPp5yfD5WuhEj7TPXCH/HZ32REIKBWhHFiq0Yf+EnsHKzLQd
         8CULKBZ8iL4zSGerPDbEjqyCGI0GdYh59IGAbuy/bisZ0CLQn3dQNcNZO4SSasjByGrc
         DpEju4Rl2Iv124573XUtVL/Y4AhSTcQ9cibBmaUnsnjZrp+lQZAVJiJbflonzbx0LLiv
         CvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911501; x=1797516301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKCNdLPzZ/Z3VUUo4I17NBDOFlu4n6IYw0yZYH3XEUU=;
        b=oXAiROGwJsdKgC9mS27xKv26vGwo5KF00yKnD04OUoiWR6UWGh4KbS0AC0E12G05F2
         lUg6zdQ1VY1L/83oWwl9l5/nV1lHO5C4JO7qoJzYG8fD0yUwZRhRX3vjl1H3X7Fq/IbE
         Jc/YKN5CRVinpURAwTP/ktmyroxR1KE5leEWfGvnbaguA5z3kdfPf603eVCIj3UGDtY/
         4zz/fAga8dyKuErU1Y3Bi3SC1v8mW2WiLQeUQ5zXqnQlfVIneE6V+SCnmksnrK/pyh9R
         PnqDuQIyDDlZsZNMDMIm+UJZbzz54HzWp5TgBQpmYuGygXGpJ46jcdhXzhsSBgJTwy7B
         RHzw==
X-Gm-Message-State: APuU4Z8YSUnBVg4JgQSrUUSwb6zElxB/LwQpMBHn9smr5EgBz/WeLJJp
	bRgxl9hlKqlOtU6bbFcs16VQ1Ds2Wz11OOmJW7xjOv6LncAkxxRzG4QB
X-Gm-Gg: AZFdTZcjxBe+5U3fCuja4l2Z5cSEOFFUC2Cw5xH67cWOi86xYELbFS5MsuD/B+sFvYC
	YLYeO/35jj3pDsVRdpVSqxZ0q48v1Qgehn/i8TO7HSWH1ILbBQPJCqddm3OY4jMkq2wHYDz/eZl
	L7Iqd8MZ0BFMAtnzC7jds+rHNgD16+P0uwB5PBTOE4UMZHHVWaTYwrd69FUC97f2aO0oiLJBGjP
	PIggmtEsB1pD/LvudJLEDoQsij2i8LsfyQDwVgaswj0ShLsIH1Si1ZCyAjLt+/Jc38yIaMG2FHO
	IjaiRZZEc/AwEVZ3Hca/mgXvJN08+KczUJuQwPoaUG+CYNO+uBRXnG2fKrZHpyRCbYj4itaq+pa
	yxRw6drome1Bxylhv1JuWG7iJac0ChSEz1w8hx7pB6n39VhuWeWn0Hpo79ct/SqE2S0zE2sH28G
	gp+J3vLGagabC2stJVHm/QlnMT0wkgHieD69nPLO7iyI4o9asNrMQ+IzsR7mf2CDY02bBQzO1/q
	IRMVuoEmoFB8OjBqY5WaN8rwCGzASqdBNJNbZvliCzUf+akh/i+Hr8d6lT+GPQPOzRA4GnKYcmY
	0OxPfxVMnDLUmsXvV28qHk+q36+2RGrhexIuZcY38csBsQ91M7I1yFogluxNdmz2wFQPQPZpJfF
	SNvt7yZDNuB2PE8TnLYr1toKOYwLEFH/eiQ==
X-Received: by 2002:a05:600c:83c3:b0:4bc:22df:90b4 with SMTP id 5b1f17b1804b1-4bc22df928bmr24538095e9.20.1796911501358;
        Thu, 10 Dec 2026 06:05:01 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c75sm54045965e9.3.2026.12.10.06.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:05:00 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
Date: Thu, 10 Dec 2026 15:04:29 +0100
Subject: [PATCH net-next v26 12/15] net: phylink: add .pcs_link_down PCS OP
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-phylink-generic-pcs-v26-12-5d6de3c16e33@gmail.com>
References: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
In-Reply-To: <20261210-phylink-generic-pcs-v26-0-5d6de3c16e33@gmail.com>
To: Russell King <linux@armlinux.org.uk>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Christian Marangi <ansuelsmth@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3285; i=ansuelsmth@gmail.com;
 h=from:subject:message-id; bh=aQeZO4TWGLmraFx5Q2cjd99vVZoOzEiMTNsUI0vlsa4=;
 b=owEBbQGS/pANAwAKAawAHQmtv+rXAcsmYgBrGrFxmefNyzOP3fziI3+oBSoi8LzQz4iLYysSl
 m/IpjuOE8qJATMEAAEKAB0WIQRFut3qnX9bUYK8uLmsAB0Jrb/q1wUCaxqxcQAKCRCsAB0Jrb/q
 12d8B/9n0Ik6asbvbO4Q8N6R2Ip8qUwE3aI62v6XrENavgbkBq4lSxMrqMv9LshgWXLcF3sIT/W
 x6X90IhXonM1G2Jz5fVVQxXwmudcqFpzc/b/WweaMqqk6QWtrNM2JdXwWzYrYEzH+0xz/Ex4SDk
 Bn95OlZQqPTIYJUoOrJ6Py/Qgv/vDvYE48xOwf1irD5dLmIOy0pRu8S4gQIfK779+1F9Tw0kYtN
 C9j8Wdegvy6jkuTerFQGffZepjHhITFodT5tLEE9mSWJ1mGjy0zNNZI8l11D7AeWSsPos68tTrl
 JdjSmHb8d/8S5PUxsFMb6pLCVJ+nsl1h4xIeqJxGkBfkceBv
X-Developer-Key: i=ansuelsmth@gmail.com; a=openpgp;
 fpr=45BADDEA9D7F5B5182BCB8B9AC001D09ADBFEAD7

Permit for PCS driver to define specific operation to tear down the link
between the MAC and the PCS.

This might be needed for some PCS that reset counter or require special
reset to correctly work if the link needs to be restored later.

On phylink_link_down() call, the additional phylink_pcs_link_down() will
be called after .mac_link_down to tear down the link.

PCS driver will need to define .pcs_link_down to make use of this.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 drivers/net/phy/phylink.c |  9 +++++++++
 include/linux/phylink.h   | 12 ++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index 0991f0f718c7..d17e41b06b78 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -1396,6 +1396,12 @@ static void phylink_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		pcs->ops->pcs_link_up(pcs, neg_mode, interface, speed, duplex);
 }
 
+static void phylink_pcs_link_down(struct phylink_pcs *pcs)
+{
+	if (pcs && pcs->ops->pcs_link_down)
+		pcs->ops->pcs_link_down(pcs);
+}
+
 static void phylink_pcs_disable_eee(struct phylink_pcs *pcs)
 {
 	if (pcs && pcs->ops->pcs_disable_eee)
@@ -2052,6 +2058,9 @@ static void phylink_link_down(struct phylink *pl)
 
 	pl->mac_ops->mac_link_down(pl->config, pl->act_link_an_mode,
 				   pl->cur_interface);
+
+	phylink_pcs_link_down(pl->pcs);
+
 	phylink_info(pl, "Link is Down\n");
 }
 
diff --git a/include/linux/phylink.h b/include/linux/phylink.h
index adc2ad06f6a6..f765e56b6ee7 100644
--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -535,6 +535,7 @@ struct phylink_pcs {
  * @pcs_an_restart: restart 802.3z BaseX autonegotiation.
  * @pcs_link_up: program the PCS for the resolved link configuration
  *               (where necessary).
+ * @pcs_link_down: tear down link between MAC and PCS.
  * @pcs_disable_eee: optional notification to PCS that EEE has been disabled
  *		     at the MAC.
  * @pcs_enable_eee: optional notification to PCS that EEE will be enabled at
@@ -562,6 +563,7 @@ struct phylink_pcs_ops {
 	void (*pcs_an_restart)(struct phylink_pcs *pcs);
 	void (*pcs_link_up)(struct phylink_pcs *pcs, unsigned int neg_mode,
 			    phy_interface_t interface, int speed, int duplex);
+	void (*pcs_link_down)(struct phylink_pcs *pcs);
 	void (*pcs_disable_eee)(struct phylink_pcs *pcs);
 	void (*pcs_enable_eee)(struct phylink_pcs *pcs);
 	int (*pcs_pre_init)(struct phylink_pcs *pcs);
@@ -697,6 +699,16 @@ void pcs_an_restart(struct phylink_pcs *pcs);
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);
 
+/**
+ * pcs_link_down() - tear down link between MAC and PCS
+ * @pcs: a pointer to a &struct phylink_pcs.
+ *
+ * This call will be made just after mac_link_down() to inform the PCS the
+ * link has gone down. PCS should be configured to stop processing packets
+ * for transmission and reception.
+ */
+void pcs_link_down(struct phylink_pcs *pcs);
+
 /**
  * pcs_disable_eee() - Disable EEE at the PCS
  * @pcs: a pointer to a &struct phylink_pcs

-- 
2.55.0

