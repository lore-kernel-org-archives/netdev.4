Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458746;
	b=AxzB/8sL2ZMPNfaV2rBcTGSzGM2/fZE19yKz3VOpNwL4hjpC7RZlrtIzxxGi+KlfxIYD
	 lW/b4w2uiT8dJJJ5nhWWlR8NJuq4SlQuc7aTGjmYvHhR8/u6327WLg7lh2ZtvMtgff8zQ
	 I+q1XcMGdr1OOWPKW1m8hhWXTOVIeO7gZYJtWml4zm/gGrod0BAn1zFFO4CV7IocqTohY
	 ZuESxtHE2ct5aosD2YI1SV6oFKqdJ3zDy6qSl4R854EfvXmWgTDaAgZgCAF9Qgba3ntDZ
	 WVUVc6pfF/9ZosanR6GhEV5mtDR1At9TYQbqZJ6WZ7jKSKi9fdHVNhH3sFAXivNhF0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
	b=LUM+dJMikvT/lwEoMow+fC0GdH3XAMXPsCAx3/NPM9Lx2nbVFPVYafPBcs0ye2geDmz1
	 ewcWmWGBosvbtc1MAhQhAMbUQd9SBn/bbx2n+y/VdbXjN/98tiO27Drh6o4S+6yuZv1G5
	 fMUegxt/1PD3iksyuyZh1gObd+tnw7E+nY30NvH6RAeIc+r7wfhC6B0yrjL4YcD/silqF
	 a5CCW/w3X7ad6KNslthuP2vmCsF2R71c7mFJCODiJO/ZRvkmGPWr5Hcu6uiH5ScdggiOQ
	 yiMvOPdJOvWeA8wOhw3CJu6x5LxPYjrm/atqGU5gocWBBTv5YKMYG84y78Cu4qZCpKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlSOXrWp;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2663E606A6A8
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2663E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlSOXrWp
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ceef2408so19057266b.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458744; x=1798063544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
        b=GlSOXrWpml4X+QEgjq6vB1KZMlaGJMhvWLlhB1lRXBcJrCj6AJRda/XJRzcrOT26hW
         0KhOxrCc8ZXNaJNNN0yfwEPPJE8e2oJ9kX7EQQlzvGKUmY6Hl4lrLK9FjNtr/Zkcsq7F
         dZo1eelcP5HCw0FYlDF8r7hVlW9DtSLWJ4+nCoY2VOmHRvkmkmriN2FSaN4qJgaQ3jnG
         IUyEYpLrykMKbiwLgbLHc0zf5Zr/UQko70Fiu7E8gMW5Fi+7spsJkIof/hsVgkag51uP
         iCpG0maKf+V1lCoHBcxcc69pScTZP4k4WYDkjtb/7hgvf+cwcodEf6NxHQ1dxQIwB0Ih
         eCIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458744; x=1798063544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OcC27m3L3ArPdTB/XiA6Ram+61bR6nIkwDbChOd7DLs=;
        b=dRMWvnhZoxftxgZVNAcZ8wm0jVcmRNt3wkmmURGTQckWjy4xKaOlT3PO70gG44Y+eH
         qE7xEkSnz1WmwMv5dKkjkAliURxyrr9XKtvN73B5Iuhvf0IuTyBQovjHeOLNgp0yOWNj
         vzcou6qp5xqs9BCofVgK1PcU3PcesYVa8dPbxZJWxXtqzxs6eL62hQR07kxbhfcCkju3
         Vdw5S+XVVV80lNekweAhkkDOY3bEMST1ufw/ljSi5BBYMsjYzPtpodC9O7hT1W5kSjyZ
         qLqeerQCOLMBhesFCh7Ljqx4+/5480DyF7s7W9UxFZyAY+eMxmDW8GL0sIzm8uHGMtYw
         un4Q==
X-Gm-Message-State: AB4q+uE8IWeQS0ox9rxGepcZIGmhNJ2q2AaqpQMnGpwAkajr06voFdYh
	CZxwfZpXM6SqFoYd0POEVXTd9sYRcIgpFfWE0i8h1JrYUyBQEkDgPKLPUyChOw0N
X-Gm-Gg: AZFdTZeh2UsSM7RpkpYJbimrhr2yQFT0Swj22J26dQ0WegtJPj/6jk+N5qVCQBXMijP
	LzxRXBL2rErz/JMqm1wEd2NmnyZ1MGyGMzoXOw8uY8ehyRsAu0tuB4BIKYOm0Ct2y3ASt+6jeNW
	cDNw9fbzAgSEoxmrLCVg1JWoBzQgGTt+Wyj7Os1RSOIOUrds7FIqOraPVLtKk50V7Hq3sSNiGJW
	NFCPDVJUFjZm7w0HnMEv9v/G/WPnVxBINmg/2OdqS4GPYInjIkNR/7A7gzU6oIAoo9xOb5/O8if
	VaZpvSTn4lagcGcqSGVKG1Rx/3tj3B1yITJfPEzbYM38BjP6bnvLLTzBmLIPzEbohiXGcbS8Edo
	c//f1GaDaKZfroBtxHkqGruvWIePxSaNMNWzWe8TGdBi4Gvk3GYCwNFtXvQ53xpOfMNNSfBN0ZC
	JArdBWcHqof7OLTEQonU2xnUE/vyxjy4vQhp0UtBkwj6WkeFaSuh9sBIzpCxG3iYwZ/xn6ogQyo
	4nkokDL1hRChJ1SYnyMnwV63XuRkRFm2ICl4NoUQ1Gm/6LU7INnxV9eoRhyzsIX/44OwIAopNw2
	+Ahbsh7obm9Y3asKWwQsykgxMnJyJNRCkdpRaNviQw4pCaSjgXBoRVNyCREidJuhvXGXQQ==
X-Received: by 2002:a17:907:f816:b0:c55:4874:e8e8 with SMTP id a640c23a62f3a-c5674ff9799mr245730566b.9.1797458744341;
        Wed, 16 Dec 2026 14:05:44 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm117723166b.73.2026.12.16.14.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:43 -0800 (PST)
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
Subject: [PATCH net-next v3 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Wed, 16 Dec 2026 23:05:35 +0100
Message-ID: <20261216220536.320251-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220536.320251-1-wafgo01@gmail.com>
References: <20261216220536.320251-1-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2500base-x, e.g. to a BCM6755 SoC.
Advertise it for this port and force the 2000M speed bit for
SPEED_2500 like the vendor driver does.

This SPEED_2500 case is not limited to BCM53134. Before, other chips
printed "unknown speed" for it and left the port as it was.
Northstar and Northstar Plus CPU ports are not affected, they are
forced to 2000 before.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 4ba1b0dab1d1..436a7075a68e 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1457,6 +1457,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1635,6 +1636,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
 	if (!(is5325(dev) || is5365(dev)))
 		config->mac_capabilities |= MAC_1000;
 
+	/* BCM53134 IMP port: 2500base-x to the SoC */
+	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
+		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
+			  config->supported_interfaces);
+		config->mac_capabilities |= MAC_2500FD;
+	}
+
 	/* Get the implementation specific capabilities */
 	if (dev->ops->phylink_get_caps)
 		dev->ops->phylink_get_caps(dev, port, config);
-- 
2.56.1

