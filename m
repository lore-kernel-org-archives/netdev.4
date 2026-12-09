Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852173;
	b=GP/+7Gmf64eyej4cRMNqsN91n3PZC8fKpX2awe6Vlm0iOT+qjR4vDEvJkm7wbEXQQuca
	 apjt6XrdB4ZhsSmYxL+UPYf8ZDWZ21DXi+m4I6/l0/vB+kYU9LjC2QvAXoCE5qNTUbxMT
	 UDq2OK5kiqOYtOWcJ9+J/6EeTYFHnswEwl/elsxLedrbvy3MlXgrpiv9tH7yDMEDdgzd8
	 xnhsu0do9iLlPfBCrWDs3qObSGl3fJccL8v7kyT0Lt9NPFYjNO4rp9QhIMZgm+F/BrRxW
	 0O3psGvIl3JvCyeVdE0SIwTgXUybiF83+nxX7WfZAcOMtWd8qO5X2kXuVsGrVELYdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
	b=T+axt9W3YBrN1QP/oZUlm6QSLASOPSqXKgqnp8l5THMoAJt6sVa3kaVVbYztboIzwMPP
	 HiYb3+TL81k98tUxsO/gkyfv17xExZI69AhhEBUwd22dCggjr8vI+GQjVeqDtoFm3jFmH
	 62isN0Wmhv50otNZb6DBL+JIvVuktrwfyqKHk4fLrYisg+NbwCmF6rkyxwFt/1ME4TEeg
	 jmK68H7nhyJw49ai8uSbDdEjtOUtQN7LTMCdFB65YcCLzTvdDeGakCd6X2YIA9Ur9ySII
	 qfzVn5xXFkwhzC/agRQANCqlyqAMec79X/F4o91to/+mzv6iHE/E2Q8rTjNFOe5QR9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckzgkLta;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32329606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32329606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckzgkLta
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5235be7be9so201276866b.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852172; x=1797456972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
        b=ckzgkLtaEjL1q6NGXoJswJbPYQYCcNPF3xcuoasyRp8HbqX7gI3W9s/CZigRiQNX7W
         u9yRoZWo3W2MT+gM7QCyzo2etTGerhOSQCr4Chjb2nbic/q1DTCNoSOweii3eJF/9rI/
         0GKzr+iw0/FNg1Z7zNjEVnjSb2MbcYB+/0wNO9z8E5g99rYxZ/iTtJC1kR8yXI92oFq2
         ed7RruL6vfslwmc4Q7lXoHZ30us1RT0xEqMKHmbcoU40ld9YJqCYLA5DU24e6ePrrciN
         RhGrfqwzwO2f9LJ/xva9bk5Dsf0SCZuRo52miOIVPI2JlvD9vJFzzP6BWXTonvNG/Lvy
         fddQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852172; x=1797456972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0PuXkNHyekO6fTWiVDiJDBq14rBwxnpQlCQXmveGhw=;
        b=zCGmI9QiVN+3Ap0/IE7A1rV9EzyyV/buABd8FT9MGcfoGCU71kaQVrOeEyVUO7CGUV
         uFxEP0BC3q7o6NQKjbx3Tjd8FQFrA5IIEjWsViTKj46PxjB65GjGXDgUKHPiuxxF+hBw
         wWUgPHu1CA0Nrjz4/6t83FbdkrPJXhtwcsmqF90G7kiXWbXq3bLc+cX6w0vpr6LdI+/S
         hrQdadfPXNIJdZizTDIA2q7yeIA5zK3RpYHtQ2gWpgDWuz9S/yQsYnu4DAeTXTrHW8jy
         6MoPBF2Idn98Q8C1Hg8PUzmjFQUhav9NP9j0+6TigXOzjH/Fe9HZ2tLPY4xFg7uXdbgD
         gAXw==
X-Gm-Message-State: AB4q+uFr5hdMoBxL69sJfTSAWrY0Tm7qnxh+6Sv3xL7uNHAjPad8IKNw
	jw/zcBpp6Th1yiKA3GO4XHZRv6YlTPIVxOthxbPZ/lDFLdPPwk7bc4kn3MbVjgHv
X-Gm-Gg: AZFdTZd/7n0KuSdmh87cnOlt68yWGxgN9+HgurBiC4tpfaM7JE2413PDfcaiD5WouwB
	Qv0/poPz7S131bU2M8eOjHw28aCoNGKi2RfOPYHWKIhsauDehp225FfHc8Vq81Y1+3C13fi70sh
	rDzDW+Y3U1ng7/jT5pW2Xj0NbVDcS7WmxGTN7shKf2Yqu2lm63YKMNZq0Zhf7sLph+AhYU/Dpme
	DuutTUBzdIdJ90UEsApkwhCXwYLhOrPp0fXYAYtVh2xqKqY3BC8o1+LfB4mrhMgh34ufheMsMdr
	vu7EvXQok0Lwq3V2mAJaJDA30jqgQMB0A8W+rZr3S3vCkn661lxrgEEZLUMud+MROv1uAmKxaTz
	VZGdEGvOzs8C1AH0ftHNbxCLidPIdfv50zvu41y+z6NNyKyEatT68D+JBYbOwPbwp9j7ZxOIPjU
	hR0jY8DF9yVykw0QAa6ucVhkCS8zkxyYwqdN/mUwuuVon4KSPSfEL01owyHV6c5deucv1jBa9zD
	fngotHbmh9ICtWObduMtnMsv4+6GF1vOqRYMRl3RnfhSNPcGVh9EcUBsGhiqA6rhFkPNH2BfXU/
	iEPAhfkoYcKQUaKqW2VgymElSIfq
X-Received: by 2002:a17:907:c23:b0:c55:9bbe:99d8 with SMTP id a640c23a62f3a-c559bbe9b4fmr240517366b.37.1796852171608;
        Wed, 09 Dec 2026 13:36:11 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm112087666b.74.2026.12.09.13.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:36:11 -0800 (PST)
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
Subject: [PATCH net-next v2 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
Date: Wed,  9 Dec 2026 22:35:39 +0100
Message-ID: <20261209213540.409737-4-wafgo01@gmail.com>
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

The BCM53134 IMP port can run 2.5G SGMII, e.g. to a BCM6755 SoC.
Advertise 2500base-x for it and force the 2000M speed bit like the
vendor driver does.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 4ba1b0dab1d1..5344071b2e2a 100644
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

