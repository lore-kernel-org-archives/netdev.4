Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852166;
	b=pmrlo9srPKX1VaVOmuCl0qRAx0T5s+jhexv0K/tX8zWj8jgz9uFouRpby8sqSdg9q7OU
	 QnXqWR4yP/lt4wd5QJFwRBrIoA2RrRern4bssQDqzLicXeU0PAFrAUTuN4f3n1XsGSn+B
	 i+YfcB3LmJ41BG2q7c4WrR+25K/WZhbxhjyCjLuQ80YF+wcOo7d6sVKLp4R2GcWpKGgNt
	 JlWkgTbXkzlvvJQZ11VXe097R0Y7Y7rY+uDYKc4J9CY/Pd9Kckj375PBTcdblkbcwwHVY
	 EjVDkLmaLzoDF4Vt69alF4KCSpSMIfPlWj7gNXUMkH/hHR9oLA9H+o8lgn///Jv7GFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/apyRcm/L4TmgVNwqOVzGSI0Bo5KjEbieaO5T7yIsn4=;
	b=UpQvxZYvnDdJbVBVjUNr4bWvFgJTTv9krqjnDb+1dZT4AIRSV5RxUo4cgvbNCvuN9Kq4
	 4tdfoHazrr5huCAnjSsc6EgQlM9fBripH1Gti1udpTJMyxLNuAApcYMkyz96jiszRVN1k
	 qyq9nXEVA6bMXhINdxZbdZ4/hr3lbAI7qV0+OmUnNfmY79Lc/at0z3guKlShEvEngTFbR
	 zsODcLzAzAKdWmOw3GtaA/9OkZaT+44kMgV1eh37GoGzXeurZAbtkVhhZ/SihQ+FVDXrt
	 q91Y2uN6pGiDIZAvE8jPGfCFm5z8Yx0KoGGsglGvLjRrY8hq12P91ezeQrA0Udh4eJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVcJyMoG;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B59F606A323
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B59F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVcJyMoG
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559e9bf774so128484266b.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:36:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852165; x=1797456965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/apyRcm/L4TmgVNwqOVzGSI0Bo5KjEbieaO5T7yIsn4=;
        b=EVcJyMoGTZ5xNnSBfRfaoR1Fw3LVM5wiUghir9YegJTDgbz1YXx98GwEpenpxVowk6
         kJXjgmDCahDTUQeNGBssRCRiG0cGVgI7OmcXZq7KR8bkfQV8yj1jMD5fVDgQc/R04HUS
         F3jEn+BwCOrmLwUBp4UMOS3hr2fFtyLwOAeHa8CpUTlZ1rFAMPBrTcY7CzX5aHZjJW1/
         8pCA6+VDvPl86NgyslPSttWVjlcutdODX5GMR76I14LMo2znIa7kILAuD3hmVWeZKCJr
         3LC2J4Fx9ULVaGRh62cUMpJqO7NquOQOLYHEWDbmnKIjPxXAhuiGFd09hkm6kNz/nvc1
         gEWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852165; x=1797456965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/apyRcm/L4TmgVNwqOVzGSI0Bo5KjEbieaO5T7yIsn4=;
        b=2RBkDgAEs5Ht+9oIRtCStCQgx6GZkiiy07BB+WzMoI9Js+Wr0tp1mL8T8dwUsSxwx9
         3Q0dpFAnfTgvXgdVPDtfL3XILRkwVvlCi4dlmF4ThFjF2G352prbP3x7XEi1jcDgfGUD
         NyLopjf2kMP5zXizvZkNkxsPi4aPQ8LVtzvV25drZ6txtcpv19V1vHLv98vzsjUAsrXH
         qFRoExKv0Oe9SrYaE+ipdTAkGpiud8FF9m3wOyZHyTalcBZa83vv7XGXbMTi8x6Da1wo
         JjNPEjdVbQj8i9FMAAsjvGc1i3UiMsK7fgcgzrOPS6EHrudrRHZlL2cBY2yMSwRhbMZY
         P3HQ==
X-Gm-Message-State: AB4q+uFXpINftG2u2/dR2D1oPUZNDzgqQzCOhVF74746ZVZfqtR0AvON
	7fz66cqTKn7oAOA1+mQyeXKlQpNRZISAnGd3ZFRn+r0cYaKIUlY1O1zEVLq9TzWp
X-Gm-Gg: AZFdTZcONDwvRE0M5cW61+NMJfiFXqnoswomJUEq3frFVUaV88Ra6mWjhcwGMqBxsJF
	qk6mxH5dNFqWrEc7QDBw+huruDfGY4CnzBSJJJjVqEVWRlT4V3sfWSDFr2xgG2oEBGvOqucZ/VL
	EUlhYZhK6H9QLmJIUmMS9Kh+w/Ut7PqIMd1N1B0ttAfBFLviMp5LZcjq9hsHqYQu8TZkzvIshiG
	y++46alWOy/LyDf03FuYJlW2Lt4Bh9mmuP/Z7MUsFqHrWRJeXXyus5pwF0+hCzqZQAwyKBJjbci
	mWxPd9m77Ap8qdnZNJGwsYo9bVWeY9Q4IskIO8ovXafscFTWC9xioA75k+P/MlR6KcZ9BQX+AP9
	QH7xpwV3vmvoVluOCuLQ2Zyzk2hrW+CnYjz+VZp4EN2DBaavmB7/hKPH2irM7TJ4TIsU0h10MmM
	2+UhNRjQIKmh0e1YYlICZoDO7lccVU8T3VdRUq9qy5Yj+QSB4tgxfAkOFyOjhZ4/H1A+GIxoLyI
	PX1c0MHw0+BQUxzku6vXa+1Q9OtaXByfyQRJUG9qek8CRWvawscYobn6Ig2CpaTqowvpJNsC7Wu
	Ha4FsyaQEEOnLoncwufrkVgklJc=
X-Received: by 2002:a17:907:3f96:b0:c55:416a:a906 with SMTP id a640c23a62f3a-c5596137ca9mr330691766b.18.1796852164962;
        Wed, 09 Dec 2026 13:36:04 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c73956sm116058066b.65.2026.12.09.13.36.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:36:04 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v2 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Wed,  9 Dec 2026 22:35:38 +0100
Message-ID: <20261209213540.409737-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209213540.409737-1-wafgo01@gmail.com>
References: <20261209213540.409737-1-wafgo01@gmail.com>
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

The reset GPIO is only known on BCM47xx, from NVRAM. Read it from
"reset-gpios" on all other platforms.

Use logical values for reset, so DT can give the polarity. The
BCM47xx GPIO is marked active low to keep its behaviour. Use the
cansleep variant, the GPIO can be on an expander. Errors from the
GPIO lookup are returned now, so -EPROBE_DEFER works. On BCM47xx a
missing GPIO now gives NULL instead of -EINVAL, so boards without a
reset GPIO still probe.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 19 +++++++++----------
 drivers/net/dsa/b53/b53_priv.h   | 10 +++++++---
 2 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..4ba1b0dab1d1 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,16 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (!gpio)
 		return;
 
-	/* Reset sequence: RESET low(50ms)->high(20ms)
-	 */
-	gpiod_set_value(gpio, 0);
-	mdelay(50);
+	/* Reset sequence: assert (50ms) -> deassert (20ms) */
+	gpiod_set_value_cansleep(gpio, 1);
+	msleep(50);
 
-	gpiod_set_value(gpio, 1);
-	mdelay(20);
+	gpiod_set_value_cansleep(gpio, 0);
+	msleep(20);
 
 	dev->current_page = 0xff;
 }
@@ -3363,9 +3362,9 @@ static int b53_switch_init(struct b53_device *dev)
 		return -ENOMEM;
 
 	dev->reset_gpio = b53_switch_get_reset_gpio(dev);
-
-	if (PTR_ERR(dev->reset_gpio) == -EPROBE_DEFER)
-		return -EPROBE_DEFER;
+	if (IS_ERR(dev->reset_gpio))
+		return dev_err_probe(dev->dev, PTR_ERR(dev->reset_gpio),
+				     "failed to get reset GPIO\n");
 
 	return 0;
 }
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..1e5caa6422a2 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -488,19 +489,22 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
 	}
 
 	if (!gpio_is_valid(gpio))
-		return ERR_PTR(-EINVAL);
+		return NULL;
 
 	ret = devm_gpio_request_one(dev->dev, gpio,
 				    GPIOF_OUT_INIT_HIGH, "robo_reset");
 	if (ret)
 		return ERR_PTR(ret);
 
-	return gpio_to_desc(gpio);
+	desc = gpio_to_desc(gpio);
+	gpiod_toggle_active_low(desc);
+
+	return desc;
 }
 #else
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
-	return ERR_PTR(-ENODEV);
+	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);
 }
 #endif
 
-- 
2.56.1

