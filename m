Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681647;
	b=Y2MAR9xXAtGJWZ6jVaNA7FY5pUZPCzltP8Sn0qWMRH4a75l9mvsIaGin4emlnPOQwkuy
	 NAmu646eSlEajoGk4l/AAqqc0Re/MXphTF2/v74jDOZ4nDVMoOr52sCOmajbQoee/863P
	 +eKkowe6T0rMzQwigCBb1Jk9PiVTNTcKCF9QeAzyLdzKP269Rqfeoa8eQqHe5WrV71EUQ
	 3Cvo/q41rw5Rc6rzry6+NJQfmLu3cHlOpMmCzgVh07QfM6eOtnx65F6esOW6KN0hFgb9W
	 IUZlNe/ZEMXT/OSXpd2Ekz0bRdc3RKDugOizkNOo6Nr4YGs/mei4icrVVdFSDoTvVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
	b=vdh1UAz5vGMalzw+Q6CwdVkI0zdcHsG4zQVV3QgVJm7b2tdY35utkx4TyA9l2fj/CW04
	 WJOONjIWw5wIYDGjfhtLOzUKIUjYL1WMBCVShBcLIB7BOy43bMwbBh6SaHyOZFdcPuvG1
	 Rze9Lr/ZdgDzP4Lx8HxmFwdLug+NkZ6g/jARa42pU2kKldqsHuUnWS//Lr7a71f5EZBJl
	 Id324KEb20IhzGyDyAed/1PZObaGhHlYingoK3JS1ZtqgcbKukgfRZh45CE/b3lxnxU6G
	 g/CzqILjt7zUZQ5bnrueN3QsnJOpqRpqbr9euIqW5djgP0Z15cix6RdJSLMwCzUmb6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5ZCaEnd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADE2606A6AE
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADE2606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5ZCaEnd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so3174482f8f.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681646; x=1797286446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
        b=Y5ZCaEnd2VyTRjSbIqSZIiD9KojUG5+opSLxEkNWUsLcYY7V1tI8WbKg0JtFESN2ot
         +zvO8HSa9DW6DqNiYLrhqThkQdAedhuYRpi+BUvGWXyeVyheiU0gP59loiRHCYY8hlXE
         CsdA/eQVuSC98XtqrAe0NF9cs+2Z51A96DB+mf32PRdgOGKc37bGi0aDRXCNWjaS1YjQ
         gsY5PuRHkAckP0SlcDS45xVkkNdI5Ksowk4ChLqy5yj3cKcHNexYDfegaNvw1Yq8hQZa
         BQB+sz5ZJfoPlgA6CaIuGD/BOajSHZZtULAySlaxcI/k3pvLgAxtk4hDQxHyqZVleErN
         N9bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681646; x=1797286446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcDr4gl9iiYpr4e6dxgJcYlLHGP+/c6k+djuORX3VG0=;
        b=ki/09OQd1DU5HfbczRVUMqEhqYa7dqvxxBcP9yBE0k2ibgVNEr1oqVR2n0HrFMQD5+
         SCK8Vq1VxAYrw7pioJ34VQIf+NkBJ6syxRWPqQwYb5l8aTm8qj3Rqdo6C1ZnHMDEl6dA
         uK1cO6x0ziftL6wBJc7Bjxh5NWhRvbjAo7jZvNelg5eMxcXJhNzT+toL5W5NLMZ6o9XS
         yzzUaF1w4HEN1/8mKyg7IAwgULOuqfDnW5GSUKdRSgr77VjHU6JD5h9MF8Iz9m4rCOBN
         SDRMDkSTWW1Bxa9OkX29UZoEdiYCC5XU6iw8hlyINFaI9UrYY0N055oYKYmxhZEbthXd
         iz/w==
X-Gm-Message-State: APuU4Z+7Z6l9fefayJ42XjGAj8rHrMDKy4kxu+1VsGXF74tqbNVdh4Pt
	WVt4an86oIAc/mPwE65LDkIFcCa1sQwtJIqdIHW3Cy0Qp/XH6Kdwvdw9DTkECoE1
X-Gm-Gg: AZFdTZf0oHen1O+4KMD3NyAY6can0GcPMqEJ0gz71GNc853GlE/JLM6dlz3tyAm3Rqo
	P2gV+ZhvLZmBtl3PaMbqJtksMyYC9f1S1em9/jBwNd/GEd0IVdYzqj6AVXczKt/wTFxliSGneV1
	6NDum8zxeU0IrjZHXkTP8ywBCAx6IvKSCoTIncuh4YcQPpnB2OOYSQ32Prl6ne7jaac/DCPnDjZ
	H/1RJT5J8nA66cpNqiVzuWHOlV4GK7LWXeqZvFKOd1QkfwG9qYqx8WkzNU91iYBWLnfoRXXGlec
	lGg+za2gRfnm0bCsC98FYoFeGYOnHCznli66GGzrYWTxWCKmThWljhgPvOYv2ctoAE6XdkiAdMj
	HkwHqmqAcVW8T4IkdjQAnGXTlZKXv/mNCwwXfuowtlFPNDpaO8150eMpfj6fL+XYWUxCwxE5kWp
	wNtJjVnBrEi3cqypMigg3XRBRhI69UnGeN9/NBZXmbwCIX8PPkz1gr7m6yZ8jDDCSuVqrhG3vF6
	u9kI+cIohgHT4xDLzZNq3h4O+xP0OPc1lMgubb2rRrZeSgHejNUlNY22RCArDoqvtZeFKE52cYb
	VTX3nS0PqLFRCf6ep8kRAbo1+8c=
X-Received: by 2002:a05:600c:1d15:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bbeb8cfb96mr251268785e9.32.1796681645602;
        Mon, 07 Dec 2026 14:14:05 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06b4de3asm19919285e9.0.2026.12.07.14.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:05 -0800 (PST)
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
Subject: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device tree
Date: Mon,  7 Dec 2026 23:13:50 +0100
Message-ID: <20261207221352.64396-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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
BCM47xx GPIO is marked active low to keep its behaviour.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 6 +++---
 drivers/net/dsa/b53/b53_priv.h   | 8 ++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..8db025195218 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_device *dev)
 {
 	struct gpio_desc *gpio = dev->reset_gpio;
 
-	if (IS_ERR(gpio))
+	if (IS_ERR_OR_NULL(gpio))
 		return;
 
 	/* Reset sequence: RESET low(50ms)->high(20ms)
 	 */
-	gpiod_set_value(gpio, 0);
+	gpiod_set_value(gpio, 1);
 	mdelay(50);
 
-	gpiod_set_value(gpio, 1);
+	gpiod_set_value(gpio, 0);
 	mdelay(20);
 
 	dev->current_page = 0xff;
diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_priv.h
index df00a5ae46c9..c407f1ce5f87 100644
--- a/drivers/net/dsa/b53/b53_priv.h
+++ b/drivers/net/dsa/b53/b53_priv.h
@@ -476,6 +476,7 @@ static inline void b53_arl_search_read(struct b53_device *dev, u8 idx,
 static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev)
 {
 	enum bcm47xx_board board = bcm47xx_board_get();
+	struct gpio_desc *desc;
 	int gpio, ret;
 
 	switch (board) {
@@ -495,12 +496,15 @@ static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_device *dev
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

