Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681649;
	b=eqNtLDc09jMH1qoxSfu0MtxVO5txwrme25srY2Gu3H2JnvdXZ0Zp89UZ/D5kFmwjNliR
	 NLhkt/re/R41D0RFyiM9Ap+fRKMUHJxgazj6rGQk2kr8JrpjGSzjpJvidkPRTfWZzr9bj
	 SpNgG/G5Wh8KPXYnIegry1UDLOVp9P0egpRtwDRfCcmjgiaaAClkRG7qGfHM4yArU0EzS
	 4JD11NriIGg/8zLewTMby/cba6guemHI/yTd/fhfBjyqX7c7tTjdTowvNnS7VqBjtynX1
	 9RnWhOwv5fVNaPQub0r3uCevWJlm7RxISRDUPIVCF82Xf5w0z7tQgEzRqWhBAA58Raw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
	b=1y3Ly9di/YzErVETlVzAEtGZZjzRlRKbpDIWFTHbkMHP0Mk4bll86fIIfoxCcIsMWh7N
	 iZfVwoPu6nC/Q9tQbMvIyRl2iAn0m//GBap7PjYmwVEU/UzG7XTJ9q74/pQxL38hWHFkl
	 cG/q2JjaE3mp8Cjnvzv4S7fR82BaF3mjl+mVfL5KKM4lf1W6TqMnEFecvWG6pHy3/M6U1
	 yu6HPy4T3HUaZsBhzr7YokjYDiw1uSRuaeMaD7pzEEziJcHOeRMsId6aFC5eMiYq3728J
	 b148QXSoT3Xrt5Zqn3DS3iVAXsxUYRdum+/yb1O9lsiofO1lpJjToiZwujpvLD8faAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdFjEO0c;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BAD606A6BB
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BAD606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GdFjEO0c
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so24437855e9.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681647; x=1797286447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
        b=GdFjEO0cZ8JOnaJgy6Jcf/XM27rLZkJnWm2VcA/XItZjxg9ip03tenf4BsyuftdWei
         kmCPUE7kMSz7u+ADDW2A7Lov9VCmgk64xnwTzxyCEkKytMRJAqk49YaF7SYE4ViDw5q0
         k4SH/cpmb3BJ3L9F0lJYOUIBPiP2ZYFR2KmvxpWDjzZiBoGWMrmtYEy7iSghJVvBjyoR
         Y/4xhX5MaamDhFoeMY+jgL7SBwmP6MmGo7OYFLc8MvsWjyIMa2+evefE62VpKqVWo/8E
         nnjpOiBmRureCHgU+Emky1uneMY9x1u6HBEOwH8mdc++uJO/ErHTzxzWk6rf08+0/C92
         TwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681647; x=1797286447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8eDEF+spYlSJuWYUpgrqblIVp8b9jT4WecyQVgp37Y=;
        b=wJh1+TQ3Ti37bznyfKXe3gisACknkD93/l0mBlIbK3Df61p+DgrwlpPUcA2I7Z8fGH
         hhC8L5zIv7O61PGtCBwhRBsUhHyHNepjeHhRdfKk3DpmLUH/37/c7tz2CT1Btv5w7Njd
         nQwa7C093rG4YwCXtRrCLiEC65p0F+PYRyjDhpTNns4NfFlLu1MiQFezuFpGZO8m5oMR
         1HDOydhPlebi8qt10ddmCckq4ZWa5t0XWYqjNo74NCvdIbLgPKd0hOk8elorzQTXTuFS
         ScWQPOuBGuWaqbg15xkvnbyKQghRZo10wC7lbnIk+rkr0ZRV330bisX9hPljupHkCyDB
         RPgg==
X-Gm-Message-State: APuU4Z9Xvntvd76+hY2H7G4m2ipmAqcqGZp38IeZzPOMYAL5Xn8OHDag
	rKSdKSqTPiiC/9QWrP5XRsSxXrBXocTn30M1S8RnHvL/OH2aVra+WRxgFWoNwyAn
X-Gm-Gg: AZFdTZfbGhpoNM8CI6QGg+b/CRSRBcDOHvKFTWLejOzJMcEhHb4+zOQoW6S+VQAGJnQ
	oLTW3eE3WPh0CBIkU8Obw+H/frbm/ctApoS8cj6p10jX7ZhDHHN78u0ZGCzY/STJjDACyIVi60X
	tJCGFut+2lb4ub1VZMOspZihj8/UCOVWGrB4OiwMtXNrnkdqMSZDij+djV1MsKtK/GzH/REuWt/
	oofC+QzcKohCTo1cTZs0dg1jsDWy162gnd7WEOC5Xn0WZkq0sAjsjdOYmyXv8IbqRoGXOHXH6Lp
	v54lRPHSNifR1slmXx8sVp25hRaj08ZjVTfUMBPQ1uCd45jcatE7R1xv1bFYYe29l7Oetv9tJN4
	giz3FH4Ycgr8TZsnfiHJsOexg6RagaCKXJeJrWBQJsoaZD1Gd4MlhjUEacE6jhuwogeQhiJSO6b
	6CVgCE/8dDzpuohlFPD6oTHZ0wrUbJgGmWOIkBnH7EU5Y3CeehRD1DvkjanLPYvQ7Ru0pbkC+QT
	CuQE4sqAdIiDYaFpB0kdW805cFTjc4stA8FZ5loybN1PQ5Je8ysy1xugNph8loyGvpurUyW95yj
	gKgZp4N8awOL41ie525rx7p8+Q==
X-Received: by 2002:a05:600c:6285:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bbeb60138fmr230315995e9.0.1796681647411;
        Mon, 07 Dec 2026 14:14:07 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c13d36sm21957605e9.3.2026.12.07.14.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:07 -0800 (PST)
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
Subject: [PATCH net-next 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Mon,  7 Dec 2026 23:13:51 +0100
Message-ID: <20261207221352.64396-4-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
Advertise 2500base-x for it and force the 2000M speed bit like the
vendor driver does.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 8db025195218..2a18a6393103 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1458,6 +1458,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
 		reg &= ~speed2000;
 
 	switch (speed) {
+	case SPEED_2500:
 	case 2000:
 		if (is5301x(dev) || is58xx(dev))
 			reg |= speed2000;
@@ -1636,6 +1637,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
 	if (!(is5325(dev) || is5365(dev)))
 		config->mac_capabilities |= MAC_1000;
 
+	/* BCM53134 IMP port: 2.5G SGMII to the SoC */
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

